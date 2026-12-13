package dpb.ai.dragon;

import dpb.island.IslandLayout;
import dpb.vfx.VfxPayload;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.sounds.SoundEvents;
import net.minecraft.sounds.SoundSource;
import net.minecraft.tags.DamageTypeTags;
import net.minecraft.util.Mth;
import net.minecraft.world.InteractionHand;
import net.minecraft.world.damagesource.DamageSource;
import net.minecraft.world.effect.MobEffectInstance;
import net.minecraft.world.effect.MobEffects;
import net.minecraft.world.entity.EntityType;
import net.minecraft.world.entity.LightningBolt;
import net.minecraft.world.entity.boss.enderdragon.EnderDragon;
import net.minecraft.world.entity.boss.enderdragon.phases.EnderDragonPhase;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.network.PacketDistributor;

import java.util.HashMap;
import java.util.Map;
import java.util.UUID;

/**
 * THE FINAL ROAR (fase 4): al perder Prime el dragon no muere.
 * <ol>
 *   <li>RISE: le sale la luz de dentro (rayos como al morir) y vuela hasta flotar sobre el centro (ritual de TRU.E).</li>
 *   <li>ARRIVE: temblor de pantalla, rugido enorme con rayos y un empujon que aleja a todos (se puede caer de la isla).</li>
 *   <li>HOLD: suspendido en un pilar de luz; quien entra al pilar sube flotando hasta su altura. Lanza sin parar la espiral
 *       de pilares hacia fuera ({@link RoarSpiral}). Solo muere con un golpe cuerpo a cuerpo de un jugador.</li>
 * </ol>
 * Lo empiezan las funciones (compat/final_roar_start -> /dpbhook roar) y el dragon lleva el tag {@link #TAG}.
 */
public final class FinalRoar {
    public static final String TAG = "dke.fr";
    private static final int RISE = 90, ARRIVE = 30;
    private static final double HOVER = 57;   // 1.0.2g: 30 bloques mas alto
    /** 1.0.2g: todo el interior del anillo donde nacen los pilares es el haz que eleva. */
    private static final double PILLAR_R = RoarSpiral.R0;
    /** 1.0.2g: si en 1 minuto suspendido nadie lo mata, las espirales vuelven atras (3 s) y la mega explosion: derrota. */
    private static final int LIMIT = 1200, REWIND = 60;

    private static final class State {
        int t;
        Vec3 from;
        long spiralStart = -1, rewind = -1;
        final java.util.List<Meteor> meteors = new java.util.ArrayList<>();
    }

    /** Meteorito: carga magica (item_display) que cae del cielo con estela de fuego morado. */
    private static final class Meteor {
        net.minecraft.world.entity.Display.ItemDisplay e;
        Vec3 pos, vel;
        int age;
        float size = 3;   // 1.0.2g: tamano al azar
    }

    private static final Map<UUID, State> STATES = new HashMap<>();

    private FinalRoar() {}

    public static void begin(EnderDragon d) {
        d.addTag(TAG);
        d.addTag("trueEnding_dragon_noAI");   // TRU.E deja de mover y de atacar con el dragon
        d.setItemInHand(InteractionHand.MAIN_HAND, ItemStack.EMPTY);   // sin totem: el golpe final lo mata
        State s = new State();
        s.from = d.position();
        STATES.put(d.getUUID(), s);
        send((ServerLevel) d.level(), new VfxPayload(VfxPayload.DEATHRAYS, d.getId(), 0, 0, 0, 0, 0, 0, 0xE9B8FF, 1f, RISE + ARRIVE, 0, 0));
    }

    private static Vec3 target() {
        return new Vec3(0.5, IslandLayout.CENTER_Y + HOVER, 0.5);
    }

    private static boolean holding(EnderDragon d) {
        State s = STATES.get(d.getUUID());
        return s != null && s.t > RISE + ARRIVE;
    }

    /** Cada tick del dragon con el tag (DragonPrimeBattle). */
    public static void tick(EnderDragon d) {
        ServerLevel l = (ServerLevel) d.level();
        State s = STATES.computeIfAbsent(d.getUUID(), k -> {
            State n = new State();
            n.from = d.position();
            n.t = RISE + ARRIVE;   // el servidor se reinicio a mitad: sigue suspendido
            return n;
        });
        s.t++;
        if (d.getPhaseManager().getCurrentPhase().getPhase() != EnderDragonPhase.HOVERING) d.getPhaseManager().setPhase(EnderDragonPhase.HOVERING);
        d.setDeltaMovement(Vec3.ZERO);
        Vec3 tg = target();
        if (s.t <= RISE) {
            double f = s.t / (double) RISE, e = f * f * (3 - 2 * f);
            Vec3 p = s.from.lerp(tg, e).add(0, Math.sin(f * Math.PI) * 10, 0);   // sube en arco
            Vec3 mv = p.subtract(d.position());
            d.setInvulnerable(true);
            place(d, p, mv.horizontalDistanceSqr() > 1e-4 ? yawTo(mv) : d.getYRot());
            if (s.t % 8 == 0) l.playSound(null, d.blockPosition(), SoundEvents.ENDER_DRAGON_FLAP, SoundSource.HOSTILE, 4f, 0.7f);
            return;
        }
        if (s.t == RISE + 1) arrive(l, d);
        if (s.t <= RISE + ARRIVE) {
            d.setInvulnerable(true);
            place(d, tg, d.getYRot());   // 1.0.2g: quieto, sin girar como loco
            return;
        }
        // suspendido
        d.setInvulnerable(false);
        Player near = l.getNearestPlayer(d, 160);
        float yaw = d.getYRot();
        if (near != null) {
            float want = yawTo(near.position().subtract(d.position()));
            yaw = yaw + Mth.clamp(Mth.wrapDegrees(want - yaw) * 0.03f, -0.6f, 0.6f);   // 1.0.2g: gira despacio hacia el jugador
        }
        place(d, tg.add(0, Math.sin(s.t * 0.05) * 0.6, 0), yaw);
        if (s.spiralStart < 0) s.spiralStart = l.getGameTime();
        long st = s.spiralStart;
        int h = s.t - RISE - ARRIVE;
        if (h == LIMIT) s.rewind = l.getGameTime();
        if (h % 40 == 1 || h == LIMIT)
            send(l, new VfxPayload(VfxPayload.SPIRAL, 0, tg.x, IslandLayout.CENTER_Y, tg.z, s.rewind, tg.y, 0, 0xD9A6FF, (float) PILLAR_R, 60, (int) st, 0));
        if (h >= LIMIT + REWIND) { lose(l, d, s); return; }
        if (s.rewind >= 0) rewindFx(l, d, h - LIMIT);
        lift(l, d);
        if (s.rewind < 0) spiralHits(l, d, st);   // al volver atras ya no hacen dano
        storm(l, s, h);
        dpb.island.IslandBreak.tick(l, h, LIMIT);   // 1.0.18: la isla se va rompiendo
        if (s.t % 60 == 0) l.playSound(null, d.blockPosition(), SoundEvents.ENDER_DRAGON_GROWL, SoundSource.HOSTILE, 5f, 0.55f);
        // la explosion de la muerte del dragon suena en bucle y la luz de dentro no se apaga
        if (h % 170 == 1) for (ServerPlayer p : l.players())
            l.playSound(null, p.blockPosition(), SoundEvents.ENDER_DRAGON_DEATH, SoundSource.HOSTILE, 2.5f, 0.85f);
        if (h % 100 == 1) send(l, new VfxPayload(VfxPayload.DEATHRAYS, d.getId(), 0, 0, 0, 0, 0, 0, 0xE9B8FF, 1f, 110, 1, 0));
        // 1.0.2g: tras el golpe de la llegada la pantalla sigue temblando ligero todo el rato (modo 3 = constante)
        if (h % 40 == 1) send(l, new VfxPayload(VfxPayload.SHAKE, 0, 0, 0, 0, 0, 0, 0, 0, 0.3f, 44, 3, 0));
    }

    /** 1.0.2g: rayos morados neon y meteoritos (cargas magicas con estela de fuego morado) mientras esta suspendido. */
    private static void storm(ServerLevel l, State s, int h) {
        var r = l.random;
        double cy = IslandLayout.CENTER_Y;
        if (h % 9 == 0) {   // rayo morado
            double a = r.nextDouble() * Math.PI * 2, rr = 14 + r.nextDouble() * 70;
            int x = Mth.floor(Math.cos(a) * rr), z = Mth.floor(Math.sin(a) * rr);
            int y = l.getHeight(net.minecraft.world.level.levelgen.Heightmap.Types.MOTION_BLOCKING, x, z);
            if (y > l.getMinBuildHeight() + 2) {
                send(l, new VfxPayload(VfxPayload.BOLT, 0, x + 0.5, y, z + 0.5, 0, 0, 0, r.nextBoolean() ? 0xC040FF : 0xFF50F0, 90f, 14, r.nextInt(1 << 30), 0, 0f, ""));
                l.playSound(null, x, y, z, SoundEvents.LIGHTNING_BOLT_THUNDER, SoundSource.WEATHER, 3f, 0.9f + r.nextFloat() * 0.3f);
            }
        }
        // 1.0.2g: meteoritos mas grandes (escala 4..8) a ratos al azar y en cualquier punto de la isla
        if (r.nextInt(16) == 0 && s.meteors.size() < 10) {   // meteorito
            double a = r.nextDouble() * Math.PI * 2, rr = 8 + r.nextDouble() * 100;
            Vec3 hit = new Vec3(Math.cos(a) * rr, cy, Math.sin(a) * rr);
            Vec3 from = hit.add((r.nextDouble() - 0.5) * 60, 90, (r.nextDouble() - 0.5) * 60);
            Meteor m = new Meteor();
            m.size = 4 + r.nextFloat() * 4;
            m.pos = from; m.vel = hit.subtract(from).normalize().scale(1.4 + r.nextDouble() * 0.8);
            m.e = EntityType.ITEM_DISPLAY.create(l);
            if (m.e != null) {
                var item = net.minecraft.core.registries.BuiltInRegistries.ITEM.get(net.minecraft.resources.ResourceLocation.fromNamespaceAndPath("illagerinvasion", "magical_fire_charge"));
                net.minecraft.nbt.CompoundTag tag = new net.minecraft.nbt.CompoundTag();
                tag.putString("billboard", "center");
                tag.putInt("teleport_duration", 1);
                net.minecraft.nbt.CompoundTag br = new net.minecraft.nbt.CompoundTag(); br.putInt("sky", 15); br.putInt("block", 15);
                tag.put("brightness", br);
                net.minecraft.nbt.CompoundTag it = new net.minecraft.nbt.CompoundTag();
                it.putString("id", net.minecraft.core.registries.BuiltInRegistries.ITEM.getKey(item == net.minecraft.world.item.Items.AIR ? net.minecraft.world.item.Items.FIRE_CHARGE : item).toString());
                it.putInt("count", 1);
                tag.put("item", it);
                net.minecraft.nbt.CompoundTag tr = new net.minecraft.nbt.CompoundTag();
                tr.put("left_rotation", floats(0, 0, 0, 1)); tr.put("right_rotation", floats(0, 0, 0, 1));
                tr.put("translation", floats(0, 0, 0)); tr.put("scale", floats(m.size, m.size, m.size));
                tag.put("transformation", tr);
                m.e.load(m.e.saveWithoutId(new net.minecraft.nbt.CompoundTag()).merge(tag));
                m.e.moveTo(from.x, from.y, from.z);
                m.e.addTag("dke.fr.met");
                l.addFreshEntity(m.e);
                s.meteors.add(m);
            }
        }
        for (java.util.Iterator<Meteor> it = s.meteors.iterator(); it.hasNext(); ) {
            Meteor m = it.next();
            m.age++;
            if (m.age == 2) {   // la estela y el aura cuando el cliente ya tiene la entidad
                send(l, new VfxPayload(VfxPayload.TRAIL, m.e.getId(), 0, 0, 0, 0, 0, 0, 0xB04CFF, 0.8f * m.size, 60, 0, 0.35f * m.size));   // 1.0.2g: estela mas grande
                send(l, new VfxPayload(VfxPayload.AURA, m.e.getId(), 0, 0, 0, 0, 0, 0, 0xB04CFF, 0.75f * m.size, 200, 0, 0, 0f, "flame_aura"));
            }
            m.pos = m.pos.add(m.vel);
            m.e.teleportTo(m.pos.x, m.pos.y, m.pos.z);
            net.minecraft.core.BlockPos bp = net.minecraft.core.BlockPos.containing(m.pos);
            if (m.age > 200 || (m.age > 3 && !l.getBlockState(bp).isAir()) || m.pos.y < l.getMinBuildHeight()) {
                meteorHit(l, m.pos, m.size);
                m.e.discard();
                it.remove();
            }
        }
    }

    private static net.minecraft.nbt.ListTag floats(float... v) {
        net.minecraft.nbt.ListTag t = new net.minecraft.nbt.ListTag();
        for (float f : v) t.add(net.minecraft.nbt.FloatTag.valueOf(f));
        return t;
    }

    /** Impacto del meteorito (1.0.2g: onda, alcance y fuego segun su tamano). */
    private static void meteorHit(ServerLevel l, Vec3 p, float size) {
        float k = size / 3f;
        send(l, new VfxPayload(VfxPayload.BLASTWAVE, 0, p.x, p.y + 0.5, p.z, 0, 0, 0, 0xB04CFF, 3.5f * k, 20, 0, 0));
        send(l, new VfxPayload(VfxPayload.SHAKE, 0, 0, 0, 0, 0, 0, 0, 0, 1.4f * Math.min(1.3f, k), 16, 0, 0));   // DPB mod 1.0.30: cada meteorito sacude mas que el temblor constante
        l.playSound(null, p.x, p.y, p.z, SoundEvents.GENERIC_EXPLODE.value(), SoundSource.HOSTILE, 4f, 0.7f);
        for (ServerPlayer pl : l.players()) {
            if (pl.isSpectator() || pl.isCreative() || pl.distanceToSqr(p) > 16 * k * k) continue;
            pl.hurt(l.damageSources().magic(), 6f);
            Vec3 dir = pl.position().subtract(p).normalize();
            pl.setDeltaMovement(dir.x * 1.1, 0.6, dir.z * 1.1);
            pl.hurtMarked = true;
        }
        // un poco de fuego magico donde cae (si esta Illager Invasion)
        var fire = net.minecraft.core.registries.BuiltInRegistries.BLOCK.get(net.minecraft.resources.ResourceLocation.fromNamespaceAndPath("illagerinvasion", "magic_fire"));
        if (fire == net.minecraft.world.level.block.Blocks.AIR) fire = net.minecraft.world.level.block.Blocks.SOUL_FIRE;
        int fr = Math.max(2, Math.round(k * 2.2f));   // 1.0.2g: radio de fuego morado alrededor del impacto
        for (int dx = -fr; dx <= fr; dx++) for (int dz = -fr; dz <= fr; dz++) {
            if (dx * dx + dz * dz > fr * fr + 1) continue;
            int x = Mth.floor(p.x) + dx, z = Mth.floor(p.z) + dz;
            net.minecraft.core.BlockPos top = new net.minecraft.core.BlockPos(x, l.getHeight(net.minecraft.world.level.levelgen.Heightmap.Types.MOTION_BLOCKING, x, z), z);
            if (l.random.nextInt(4) != 0 && l.getBlockState(top).isAir() && fire.defaultBlockState().canSurvive(l, top)) l.setBlock(top, fire.defaultBlockState(), 3);
        }
    }

    /**
     * 1.0.2g: DERROTA. Pasado el minuto: mega explosion (fogonazo, anillos, temblor), todos salen volando hacia el vacio
     * (sin proteccion de caida) y el dragon desaparece sin morir. Las funciones vuelven a dejar la isla con las perlas.
     */
    private static void lose(ServerLevel l, EnderDragon d, State s) {
        Vec3 c = d.position();
        send(l, new VfxPayload(VfxPayload.SHOCKWAVE, 0, c.x, c.y, c.z, 0, IslandLayout.CENTER_Y, 0, 0, 680f, 110, 0, 0));
        // 1.0.2g: muchas ondas expansivas a la vez (distintos tamanos y velocidades) y anillos en el suelo
        for (int i = 0; i < 6; i++) {
            float sz = 80f + i * 60f;
            send(l, new VfxPayload(VfxPayload.RING, 0, c.x, IslandLayout.CENTER_Y + 1 + i * 0.5, c.z, 0, 0, 0, i % 2 == 0 ? 0xE9B8FF : 0xFFFFFF, sz, 30 + i * 12, 0, 0));
        }
        for (int i = 0; i < 4; i++) send(l, new VfxPayload(VfxPayload.SHOCKWAVE, 0, c.x, c.y + (i - 1.5) * 6, c.z, 0, IslandLayout.CENTER_Y, 0, 0, 300f + i * 150f, 70 + i * 20, 0, 0));
        send(l, new VfxPayload(VfxPayload.SHAKE, 0, 0, 0, 0, 0, 0, 0, 0, 5f, 70, 0, 0));
        var srv = l.getServer();
        var src = srv.createCommandSourceStack().withSuppressedOutput().withLevel(l);
        srv.getCommands().performPrefixedCommand(src, "scoreboard players set $fpo dke.isl 1");
        for (ServerPlayer p : l.players()) {
            l.playSound(null, p.blockPosition(), SoundEvents.GENERIC_EXPLODE.value(), SoundSource.HOSTILE, 10f, 0.4f);
            l.playSound(null, p.blockPosition(), SoundEvents.ENDER_DRAGON_DEATH, SoundSource.HOSTILE, 6f, 0.5f);
            if (p.isSpectator()) continue;
            p.removeEffect(MobEffects.SLOW_FALLING);
            Vec3 off = new Vec3(p.getX(), 0, p.getZ());
            Vec3 dir = off.lengthSqr() < 0.25 ? new Vec3(1, 0, 0) : off.normalize();
            push(p, dir, 70, 25, 3.9);   // 1.0.2i: si fallas, el triple: ~300 hacia atras y ~150 hacia arriba
            p.addTag(PUSHED);
        }
        for (Meteor m : s.meteors) m.e.discard();
        s.meteors.clear();
        end(d);
        if (l.getDragonFight() != null) l.getDragonFight().setDragonKilled(d);   // vanilla no vuelve a sacar otro dragon
        d.discard();
        srv.getCommands().performPrefixedCommand(src, "function dke:compat/roar_lost");
    }

    /** 1.0.2g: mientras los pilares vuelven atras (ultimos 3 s): sonidos que suben de tono y temblor creciente. */
    private static void rewindFx(ServerLevel l, EnderDragon d, int k) {
        float f = Mth.clamp(k / (float) REWIND, 0f, 1f);
        for (ServerPlayer p : l.players()) {
            if (k % 4 == 0) l.playSound(null, p.blockPosition(), SoundEvents.BEACON_DEACTIVATE, SoundSource.HOSTILE, 2f, 0.5f + f * 1.3f);
            if (k % 10 == 0) l.playSound(null, p.blockPosition(), SoundEvents.PORTAL_TRIGGER, SoundSource.HOSTILE, 1.2f, 0.6f + f);
            if (k % 6 == 0) l.playSound(null, p.blockPosition(), SoundEvents.RESPAWN_ANCHOR_CHARGE, SoundSource.HOSTILE, 2f, 0.5f + f);
            if (k == REWIND - 12) l.playSound(null, p.blockPosition(), SoundEvents.WARDEN_SONIC_CHARGE, SoundSource.HOSTILE, 4f, 0.6f);
        }
        if (k % 10 == 0) send(l, new VfxPayload(VfxPayload.SHAKE, 0, 0, 0, 0, 0, 0, 0, 0, 0.5f + f * 2f, 14, 0, 0));
    }

    /** Llega al centro: temblor, rugido, rayos alrededor y empujon hacia fuera. */
    private static void arrive(ServerLevel l, EnderDragon d) {
        send(l, new VfxPayload(VfxPayload.SHAKE, 0, 0, 0, 0, 0, 0, 0, 0, 4.2f, 70, 0, 0));   // 1.0.2f: mucho mas fuerte
        for (ServerPlayer p : l.players()) {
            l.playSound(null, p.blockPosition(), SoundEvents.ENDER_DRAGON_GROWL, SoundSource.HOSTILE, 10f, 0.45f);
            l.playSound(null, p.blockPosition(), SoundEvents.ENDER_DRAGON_DEATH, SoundSource.HOSTILE, 3f, 0.6f);
            l.playSound(null, p.blockPosition(), SoundEvents.LIGHTNING_BOLT_THUNDER, SoundSource.WEATHER, 6f, 0.6f);
            Vec3 off = new Vec3(p.getX(), 0, p.getZ());
            double dist = off.length();
            if (p.isSpectator()) continue;   // 1.0.2i: da igual donde estes
            Vec3 dir = dist < 0.5 ? new Vec3(1, 0, 0) : off.scale(1 / dist);
            // 1.0.2i: ~100 bloques hacia atras y ~50 hacia arriba (pushTick); el golpe contra el suelo no hace dano (onFall)
            push(p, dir, 11, 1, 2.45);   // 1.0.6: un 30 % menos (antes 16 ticks y 3.5 de subida); el de fallar sigue igual
            p.addTag(PUSHED);
        }
        for (int i = 0; i < 10; i++) {
            double a = i * Math.PI * 2 / 10 + l.random.nextDouble() * 0.3, r = 10 + l.random.nextDouble() * 30;
            int x = Mth.floor(Math.cos(a) * r), z = Mth.floor(Math.sin(a) * r);
            LightningBolt b = EntityType.LIGHTNING_BOLT.create(l);
            if (b == null) continue;
            b.moveTo(x + 0.5, l.getHeight(net.minecraft.world.level.levelgen.Heightmap.Types.MOTION_BLOCKING, x, z), z + 0.5);
            b.setVisualOnly(true);
            l.addFreshEntity(b);
        }
    }

    /** 1.0.2g: tag de los jugadores lanzados por el rugido de la llegada: su siguiente caida no hace dano. */
    private static final String PUSHED = "dke.fr.push";

    /** 1.0.2i: empujones largos: el paquete de velocidad del juego se corta en 3.9 por tick, asi que se empuja varios ticks. */
    private static final java.util.Map<java.util.UUID, double[]> PUSHES = new java.util.HashMap<>();

    /** dir horizontal (normalizada), ticks de empuje horizontal (3.9/tick), ticks de subida y velocidad de subida. */
    private static void push(ServerPlayer p, Vec3 dir, int hTicks, int vTicks, double vy) {
        PUSHES.put(p.getUUID(), new double[]{dir.x, dir.z, hTicks, vTicks, vy});
    }

    /** 1.0.2i: cada tick del servidor (End): aplica los empujones pendientes. */
    public static void pushTick(ServerLevel l) {
        if (PUSHES.isEmpty()) return;
        PUSHES.entrySet().removeIf(en -> {
            if (!(l.getPlayerByUUID(en.getKey()) instanceof ServerPlayer p) || p.isSpectator()) return true;
            double[] q = en.getValue();
            Vec3 v = p.getDeltaMovement();
            double vy = q[3] > 0 ? q[4] : v.y;
            p.setDeltaMovement(q[0] * 3.9, vy, q[1] * 3.9);
            p.hurtMarked = true;
            p.fallDistance = 0;
            q[2]--; q[3]--;
            return q[2] <= 0 && q[3] <= 0;
        });
    }

    /** 1.0.2g: sin dano de caida tras el empujon de la llegada (DragonPrimeBattle registra el evento). */
    public static void onFall(net.neoforged.neoforge.event.entity.living.LivingFallEvent e) {
        if (e.getEntity() instanceof ServerPlayer p && p.getTags().contains(PUSHED)) {
            e.setDamageMultiplier(0);
            p.removeTag(PUSHED);
        }
    }

    /**
     * Quien esta dentro del pilar central sube flotando hasta la altura del dragon y se queda ahi. 1.0.2g: la subida y el
     * movimiento libre (andar en el aire con WASD, saltar/agacharse) los hace el cliente (ClientVfx.liftPlayer); aqui solo
     * se quita el dano de caida y se pone caida lenta.
     */
    private static void lift(ServerLevel l, EnderDragon d) {
        double top = d.getY() + 0.3;
        for (ServerPlayer p : l.players()) {
            if (p.isSpectator() || Mth.square(p.getX() - 0.5) + Mth.square(p.getZ() - 0.5) > PILLAR_R * PILLAR_R || p.getY() > top + 3) continue;
            p.fallDistance = 0;
            if (p.tickCount % 20 == 0) p.addEffect(new MobEffectInstance(MobEffects.SLOW_FALLING, 60, 0, true, false, false));
        }
    }

    private static void spiralHits(ServerLevel l, EnderDragon d, long start) {
        double t = l.getGameTime() - start;
        for (ServerPlayer p : l.players()) {
            if (p.isSpectator() || p.isCreative() || p.invulnerableTime > 0) continue;
            double px = p.getX() - 0.5, pz = p.getZ() - 0.5, rr = Math.sqrt(px * px + pz * pz);
            if (rr < RoarSpiral.R0 - 2 || rr > RoarSpiral.RMAX + 2) continue;
            double[] hit = null;
            double[][] box = {null};
            RoarSpiral.forEach(t, (x, z, age, id) -> {
                if (box[0] == null && Mth.square(x - px) + Mth.square(z - pz) < RoarSpiral.HIT * RoarSpiral.HIT) box[0] = new double[]{x, z};
            });
            hit = box[0];
            if (hit != null && p.hurt(l.damageSources().indirectMagic(d, d), 6f)) {
                // 1.0.2f: el pilar te manda hacia atras (lejos del pilar, hacia fuera)
                double dx = px - hit[0], dz = pz - hit[1], dl = Math.sqrt(dx * dx + dz * dz);
                if (dl < 0.05) { dx = px; dz = pz; dl = Math.max(0.05, Math.sqrt(dx * dx + dz * dz)); }
                p.setDeltaMovement(dx / dl * 1.5, 0.5, dz / dl * 1.5);
                p.hurtMarked = true;
            }
        }
    }

    /** Daño al dragon (DragonPrimeBattle): en el ritual nada le hace dano; suspendido solo el golpe cuerpo a cuerpo de un jugador, que lo mata. */
    public static boolean allowDamage(EnderDragon d, DamageSource src) {
        if (!holding(d)) return false;
        return src.getEntity() instanceof Player p && src.getDirectEntity() == p && !src.is(DamageTypeTags.IS_PROJECTILE);
    }

    /** El dragon murio o desaparecio: se apagan la espiral y el pilar. */
    public static void end(EnderDragon d) {
        State st = STATES.remove(d.getUUID());
        if (st == null) return;
        for (Meteor m : st.meteors) m.e.discard();   // 1.0.2g: meteoritos que quedaban en el aire
        d.removeTag(TAG);
        dpb.island.IslandBreak.restore((ServerLevel) d.level());   // 1.0.18: muerto, perdido o parado: el suelo vuelve
        send((ServerLevel) d.level(), new VfxPayload(VfxPayload.SPIRAL, 0, 0, 0, 0, 0, 0, 0, 0, 0f, 0, 0, 0));
    }

    private static void place(EnderDragon d, Vec3 p, float yaw) {
        d.moveTo(p.x, p.y, p.z, yaw, 0f);
        d.yBodyRot = yaw;
        d.yHeadRot = yaw;
    }

    /** Giro del dragon para mirar en la direccion v (el modelo del dragon mira al reves que el resto de entidades). */
    private static float yawTo(Vec3 v) {
        return (float) (180.0 - Mth.atan2(v.x, v.z) * (180.0 / Math.PI));
    }

    private static void send(ServerLevel l, VfxPayload p) {
        PacketDistributor.sendToPlayersInDimension(l, p);
    }

    public static boolean active(EnderDragon d) {
        return d.getTags().contains(TAG);
    }
}
