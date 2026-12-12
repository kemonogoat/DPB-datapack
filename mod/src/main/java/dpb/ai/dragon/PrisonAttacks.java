package dpb.ai.dragon;

import dpb.core.Scores;
import dpb.island.TempBlocks;
import net.minecraft.core.BlockPos;
import net.minecraft.core.registries.BuiltInRegistries;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.sounds.SoundEvent;
import net.minecraft.sounds.SoundSource;
import net.minecraft.util.Mth;
import net.minecraft.util.RandomSource;
import net.minecraft.world.effect.MobEffectInstance;
import net.minecraft.world.effect.MobEffects;
import net.minecraft.world.entity.EntityType;
import net.minecraft.world.entity.boss.enderdragon.EnderDragon;
import net.minecraft.world.level.block.Blocks;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.level.levelgen.Heightmap;
import net.minecraft.world.phys.Vec3;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.UUID;

/**
 * DPB mod 1.0.40: ataques de la Chaos Prison sacados de las variantes del DKE viejo (tanda 1), adaptados al dragon fijo en la jaula y
 * con VFX del mod. El ataque lo arranca cpn/a<id> con /dpbhook cpx <nombre> y acaba solo: pone $cpx dke.f1 a 0 y cpn/a<id> llama a
 * f1/atk_end. Si $a dke.f1 deja de ser su id (cp/stop, fin de fase) se corta y limpia.
 * 26 SLAM (Zombie/vanilla): 3 ondas que salen del suelo bajo la jaula; se esquivan saltando.
 * 27 METEORS (vanilla): 16 meteoritos con marca en el suelo, la mitad sobre jugadores.
 * 28 END RODS (vanilla): 3 anillos de varas del End que brotan del suelo hacia fuera.
 * 29 SIRVIENTES (Zombie, Skeletal, Nether, Tyrant, Desert, Moss): 3 sirvientes de un tipo al azar junto a cada jugador (max 3).
 * 30 REBOTE (Moss): 3 pulsos; quien esta en el suelo sale despedido hacia arriba.
 * 31 SONIC BOOM (Sculk): 3 rayos sonicos a jugadores en el suelo.
 * 32 IGLU (Frost): cupula de hielo sobre hasta 3 jugadores; al romperse congela a quien siga dentro.
 * Dano: f1/cph (magia, enfriamiento de 1 s). Ejecutor: servidor (tick). Forzar: /dpb attack cp/a26 ... cp/a32.
 */
public final class PrisonAttacks {
    private PrisonAttacks() {}

    public static final String[] NAMES = {"slam", "meteors", "rods", "servants", "bounce", "sonic", "igloo"};
    private static final int FIRST_ID = 26;
    private static final String[] SERVANTS = {"zombie", "skeletal", "nether", "tyrant", "desert", "moss"};
    private static final int[] SERVANT_COL = {0x3FA34D, 0xE8E2C8, 0xFF7A1A, 0x6A5A8C, 0xE0B060, 0x7CC24A};

    private static int kind = -1, t, sub;
    private static final List<double[]> EVENTS = new ArrayList<>();   // {tick, x, y, z, extra}
    private static final Set<UUID> HIT = new HashSet<>();
    private static final List<double[]> IGLOOS = new ArrayList<>();   // {tick fin, x, y, z}

    // DPB mod 1.0.40: arranca un ataque por nombre / ejecutor: cpn/a26..a32 (dragon) / forzar: /dpb attack cp/a26
    public static int start(ServerLevel end, String name) {
        int k = List.of(NAMES).indexOf(name.toLowerCase(Locale.ROOT));
        if (k < 0) return 0;
        clear(end);
        kind = k;
        t = 0;
        sub = end.random.nextInt(SERVANTS.length);
        Scores.set(end.getServer(), "$cpx", "dke.f1", 1);
        return 1;
    }

    // DPB mod 1.0.40: corta el ataque en curso / ejecutor: tick o /dpbhook cpx stop / forzar: /dpb attack cp/stop
    public static void clear(ServerLevel end) {
        kind = -1;
        EVENTS.clear();
        HIT.clear();
        Scores.set(end.getServer(), "$cpx", "dke.f1", 0);
    }

    public static void tick(ServerLevel end) {
        igloos(end);
        if (kind < 0) return;
        MinecraftServer srv = end.getServer();
        EnderDragon d = dragon(end);
        if (d == null || Scores.get(srv, "$a", "dke.f1", 0) != FIRST_ID + kind) { clear(end); return; }
        t++;
        Vec3 c = d.position();
        Vec3 g = ground(end, c.x, c.z);
        boolean done = switch (kind) {
            case 0 -> slam(end, d, c, g);
            case 1 -> meteors(end, d, c);
            case 2 -> rods(end, d, c, g);
            case 3 -> servants(end, d, c);
            case 4 -> bounce(end, d, c, g);
            case 5 -> sonic(end, d, c);
            default -> igloo(end, d, c);
        };
        if (done) clear(end);
    }

    // ---- 26 SLAM: ondas de 36 bloques en 40 ticks (radio con el mismo suavizado que "lines wave"); pega 6 en la banda si estas en el suelo
    private static boolean slam(ServerLevel end, EnderDragon d, Vec3 c, Vec3 g) {
        if (t == 1) { sound(end, c, "entity.ender_dragon.growl", 4f, 0.7f); fx(end, c, "lines charge %s 1.4 0 9B4DFF 30"); }
        if (t == 30 || t == 55 || t == 80) {
            EVENTS.add(new double[]{t, g.x, g.y, g.z, 0});
            sound(end, g, "entity.dragon_fireball.explode", 4f, 0.7f);
            fx(end, g, "lines wave %s 36 0 9B4DFF 40");
            fx(end, g, "puff boom %s 3 0.3 3 0 12 1.2 C9A0FF");
        }
        for (double[] e : EVENTS) {
            float q = (float) ((t - e[0]) / 40.0);
            if (q < 0 || q > 1) continue;
            double r = 36 * sm(q);
            for (ServerPlayer p : targets(end)) {
                if (!p.onGround() || Math.abs(p.getY() - e[2]) > 3) continue;
                double dist = Math.hypot(p.getX() - e[1], p.getZ() - e[3]);
                if (Math.abs(dist - r) > 1.3 || !HIT.add(key(p, (int) e[0]))) continue;
                hit(end, p, 6);
                p.setDeltaMovement(p.getDeltaMovement().add(0, 0.6, 0));
                p.hurtMarked = true;
            }
        }
        return t >= 125;
    }

    // ---- 27 METEORS: cada 8 ticks una marca; 24 ticks despues cae la columna de luz y estalla (7 en 3,5 bloques)
    private static boolean meteors(ServerLevel end, EnderDragon d, Vec3 c) {
        RandomSource r = end.random;
        if (t == 1) sound(end, c, "entity.ender_dragon.growl", 4f, 0.7f);
        if (t >= 20 && t <= 140 && t % 8 == 4) {
            List<ServerPlayer> ps = targets(end);
            double x, z;
            if (!ps.isEmpty() && r.nextBoolean()) {
                ServerPlayer p = ps.get(r.nextInt(ps.size()));
                x = p.getX() + r.nextGaussian() * 2.5; z = p.getZ() + r.nextGaussian() * 2.5;
            } else {
                double a = r.nextDouble() * Math.PI * 2, dd = 6 + r.nextDouble() * 34;
                x = c.x + Math.cos(a) * dd; z = c.z + Math.sin(a) * dd;
            }
            Vec3 m = ground(end, x, z);
            EVENTS.add(new double[]{t + 24, m.x, m.y, m.z, 0});
            fx(end, m, "lines mark %s 3 0 FF6A2A 26");
            sound(end, m, "entity.ender_dragon.shoot", 2f, 0.8f);
        }
        for (double[] e : EVENTS) {
            if ((int) e[0] != t) continue;
            Vec3 m = new Vec3(e[1], e[2], e[3]);
            fx(end, m, "lines drop %s 3 0 FF6A2A 20");
            fx(end, m, "blastwave %s 2.5");
            sound(end, m, "entity.generic.explode", 3f, 0.9f);
            for (ServerPlayer p : targets(end)) if (p.position().distanceTo(m) <= 3.5) hit(end, p, 7);
        }
        return t >= 180;
    }

    // ---- 28 END RODS: 3 anillos de 24 varas que avanzan 1 bloque cada 2 ticks hasta 40; cada vara dura 10 ticks y pega 3
    private static boolean rods(ServerLevel end, EnderDragon d, Vec3 c, Vec3 g) {
        if (t == 1) { sound(end, c, "entity.ender_dragon.growl", 4f, 0.9f); fx(end, g, "lines ring %s 4 0 F2E6FF 20"); }
        BlockState rod = Blocks.END_ROD.defaultBlockState();
        for (int w = 0; w < 3; w++) {
            int s = t - 20 - w * 30;
            if (s < 0 || s % 2 != 0 || s / 2 > 40) continue;
            int dist = 3 + s / 2;
            if (dist % 4 == 0) sound(end, g, "block.amethyst_block.resonate", 2f, 1.6f);
            for (int i = 0; i < 24; i++) {
                double a = Math.toRadians(i * 15 + w * 7.5);
                Vec3 p0 = ground(end, g.x + Math.cos(a) * dist, g.z + Math.sin(a) * dist);
                BlockPos bp = BlockPos.containing(p0);
                if (!end.getBlockState(bp).isAir()) continue;
                TempBlocks.put(end, bp, rod, 10);
                if (i % 3 == 0) fx(end, p0, "puff spark %s 0.2 0.6 0.2 0.05 2 0.6 F2E6FF");
                for (ServerPlayer p : targets(end))
                    if (Math.abs(p.getX() - p0.x) < 1.1 && Math.abs(p.getZ() - p0.z) < 1.1 && Math.abs(p.getY() - p0.y) < 2) hit(end, p, 3);
            }
        }
        return t >= 20 + 60 + 82 + 12;
    }

    // ---- 29 SIRVIENTES: aviso de sigilo en el suelo y a los 40 ticks 3 sirvientes del tipo elegido junto a cada jugador
    private static boolean servants(ServerLevel end, EnderDragon d, Vec3 c) {
        int col = SERVANT_COL[sub];
        String hex = String.format("%06X", col);
        if (t == 1) {
            sound(end, c, "entity.ender_dragon.growl", 4f, 0.65f);
            fx(end, c, "lines charge %s 1.2 0 " + hex + " 40");
            List<ServerPlayer> ps = targets(end);
            for (int i = 0; i < Math.min(3, ps.size()); i++) {
                ServerPlayer p = ps.get(i);
                for (int k = 0; k < 3; k++) {
                    double a = Math.toRadians(p.getYRot() + 90 + k * 120);
                    Vec3 s = ground(end, p.getX() + Math.cos(a) * 4, p.getZ() + Math.sin(a) * 4);
                    EVENTS.add(new double[]{41, s.x, s.y, s.z, 0});
                    fx(end, s, "sigil %s " + hex + " 1.6 42");
                }
            }
        }
        if (t == 41) {
            run(end, null, c, "kill @e[tag=dke.mob." + SERVANTS[sub] + "_servant,predicate=dke:dragon_lair]");
            for (double[] e : EVENTS) {
                Vec3 s = new Vec3(e[1], e[2], e[3]);
                fx(end, s, "raid hit %s " + hex + " 1.4");
                run(end, null, s, "function dke:spawns/" + SERVANTS[sub] + "_servant");
            }
            sound(end, c, "entity.evoker.prepare_summon", 4f, 0.7f);
        }
        return t >= 60;
    }

    // ---- 30 REBOTE: aviso en los pies de cada jugador y pulso verde; quien siga en el suelo sale despedido (4 de dano)
    private static boolean bounce(ServerLevel end, EnderDragon d, Vec3 c, Vec3 g) {
        if (t == 1) sound(end, c, "entity.ravager.roar", 4f, 0.65f);
        for (int pulse : new int[]{30, 60, 90}) {
            if (t == pulse - 18) for (ServerPlayer p : targets(end)) fx(end, p.position(), "lines ring %s 2.2 0 7CFF4D 18");
            if (t != pulse) continue;
            fx(end, g, "lines wave %s 40 0 7CFF4D 16");
            sound(end, g, "entity.slime.jump", 4f, 0.6f);
            for (ServerPlayer p : targets(end)) {
                if (!p.onGround()) continue;
                hit(end, p, 4);
                p.setDeltaMovement(p.getDeltaMovement().x, 1.3, p.getDeltaMovement().z);
                p.hurtMarked = true;
                p.addEffect(new MobEffectInstance(MobEffects.SLOW_FALLING, 30, 0, true, false));
                fx(end, p.position(), "puff glow %s 0.5 0.1 0.5 0.05 8 0.8 7CFF4D");
                sound(end, p.position(), "entity.ravager.stunned", 1f, 1.15f);
            }
        }
        return t >= 110;
    }

    // ---- 31 SONIC BOOM: carga y 3 rayos al jugador en el suelo mas cercano (7 en la linea y en 4 bloques del choque)
    private static boolean sonic(ServerLevel end, EnderDragon d, Vec3 c) {
        if (t == 1) { sound(end, c, "entity.warden.sonic_charge", 4f, 0.85f); fx(end, c, "lines charge %s 1.4 0 1FE0D0 40"); }
        if (t != 40 && t != 62 && t != 84) return t >= 100;
        ServerPlayer tg = null;
        for (ServerPlayer p : targets(end)) if (p.onGround() && (tg == null || p.distanceToSqr(c) < tg.distanceToSqr(c))) tg = p;
        if (tg == null) return false;
        Vec3 from = c.add(0, 1.5, 0), dir = tg.position().add(0, 1, 0).subtract(from).normalize(), at = from;
        for (int i = 0; i < 150; i++) {
            Vec3 n = at.add(dir);
            if (!end.getBlockState(BlockPos.containing(n)).getCollisionShape(end, BlockPos.containing(n)).isEmpty()) break;
            at = n;
        }
        sound(end, from, "entity.warden.sonic_boom", 4f, 0.85f);
        fx(end, from, "sonicburst %s 1.5");
        run(end, null, from, String.format(Locale.ROOT, "dpbvfx beam %.2f %.2f %.2f %.2f %.2f %.2f 1FE0D0 0.7 10", from.x, from.y, from.z, at.x, at.y, at.z));
        fx(end, at, "sonicburst %s 2.5");
        sound(end, at, "entity.generic.explode", 3f, 1.2f);
        for (ServerPlayer p : targets(end)) {
            Vec3 pp = p.position().add(0, 1, 0);
            double along = Mth.clamp(pp.subtract(from).dot(dir), 0, at.distanceTo(from));
            if (pp.distanceTo(at) <= 4 || pp.distanceTo(from.add(dir.scale(along))) <= 1.5) hit(end, p, 7);
        }
        return false;
    }

    // ---- 32 IGLU: aviso hexagonal y nevada 30 ticks; luego cupula de hielo compacto (radio 4) que dura 160 ticks
    private static boolean igloo(ServerLevel end, EnderDragon d, Vec3 c) {
        if (t == 1) {
            sound(end, c, "entity.ender_dragon.growl", 4f, 1.45f);
            List<ServerPlayer> ps = targets(end);
            for (int i = 0; i < Math.min(3, ps.size()); i++) {
                ServerPlayer p = ps.get(i);
                if (Math.abs(p.getX()) < 7 && Math.abs(p.getZ()) < 7) continue;
                Vec3 s = ground(end, p.getX(), p.getZ());
                EVENTS.add(new double[]{31, s.x, s.y, s.z, 0});
                fx(end, s, "lines hex %s 4.2 0 BFEFFF 32");
                sound(end, s, "block.snow.break", 2f, 0.85f);
            }
        }
        if (t == 31) for (double[] e : EVENTS) {
            BlockPos o = BlockPos.containing(e[1], e[2], e[3]);
            BlockState ice = Blocks.PACKED_ICE.defaultBlockState();
            for (int x = -4; x <= 4; x++) for (int y = 0; y <= 4; y++) for (int z = -4; z <= 4; z++) {
                double r = Math.sqrt(x * x + y * y + z * z);
                if (r < 3.5 || r > 4.5) continue;
                BlockPos bp = o.offset(x, y, z);
                if (end.getBlockState(bp).isAir()) TempBlocks.put(end, bp, ice, 160);
            }
            Vec3 s = new Vec3(e[1], e[2], e[3]);
            fx(end, s, "puff shard %s 2 2 2 0.05 20 1 BFEFFF");
            sound(end, s, "entity.dragon_fireball.explode", 2f, 1.7f);
            sound(end, s, "block.glass.break", 2f, 1.3f);
            IGLOOS.add(new double[]{end.getServer().getTickCount() + 160, e[1], e[2], e[3]});
        }
        return t >= 40;
    }

    // DPB mod 1.0.40: al romperse un iglu (TempBlocks ya lo quita) congela 6 a quien siga dentro / ejecutor: tick / forzar: cp/a32
    private static void igloos(ServerLevel end) {
        int now = end.getServer().getTickCount();
        IGLOOS.removeIf(e -> {
            if (now < e[0]) {
                if (now % 20 == 0) for (ServerPlayer p : targets(end))
                    if (p.position().distanceTo(new Vec3(e[1], e[2], e[3])) <= 4)
                        p.addEffect(new MobEffectInstance(MobEffects.MOVEMENT_SLOWDOWN, 30, 1, true, false));
                return false;
            }
            Vec3 s = new Vec3(e[1], e[2] + 1, e[3]);
            fx(end, s, "puff shard %s 2 2 2 0.05 30 1 BFEFFF");
            sound(end, s, "block.glass.break", 2f, 1f);
            for (ServerPlayer p : targets(end)) if (p.position().distanceTo(s) <= 5.5) hit(end, p, 6);
            return true;
        });
    }

    // ---- utilidades
    private static EnderDragon dragon(ServerLevel end) {
        for (EnderDragon d : end.getEntities(EntityType.ENDER_DRAGON, x -> x.getTags().contains("dke.started") && !x.getTags().contains("trueEnding_mirrordragon")))
            return d;
        return null;
    }

    private static List<ServerPlayer> targets(ServerLevel end) {
        List<ServerPlayer> l = new ArrayList<>();
        for (ServerPlayer p : end.players())
            if (!p.isSpectator() && !p.isCreative() && p.isAlive() && DragonTick.inLair(p)) l.add(p);
        java.util.Collections.shuffle(l, new java.util.Random(end.random.nextLong()));
        return l;
    }

    private static Vec3 ground(ServerLevel end, double x, double z) {
        return new Vec3(x, end.getHeight(Heightmap.Types.MOTION_BLOCKING, Mth.floor(x), Mth.floor(z)), z);
    }

    private static float sm(float x) { x = Mth.clamp(x, 0, 1); return x * x * (3 - 2 * x); }

    private static UUID key(ServerPlayer p, int n) { return new UUID(p.getUUID().getMostSignificantBits() ^ n, p.getUUID().getLeastSignificantBits()); }

    private static void hit(ServerLevel end, ServerPlayer p, int dmg) { run(end, p, p.position(), "function dke:f1/cph {d:" + dmg + "}"); }

    private static void fx(ServerLevel end, Vec3 at, String fmt) {
        run(end, null, at, "dpbvfx " + fmt.replace("%s", String.format(Locale.ROOT, "%.2f %.2f %.2f", at.x, at.y, at.z)));
    }

    private static void run(ServerLevel end, ServerPlayer as, Vec3 at, String cmd) {
        MinecraftServer srv = end.getServer();
        var src = srv.createCommandSourceStack().withSuppressedOutput().withPermission(4).withLevel(end).withPosition(at);
        if (as != null) src = src.withEntity(as);
        srv.getCommands().performPrefixedCommand(src, cmd);
    }

    private static void sound(ServerLevel end, Vec3 at, String id, float vol, float pitch) {
        SoundEvent s = BuiltInRegistries.SOUND_EVENT.get(ResourceLocation.withDefaultNamespace(id));
        if (s != null) end.playSound(null, at.x, at.y, at.z, s, SoundSource.HOSTILE, vol, pitch);
    }
}
