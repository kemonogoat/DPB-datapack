package dpb.ai.dragon;

import dpb.core.Scores;
import dpb.island.IslandService;
import dpb.vfx.VfxPayload;
import net.minecraft.commands.CommandSourceStack;
import net.minecraft.core.BlockPos;
import net.minecraft.core.registries.BuiltInRegistries;
import net.minecraft.core.registries.Registries;
import net.minecraft.nbt.CompoundTag;
import net.minecraft.nbt.TagParser;
import net.minecraft.network.protocol.game.ClientboundStopSoundPacket;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.sounds.SoundEvent;
import net.minecraft.sounds.SoundSource;
import net.minecraft.tags.TagKey;
import net.minecraft.util.RandomSource;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.entity.EntityType;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.network.PacketDistributor;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

/**
 * DPB mod 1.0.36: BILINEAR BOUNCING (Prime id 18) y TRILINEAR BOUNCING (id 19) en Java (antes 1.763 funciones de bilinear/,
 * trilinear/ y grd/). Servidor: bolas (item_display con magical_fire_charge) que rebotan en los bordes, en el terreno y entre si,
 * dano de 10 corazones con 2 s de respiro, empuje de las paredes del cubo (trilinear), sonidos y #run ender_bil / ender_tri
 * (los leen p2/sched y tri/cover_tick). Lo visual (matriz, paredes, rejilla del suelo, destellos) lo dibuja vfx.client.BouncingFx
 * (VfxPayload.BOUNCING, count = evento).
 * - BILINEAR: 2 planos verticales que se cruzan en el centro (z = 0 y x = 0), 200 x 55; 10 bolas por plano.
 * - TRILINEAR: cubo de 80 x 55 x 80 con techo; 8 bolas en 3D; las paredes no se pueden cruzar.
 * Tiempo: t 0-19 aviso, t 20 erupcion, t 20-420 activo, t 420 fin.
 * Ejecutor: /dpbhook bouncing bi|tri|stop (p2/sq_pick, p2/sq_reset). Forzar: /dpb attack bilinear_bouncing | trilinear_bouncing.
 */
public final class Bouncing {
    private Bouncing() {}

    public static final int EV_START = 0, EV_BOUNCE = 1, EV_CLASH = 2, EV_HIT = 3, EV_STOP = 4, EV_END = 5;
    private static final int ACTIVE = 400, ERUPT = 20, END = ACTIVE + ERUPT, BASE_Y = 60;
    private static final double CX = 0.5, CZ = 0.5;
    private static final TagKey<Block> NONSOLID = TagKey.create(Registries.BLOCK, ResourceLocation.fromNamespaceAndPath("dke", "nonsolid"));

    /** Una bola: posicion local (bi: x a lo largo del plano, y; tri: x, y, z), sentido por eje (+-1) y velocidad (85-115 %). */
    private static final class Ball {
        UUID id; int plane; double[] p = new double[3]; int[] d = new int[3]; double v; int fx;
    }

    private static boolean run, tri;
    private static int t, sndcd;
    private static final List<Ball> BALLS = new ArrayList<>();
    private static final Map<UUID, Integer> IMM = new HashMap<>(), PUSH = new HashMap<>();

    public static boolean running() { return run; }

    // DPB mod 1.0.36: empieza el ataque si no hay otro en marcha / ejecutor: /dpbhook bouncing bi|tri (como el dragon) /
    // forzar: /dpb attack bilinear_bouncing o trilinear_bouncing
    public static int start(CommandSourceStack src, boolean cube) {
        ServerLevel end = IslandService.end(src.getServer());
        if (end == null || run) return 0;
        clearEntities(end);
        run = true; tri = cube; t = 0; sndcd = 0;
        BALLS.clear(); IMM.clear(); PUSH.clear();
        Scores.set(end.getServer(), "#run", tri ? "ender_tri" : "ender_bil", 1);
        send(end, EV_START, 0, new Vec3(CX, BASE_Y, CZ), 0, tri ? 1 : 0, END);
        if (tri) {
            frame(end, -40, 0, -40, 40, 0, 40, 0xFFE14D, 20);
            zone(end, 40, 40, 0xFFE14D, 20);
        } else {
            zone(end, 100, 0.8f, 0x00E5FF, 20);
            zone(end, 0.8f, 100, 0x00E5FF, 20);
        }
        return 1;
    }

    // DPB mod 1.0.36: corta el ataque (bolas fuera, sonidos parados) / ejecutor: /dpbhook bouncing stop (p2/sq_reset) /
    // forzar: /dpb stop
    public static int stop(CommandSourceStack src) {
        ServerLevel end = IslandService.end(src.getServer());
        if (end == null) return 0;
        boolean was = run;
        finish(end, false);
        return was ? 1 : 0;
    }

    // DPB mod 1.0.36: un tick del ataque: aviso, erupcion, bolas, dano, empuje y fin / ejecutor: servidor
    // (DragonPrimeBattle.onServerTick) / forzar: /dpb attack bilinear_bouncing
    public static void tick(ServerLevel end) {
        if (!run) return;
        IMM.replaceAll((k, v) -> v - 1); IMM.values().removeIf(v -> v <= 0);
        PUSH.replaceAll((k, v) -> v - 1); PUSH.values().removeIf(v -> v <= 0);
        sounds(end);
        if (t == ERUPT) erupt(end);
        if (t >= ERUPT) {
            if ((t - ERUPT) % 30 == 0 && t > ERUPT) border(end, tri ? 0xFFE14D : 0x00E5FF);
            balls(end);
            if (tri) push(end);
        }
        if (t >= END) { finish(end, true); return; }
        t++;
    }

    private static void erupt(ServerLevel end) {
        border(end, tri ? 0x8B9FFF : 0xFFA96A);
        RandomSource r = end.random;
        int n = tri ? 8 : 20;
        for (int i = 0; i < n; i++) {
            Ball b = new Ball();
            b.plane = tri ? 0 : i / 10;
            if (tri) {
                b.p[0] = r.nextIntBetweenInclusive(-3200, 3200) / 100.0;
                b.p[2] = r.nextIntBetweenInclusive(-3200, 3200) / 100.0;
                b.p[1] = r.nextIntBetweenInclusive(700, 3000) / 100.0;
            } else {
                b.p[0] = r.nextIntBetweenInclusive(-9000, 9000) / 100.0;
                b.p[1] = r.nextIntBetweenInclusive(700, 3700) / 100.0;
            }
            b.v = r.nextIntBetweenInclusive(85, 115) / 100.0;
            for (int a = 0; a < 3; a++) b.d[a] = r.nextBoolean() ? 1 : -1;
            Entity e = spawn(end, b);
            if (e == null) continue;
            b.id = e.getUUID();
            BALLS.add(b);
            PacketDistributor.sendToPlayersInDimension(end, new VfxPayload(VfxPayload.COMET, e.getId(), 0, 0, 0, 0, 0, 0,
                    tri ? 0xFFE14D : 0x00E5FF, tri ? 1.25f : 2.1f, 7, 0, 0));
        }
    }

    private static Entity spawn(ServerLevel end, Ball b) {
        String nbt = tri
                ? "{Tags:[\"dke.bnc\"],item:{id:\"illagerinvasion:magical_fire_charge\",count:1},billboard:\"center\",teleport_duration:1,view_range:4.0f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[3.5f,3.5f,3.5f]}}"
                : "{Tags:[\"dke.bnc\"],item:{id:\"illagerinvasion:magical_fire_charge\",count:1},billboard:\"fixed\",Rotation:[" + (b.plane == 0 ? "0" : "90") + "f,0f],teleport_duration:1,view_range:4.0f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[6f,6f,1f]}}";
        try {
            CompoundTag tag = TagParser.parseTag(nbt);
            tag.putString("id", "minecraft:item_display");
            Vec3 w = world(b);
            Entity e = EntityType.loadEntityRecursive(tag, end, x -> { x.moveTo(w.x, w.y, w.z, x.getYRot(), x.getXRot()); return x; });
            if (e == null || !end.addFreshEntity(e)) return null;
            return e;
        } catch (Exception ex) {
            return null;
        }
    }

    /** Posicion en el mundo de una bola. Plano 0 (bi): z = 0, eje local x = +x; plano 1: x = 0, eje local x = +z. */
    private static Vec3 world(Ball b) {
        if (tri) return new Vec3(CX + b.p[0], BASE_Y + b.p[1], CZ + b.p[2]);
        return b.plane == 0 ? new Vec3(CX + b.p[0], BASE_Y + b.p[1], CZ) : new Vec3(CX, BASE_Y + b.p[1], CZ + b.p[0]);
    }

    private static void balls(ServerLevel end) {
        if (sndcd > 0) sndcd--;
        int axes = tri ? 3 : 2;
        double[] sp = tri ? new double[]{2.0, 1.3, 1.6} : new double[]{1.7, 1.7, 0};
        double[] lo = tri ? new double[]{-37.5, 2.5, -37.5} : new double[]{-96.5, 3.5, 0};
        double[] hi = tri ? new double[]{37.5, 37.5, 37.5} : new double[]{96.5, 40.5, 0};
        // movimiento y bordes
        for (Ball b : BALLS) {
            b.fx = 0;
            for (int a = 0; a < axes; a++) {
                b.p[a] += b.d[a] * sp[a] * b.v;
                if (b.p[a] >= hi[a]) { b.p[a] = hi[a]; b.d[a] = -1; b.fx = 1; }
                else if (b.p[a] <= lo[a]) { b.p[a] = lo[a]; b.d[a] = 1; b.fx = 1; }
            }
        }
        // choques entre bolas (caja de 6 bloques en bi, 3,5 en tri); en bi, entre planos solo cerca de la linea de cruce
        double r = tri ? 3.5 : 6;
        for (int i = 0; i < BALLS.size(); i++)
            for (int j = i + 1; j < BALLS.size(); j++) {
                Ball a = BALLS.get(i), b = BALLS.get(j);
                if (!tri && a.plane != b.plane) cross(a, b);
                else collide(a, b, axes, r);
            }
        // mover entidades, rebote contra el terreno, efectos y dano
        double hitR = tri ? 2.6 : 4.2;
        for (Ball b : BALLS) {
            Entity e = end.getEntity(b.id);
            if (e == null) continue;
            Vec3 w = world(b);
            e.teleportTo(w.x, w.y, w.z);
            terrain(end, b, w);
            if (b.fx == 1) fx(end, EV_BOUNCE, w, 3, "block.conduit.attack.target", 1.2f, 1.6f, "block.sculk_sensor.clicking", 1.2f, 1.4f, null, 0, 0);
            else if (b.fx == 2) fx(end, EV_CLASH, w, 4, "item.trident.thunder", 1.5f, 1.3f, "block.sculk_catalyst.bloom", 1.5f, 0.8f, "entity.generic.explode", 0.6f, 1.7f);
            for (ServerPlayer p : end.players()) {
                if (p.isCreative() || p.isSpectator() || !p.isAlive() || IMM.containsKey(p.getUUID())) continue;
                if (p.position().distanceToSqr(w) > hitR * hitR) continue;
                p.hurt(end.damageSources().magic(), 20);
                IMM.put(p.getUUID(), 40);
                send(end, EV_HIT, 0, p.position().add(0, 1, 0), color(), tri ? 1 : 0, 0);
                sound(end, p.position(), "entity.lightning_bolt.impact", 1.5f, 1.6f);
                sound(end, p.position(), "entity.generic.explode", 1f, 1.2f);
            }
        }
    }

    /** Choque entre dos bolas del mismo espacio: cambian el sentido en el eje por el que se acercan. */
    private static void collide(Ball a, Ball b, int axes, double r) {
        double[] c = new double[3], ab = new double[3];
        for (int k = 0; k < axes; k++) { c[k] = a.p[k] - b.p[k]; ab[k] = Math.abs(c[k]); if (ab[k] >= r) return; }
        int dom = 0;
        for (int k = 1; k < axes; k++) if (ab[k] > ab[dom]) dom = k;
        boolean done = false;
        if ((a.d[dom] - b.d[dom]) * c[dom] < 0) { swap(a, b, dom); done = true; }
        for (int k = 0; k < axes && !done; k++) if ((a.d[k] - b.d[k]) * c[k] < 0) { swap(a, b, k); done = true; }
        if (!done && a.d[dom] == b.d[dom]) { a.d[dom] = -a.d[dom]; done = true; }
        if (done) { a.fx = 2; b.fx = 2; }
    }

    /** BILINEAR: bolas de planos distintos solo chocan en la linea de cruce (las dos a menos de 6 bloques del centro). */
    private static void cross(Ball a, Ball b) {
        if (Math.abs(a.p[0]) >= 6 || Math.abs(b.p[0]) >= 6) return;
        double cy = a.p[1] - b.p[1];
        if (Math.abs(cy) >= 6) return;
        if ((a.d[1] - b.d[1]) * cy < 0) { swap(a, b, 1); a.fx = 2; b.fx = 2; }
    }

    private static void swap(Ball a, Ball b, int k) { int s = a.d[k]; a.d[k] = b.d[k]; b.d[k] = s; }

    /** Rebote contra bloques solidos: mira 1,8 bloques por delante en cada eje (si la bola ya esta dentro de un bloque, la deja salir). */
    private static void terrain(ServerLevel end, Ball b, Vec3 w) {
        if (!end.getBlockState(BlockPos.containing(w)).is(NONSOLID)) return;
        int axes = tri ? 3 : 2;
        for (int a = 0; a < axes; a++) {
            Vec3 off;
            if (a == 1) off = new Vec3(0, 1.8 * b.d[1], 0);
            else if (tri) off = a == 0 ? new Vec3(1.8 * b.d[0], 0, 0) : new Vec3(0, 0, 1.8 * b.d[2]);
            else off = b.plane == 0 ? new Vec3(1.8 * b.d[0], 0, 0) : new Vec3(0, 0, 1.8 * b.d[0]);
            if (!end.getBlockState(BlockPos.containing(w.add(off))).is(NONSOLID)) {
                b.d[a] = -b.d[a];
                if (b.fx == 0) b.fx = 1;
            }
        }
    }

    /** TRILINEAR: las 4 paredes no se pueden cruzar: banda dura (< 0,6) lleva al jugador a su lado; banda blanda (< 1,6) lo empuja. */
    private static void push(ServerLevel end) {
        double half = 40, y0 = BASE_Y - 15, y1 = BASE_Y + 40;
        for (ServerPlayer p : end.players()) {
            if (p.isSpectator()) continue;
            double x = p.getX() - CX, z = p.getZ() - CZ, y = p.getY();
            if (y < y0 || y > y1 || Math.abs(x) > half + 2 || Math.abs(z) > half + 2) continue;
            for (int w = 0; w < 4; w++) {
                boolean alongZ = w < 2;   // paredes 0/1: z = -40/+40; 2/3: x = -40/+40
                double along = alongZ ? x : z;
                if (Math.abs(along) > half + 2) continue;
                double s = (alongZ ? z : x) - (w % 2 == 0 ? -half : half);   // distancia con signo a la pared
                if (Math.abs(s) >= 1.6) continue;
                int side = s >= 0 ? 1 : -1;
                if (Math.abs(s) < 0.6) {
                    if (alongZ) p.teleportTo(p.getX(), p.getY(), p.getZ() + 0.9 * side);
                    else p.teleportTo(p.getX() + 0.9 * side, p.getY(), p.getZ());
                }
                if (!PUSH.containsKey(p.getUUID())) {
                    p.setDeltaMovement(p.getDeltaMovement().add(alongZ ? 0 : 0.9 * side, 0.25, alongZ ? 0.9 * side : 0));
                    p.hurtMarked = true;
                    sound(end, p.position(), "entity.wind_charge.wind_burst", 0.8f, 1f);
                    PUSH.put(p.getUUID(), 5);
                }
            }
        }
    }

    // DPB mod 1.0.36: sonidos para cada jugador segun el tick (aviso, erupcion, zumbido en bucle y final) / ejecutor: servidor
    // (tick) / forzar: /dpb attack bilinear_bouncing
    private static void sounds(ServerLevel end) {
        int loopFrom = tri ? 52 : 21;
        for (ServerPlayer p : end.players()) {
            switch (t) {
                case 0 -> { me(p, "entity.warden.sonic_charge", 1.2f, tri ? 0.7f : 0.8f); me(p, "block.respawn_anchor.charge", 1.2f, 0.6f); }
                case 5 -> me(p, "block.sculk_sensor.clicking", 1f, 0.8f);
                case 10 -> me(p, "block.sculk_sensor.clicking", 1f, 1f);
                case 15 -> me(p, "block.sculk_sensor.clicking", 1f, 1.3f);
                case 20 -> {
                    me(p, "block.sculk_catalyst.bloom", 1.5f, 0.7f);
                    me(p, "entity.lightning_bolt.thunder", 1.5f, tri ? 0.8f : 0.9f);
                    me(p, "entity.illusioner.cast_spell", 1.2f, 0.8f);
                    me(p, "item.trident.thunder", 1f, tri ? 1.1f : 1.2f);
                    me(p, "block.trial_spawner.ominous_activate", 0.8f, tri ? 1f : 1.2f);
                }
                default -> {}
            }
            if (tri) {
                if (t == 21 || t == 25 || t == 29 || t == 33) me(p, "block.sculk.charge", 0.9f, 0.7f + (t - 21) * 0.05f);
                if (t == 30) me(p, "entity.wind_charge.wind_burst", 1f, 0.6f);
                if (t == 31) me(p, "block.respawn_anchor.charge", 1.2f, 0.9f);
                if (t == 51) me(p, "block.end_portal_frame.fill", 1.2f, 0.6f);
            }
            if (t >= loopFrom && t < END) {
                int h = t % 40;
                if (h == 0) me(p, "block.conduit.ambient", 1f, 0.75f);
                if (h == 20) me(p, "block.conduit.ambient", 1f, 0.8f);
                if (h == 10) me(p, "block.respawn_anchor.ambient", 1f, 0.6f);
                if (h == 30) me(p, "block.respawn_anchor.ambient", 1f, 0.65f);
            }
            if (t == END) { me(p, "block.respawn_anchor.deplete", 1.2f, 0.7f); me(p, "block.sculk_catalyst.bloom", 1f, 0.5f); }
        }
    }

    private static void finish(ServerLevel end, boolean natural) {
        if (run || natural) send(end, natural ? EV_END : EV_STOP, 0, new Vec3(CX, BASE_Y, CZ), color(), tri ? 1 : 0, 0);
        run = false;
        BALLS.clear(); IMM.clear(); PUSH.clear();
        clearEntities(end);
        Scores.set(end.getServer(), "#run", "ender_bil", 0);
        Scores.set(end.getServer(), "#run", "ender_tri", 0);
        for (ServerPlayer p : end.getServer().getPlayerList().getPlayers()) {
            p.connection.send(new ClientboundStopSoundPacket(ResourceLocation.withDefaultNamespace("block.conduit.ambient"), SoundSource.MASTER));
            p.connection.send(new ClientboundStopSoundPacket(ResourceLocation.withDefaultNamespace("block.respawn_anchor.ambient"), SoundSource.MASTER));
        }
    }

    private static void clearEntities(ServerLevel end) {
        List<Entity> kill = new ArrayList<>();
        for (Entity e : end.getAllEntities()) if (e.getTags().contains("dke.bnc")) kill.add(e);
        kill.forEach(Entity::discard);
    }

    private static int color() { return tri ? 0xFFE14D : 0x00E5FF; }

    private static void border(ServerLevel end, int col) {
        if (tri) frame(end, -40, -15, -40, 40, 40, 40, col, 34);
        else {
            frame(end, -100, -15, 0, 100, 44, 0, col, 34);
            frame(end, 0, -15, -100, 0, 44, 100, col, 34);
        }
    }

    private static void frame(ServerLevel end, double x0, double y0, double z0, double x1, double y1, double z1, int col, int life) {
        PacketDistributor.sendToPlayersInDimension(end, new VfxPayload(VfxPayload.FRAME, 0, CX + x0, BASE_Y + y0, CZ + z0,
                CX + x1, BASE_Y + y1, CZ + z1, col, 0f, life, 0, 0, 0f, ""));
    }

    private static void zone(ServerLevel end, float hx, float hz, int col, int life) {
        PacketDistributor.sendToPlayersInDimension(end, new VfxPayload(VfxPayload.ZONE, 0, CX, BASE_Y, CZ, 0, 0, 0, col, hx, life, 0, 0, hz, ""));
    }

    private static void fx(ServerLevel end, int ev, Vec3 w, int cd, String s1, float v1, float p1, String s2, float v2, float p2, String s3, float v3, float p3) {
        send(end, ev, 0, w, color(), tri ? 1 : 0, 0);
        if (sndcd != 0) return;
        sound(end, w, s1, v1, p1);
        sound(end, w, s2, v2, p2);
        if (s3 != null) sound(end, w, s3, v3, p3);
        sndcd = cd;
    }

    private static SoundEvent ev(String id) { return BuiltInRegistries.SOUND_EVENT.get(ResourceLocation.withDefaultNamespace(id)); }

    private static void sound(ServerLevel end, Vec3 at, String id, float vol, float pitch) {
        SoundEvent s = ev(id);
        if (s != null) end.playSound(null, at.x, at.y, at.z, s, SoundSource.MASTER, vol, pitch);
    }

    private static void me(ServerPlayer p, String id, float vol, float pitch) {
        SoundEvent s = ev(id);
        if (s != null) p.playNotifySound(s, SoundSource.MASTER, vol, pitch);
    }

    private static void send(ServerLevel end, int ev, int ent, Vec3 at, int color, int mode, int life) {
        PacketDistributor.sendToPlayersInDimension(end, new VfxPayload(VfxPayload.BOUNCING, ent, at.x, at.y, at.z, 0, 0, 0, color, mode, life, ev, 0));
    }
}
