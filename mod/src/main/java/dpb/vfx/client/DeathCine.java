package dpb.vfx.client;

import com.mojang.blaze3d.vertex.PoseStack;
import com.mojang.blaze3d.vertex.VertexConsumer;
import dpb.vfx.DeathBroadcast;
import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.client.renderer.RenderType;
import net.minecraft.client.renderer.texture.OverlayTexture;
import net.minecraft.core.BlockPos;
import net.minecraft.sounds.SoundEvent;
import net.minecraft.sounds.SoundEvents;
import net.minecraft.sounds.SoundSource;
import net.minecraft.util.Mth;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.entity.boss.enderdragon.EnderDragon;
import net.minecraft.world.level.block.Blocks;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.level.levelgen.Heightmap;
import net.minecraft.world.level.levelgen.feature.SpikeFeature.EndSpike;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.client.event.ClientTickEvent;
import net.neoforged.neoforge.client.event.RenderGuiEvent;
import net.neoforged.neoforge.client.event.RenderLevelStageEvent;
import org.joml.Matrix4f;
import org.joml.Quaternionf;
import org.joml.Vector3f;

import java.util.ArrayList;
import java.util.List;

/**
 * DPB mod 1.0.2g: MUERTE CINEMATOGRAFICA del dragon, toda en el cliente (ondas, brillo, estrellas, explosiones, esquirlas).
 * DPB mod 1.0.27: rehecha como una pelicula de 15 s con camara guionizada (Cinema.script):
 *  - 0-60 SIGUE AL DRAGON: la camara lo rodea de cerca mientras revienta por dentro.
 *  - 60-140 TORRES: 4 planos rapidos desde angulos distintos, cada uno a una torre que revienta en ese momento (el servidor las
 *    rompe con el mismo orden y los mismos ticks: DeathBroadcast.TOWER_AT, Pillars.wreckPlan).
 *  - 140-200 PLANO LEJANO acostado (roll): ondas expansivas hacia el infinito, las torres que quedan revientan y trozos de la
 *    isla se desprenden y se los lleva la onda.
 *  - 200-262 IMPLOSION: la camara se acerca al dragon en espiral dando vueltas; los trozos vuelven hacia el con aura morada y
 *    las ondas van hacia dentro cada vez mas rapido; el cielo se resquebraja (GlassCeiling, como en la invocacion).
 *  - 262-300 SUPERNOVA: silencio de un instante, explosion morada gigante que lo consume todo y la pantalla se queda blanca;
 *    el servidor pone a cada jugador a salvo en el suelo (DeathBroadcast) y el blanco se disuelve.
 * Ejecutor: cliente (paquete DEATHCINE) / forzar: matar al dragon (/dpb skip roar y golpearlo)
 */
public final class DeathCine {
    private static final int DRAGON = 200, TOWERS = 60, WIDE = 140, IMPLODE = 200, NOVA_IN = 262, NOVA = 268;
    private static final int LIFE = DeathBroadcast.END, FLASH_HOLD = 40, FLASH_OUT = 200;
    private static final double GROUND = 63;
    /** estrellas: x, y, z, vx, vy, vz, edad, vida, tamano */
    private static final List<double[]> STARS = new ArrayList<>();
    /** esquirlas de alma: posicion, velocidad y estela (puntos, el primero el mas nuevo) */
    private static final class Shard { Vec3 p, v; int age, life; final java.util.ArrayDeque<Vec3> tr = new java.util.ArrayDeque<>(); }
    private static final List<Shard> SHARDS = new ArrayList<>();
    /** ondas en planos al azar alrededor del dragon: {edad, nx, ny, nz, color, velocidad} */
    private static final List<float[]> WAVES = new ArrayList<>();
    /** ondas grandes: {nace, velocidad, color, hacia dentro 0/1, duracion, nx, ny, nz} */
    private static final List<float[]> BIG = new ArrayList<>();
    /** trozos de la isla que se desprenden y luego vuelven al dragon */
    private static final class Frag {
        Vec3 p, v, p0;
        BlockState top;
        int[] rel;
        Vector3f axis;
        float spin, delay;
        boolean gone;
    }
    private static final List<Frag> FRAGS = new ArrayList<>();
    private static final java.util.Set<Integer> DONE = new java.util.HashSet<>();
    private static int ent = -1, age;
    private static Vec3 pos, core;
    private static List<EndSpike> towers;
    private static float a0, wa0;

    private DeathCine() {}

    public static void init() {
        ClientHub.tick(DeathCine::onTick);
        ClientHub.render((RenderLevelStageEvent e) -> { onRender(e); VfxBuffers.flush(); });   // 1.0.2h: buffer propio
        ClientHub.render(DeathCine::onBlocks);
        ClientHub.gui(DeathCine::onGui);
    }

    /**
     * 1.0.2h: el servidor avisa a TODOS los jugadores del End de que el dragon muere (aunque esten lejos y no lo vean).
     * DPB mod 1.0.27: key = clave de los pilares (-1 = sin torres) y seed = orden en que revientan.
     */
    static void start(int id, Vec3 at, int key, int seed) {
        if (!DONE.add(id) && ent == id) return;
        begin(id, at, key, seed);
    }

    private static void begin(int id, Vec3 at, int key, int seed) {
        Minecraft mc = Minecraft.getInstance();
        ent = id; age = 0; pos = at; core = at;
        WAVES.clear(); STARS.clear(); SHARDS.clear(); BIG.clear(); FRAGS.clear();
        towers = null;
        if (key >= 0) {
            List<EndSpike> l = new ArrayList<>(dpb.island.Pillars.spikesFor(key));
            java.util.Collections.shuffle(l, new java.util.Random(seed));
            towers = l;
        }
        Vec3 me = mc.player != null ? mc.player.position() : at.add(1, 0, 0);
        a0 = (float) Math.atan2(me.z - at.z, me.x - at.x);
        wa0 = a0 + 2.4f;
        Cinema.script(LIFE, DeathCine::shot);
    }

    // ------------------------------------------------------------------------------------------------ guion de la camara

    private static float sm(float x) { x = Mth.clamp(x, 0f, 1f); return x * x * (3 - 2 * x); }

    /** DPB mod 1.0.27: plano de la camara en el tiempo t (ver cabecera) / ejecutor: Cinema.script / forzar: matar al dragon */
    private static Cinema.Shot shot(float t) {
        Vec3 d = core;
        if (t < TOWERS || towers == null && t < WIDE) {   // de cerca alrededor del dragon
            float u = t / (towers == null ? WIDE : TOWERS);
            double a = a0 + 1.7 * u, r = 30 - 7 * u, h = 1 + 5 * u;
            return new Cinema.Shot(d.add(Math.cos(a) * r, h, Math.sin(a) * r), d, 4 * Mth.sin(t * 0.05f));
        }
        if (t < WIDE) {   // 4 cortes a 4 torres
            int i = Mth.clamp((int) ((t - TOWERS) / 20), 0, 3);
            float u = (t - TOWERS - 20 * i) / 20f;
            EndSpike s = towers.get(i);
            Vec3 base = new Vec3(s.getCenterX() + 0.5, dpb.island.Pillars.TOP_Y, s.getCenterZ() + 0.5);
            double out = Math.atan2(s.getCenterZ(), s.getCenterX()), side = (i % 2 == 0 ? 1 : -1) * (1.15 + 0.15 * i);
            double ca = out + side + 0.15 * u * (i % 2 == 0 ? 1 : -1), dist = 36 - 7 * u;
            Vec3 cam = base.add(Math.cos(ca) * dist, (i % 2 == 0 ? 6 : 16) + 4 * u, Math.sin(ca) * dist);
            Vec3 look = base.add(Math.cos(out) * 6, 16 + 5 * u, Math.sin(out) * 6);
            return new Cinema.Shot(cam, look, (i % 2 == 0 ? -1 : 1) * (7 + 6 * u));
        }
        Vec3 mid = new Vec3(0.5, GROUND, 0.5);
        if (t < IMPLODE) {   // plano lejano acostado
            float u = (t - WIDE) / (IMPLODE - WIDE);
            double a = wa0 + 0.22 * u;
            return new Cinema.Shot(new Vec3(Math.cos(a) * 100, GROUND + 72 - 6 * u, Math.sin(a) * 100), mid.add(0, 4, 0), -20 - 6 * u);
        }
        if (t < NOVA_IN) {   // implosion: en espiral hacia el dragon, dando una vuelta entera
            float u = (t - IMPLODE) / (NOVA_IN - IMPLODE), k = sm(u);
            Vec3 c = mid.add(0, 4, 0).lerp(d, k);
            double a = wa0 + 0.22 + 5.5 * Math.pow(u, 1.6), r = 14 + 86 * Math.pow(1 - u, 2.2);
            double y = Mth.lerp(k, GROUND + 66, d.y + 3);
            return new Cinema.Shot(new Vec3(c.x + Math.cos(a) * r, y, c.z + Math.sin(a) * r), c, -26 * (1 - u) - 360 * k);
        }
        float u = Mth.clamp((t - NOVA_IN) / (LIFE - NOVA_IN), 0, 1);   // supernova: se aparta con el golpe
        double a = wa0 + 5.72 + 0.4 * u, r = 14 + 30 * sm(u * 1.4f);
        float kick = t > NOVA ? 3 * Mth.sin(t * 2.3f) * (1 - u) : 0;
        return new Cinema.Shot(d.add(Math.cos(a) * r, 3 + 4 * u, Math.sin(a) * r), d, kick);
    }

    // ------------------------------------------------------------------------------------------------ tiempo

    private static void reset() {
        ent = -1; WAVES.clear(); STARS.clear(); SHARDS.clear(); BIG.clear(); FRAGS.clear(); towers = null;
    }

    private static void snd(Minecraft mc, Vec3 at, SoundEvent s, float vol, float pitch) {
        mc.level.playLocalSound(at.x, at.y, at.z, s, SoundSource.HOSTILE, vol, pitch, false);
    }

    /** Busca un dragon moribundo nuevo (si no llego el paquete) y avanza el guion: efectos y sonidos de cada parte. */
    private static void onTick(ClientTickEvent.Post e) {
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) { reset(); DONE.clear(); return; }
        if (ent < 0 && (mc.level.getGameTime() & 3) == 0) {
            for (Entity en : mc.level.entitiesForRendering()) {
                if (en instanceof EnderDragon d && d.dragonDeathTime > 0 && d.dragonDeathTime < 40 && DONE.add(d.getId())) {
                    begin(d.getId(), d.position().add(0, 2.5, 0), -1, 0);
                    break;
                }
            }
        }
        if (ent < 0) return;
        Entity d = mc.level.getEntity(ent);
        if (d != null && age < DRAGON) { pos = d.position().add(0, 2.5, 0); core = pos; }
        age++;
        var r = mc.level.random;
        Vec3 ear = mc.gameRenderer.getMainCamera().getPosition();
        if (age < DRAGON) dragonFx(mc);
        // torres: destello, onda y explosion en el momento en que revientan (el servidor rompe los bloques)
        if (towers != null) for (int i = 0; i < Math.min(towers.size(), DeathBroadcast.TOWER_AT.length); i++) {
            if (age != DeathBroadcast.TOWER_AT[i]) continue;
            EndSpike s = towers.get(i);
            Vec3 b = new Vec3(s.getCenterX() + 0.5, dpb.island.Pillars.TOP_Y + 18, s.getCenterZ() + 0.5);
            ClientVfx.add(4, b.x, b.y, b.z, 0xD060FF, 30f, 12);
            ClientVfx.add(4, b.x, b.y, b.z, 0xFFFFFF, 14f, 8);
            for (int k = 0; k < 3; k++) ExplosiveCompat.boom(b.x + r.nextGaussian() * 3, b.y + r.nextGaussian() * 6, b.z + r.nextGaussian() * 3, 5f);
            BIG.add(new float[]{age, 2.4f, 0xE08CFF, 0, 24, 0, 1, 0, (float) b.x, (float) (dpb.island.Pillars.TOP_Y + 1), (float) b.z});
            snd(mc, ear, SoundEvents.GENERIC_EXPLODE.value(), i < 4 ? 2.5f : 1.2f, 0.5f + r.nextFloat() * 0.2f);
            ClientVfx.shake(i < 4 ? 0.9f : 0.5f, 14);
        }
        // plano lejano: ondas hacia el infinito y trozos de la isla que se desprenden
        if (age >= WIDE && age < IMPLODE) {
            if ((age - WIDE) % 7 == 0) {
                BIG.add(new float[]{age, 8 + r.nextFloat() * 4, r.nextInt(3) == 0 ? 0xFFFFFF : r.nextBoolean() ? 0xB050FF : 0xFF7AE8, 0, 140,
                        (float) (r.nextGaussian() * 0.12), 1, (float) (r.nextGaussian() * 0.12), (float) core.x, (float) GROUND + 1, (float) core.z});
                snd(mc, ear, SoundEvents.GENERIC_EXPLODE.value(), 0.8f, 0.4f + r.nextFloat() * 0.15f);
            }
            if (age == WIDE) { snd(mc, ear, SoundEvents.WARDEN_SONIC_BOOM, 1.5f, 0.5f); ClientVfx.shake(0.6f, 30); }
            if (age < IMPLODE - 2) for (int k = 0; k < 2; k++) frag(mc);
        }
        if (age == IMPLODE - 2) {   // el dragon desaparece dentro de un fogonazo
            ClientVfx.add(4, core.x, core.y, core.z, 0xFFFFFF, 40f, 12);
            for (Frag f : FRAGS) f.p0 = f.p;
        }
        if (age == IMPLODE) { snd(mc, ear, SoundEvents.PORTAL_TRIGGER, 1f, 0.6f); snd(mc, ear, SoundEvents.BEACON_ACTIVATE, 2f, 0.5f); }
        if (age == IMPLODE + 30) snd(mc, ear, SoundEvents.WARDEN_SONIC_CHARGE, 2f, 0.5f);
        // implosion: ondas que vienen de lejos hacia el nucleo, cada vez mas seguidas y rapidas
        if (age >= IMPLODE && age < NOVA_IN - 4) {
            float u = (age - IMPLODE) / (float) (NOVA_IN - IMPLODE);
            int every = Math.max(2, (int) (8 - 6 * u));
            if ((age - IMPLODE) % every == 0)
                BIG.add(new float[]{age, 0, r.nextBoolean() ? 0xC060FF : 0xFFFFFF, 1, Math.max(10, 40 - 30 * u),
                        (float) (r.nextGaussian() * 0.3), 1, (float) (r.nextGaussian() * 0.3), 0, 0, 0});
        }
        if (age == 246) {   // el cielo se resquebraja (el mismo cristal que rompe el huevo en la invocacion, pero en todo el cielo)
            GlassCeiling.build(core.add(0, 80, 0), 420, 130, (x, z) -> Double.NaN);
            snd(mc, ear, SoundEvents.GLASS_BREAK, 2f, 0.5f);
        }
        if (age > 246 && age < NOVA && age % 3 == 0) snd(mc, ear, SoundEvents.GLASS_BREAK, 1.5f, 0.4f + r.nextFloat() * 0.6f);
        if (age == NOVA_IN) snd(mc, ear, SoundEvents.BEACON_DEACTIVATE, 2f, 0.5f);
        if (age == NOVA) {
            snd(mc, ear, SoundEvents.GENERIC_EXPLODE.value(), 4f, 0.4f);
            snd(mc, ear, SoundEvents.GENERIC_EXPLODE.value(), 4f, 0.55f);
            snd(mc, ear, SoundEvents.WARDEN_SONIC_BOOM, 3f, 0.45f);
            snd(mc, ear, SoundEvents.LIGHTNING_BOLT_THUNDER, 3f, 0.6f);
            ClientVfx.shake(1.6f, 34);
        }
        // movimiento
        SHARDS.removeIf(sh -> {
            sh.tr.addFirst(sh.p);
            while (sh.tr.size() > 14) sh.tr.pollLast();
            sh.v = sh.v.scale(0.97).add(0, 0.012, 0);
            sh.p = sh.p.add(sh.v);
            return ++sh.age > sh.life;
        });
        STARS.removeIf(q -> {
            q[0] += q[3]; q[1] += q[4]; q[2] += q[5];
            q[3] *= 0.93; q[4] = q[4] * 0.93 + 0.004; q[5] *= 0.93;
            return ++q[6] > q[7];
        });
        WAVES.removeIf(w -> ++w[0] > 40);
        BIG.removeIf(w -> age - w[0] > w[4]);
        if (age < IMPLODE - 2) for (Frag f : FRAGS) { f.p = f.p.add(f.v); f.v = f.v.scale(0.985).add(0, -0.01, 0); }
        else FRAGS.removeIf(f -> f.gone);
        if (age >= LIFE + FLASH_HOLD + FLASH_OUT) reset();
    }

    /** 1.0.2g: lo de siempre mientras el dragon sigue ahi: ondas, chispas, explosiones moradas y esquirlas de alma. */
    private static void dragonFx(Minecraft mc) {
        var r = mc.level.random;
        int every = Math.max(6, 22 - age / 12);
        if (age < DRAGON - 10 && age % every == 0) {
            float nx = r.nextFloat() * 2 - 1, ny = r.nextFloat() * 2 - 1, nz = r.nextFloat() * 2 - 1;
            if (r.nextInt(3) == 0) { nx = 0; ny = 1; nz = 0; }
            float l = Mth.sqrt(nx * nx + ny * ny + nz * nz) + 1e-4f;
            int c = r.nextInt(3) == 0 ? 0xFFFFFF : r.nextBoolean() ? 0xC060FF : 0xFF7AE8;
            WAVES.add(new float[]{0, nx / l, ny / l, nz / l, c, 1.6f + r.nextFloat() * 1.4f + age / 80f});
            if (age < TOWERS) snd(mc, pos, SoundEvents.GENERIC_EXPLODE.value(), 1.2f + age / 120f, 0.6f + r.nextFloat() * 0.3f);
            ExplosiveCompat.boom(pos.x, pos.y, pos.z, 3f + age / 40f);
            if (age < TOWERS && age % (every * 3) == 0) ClientVfx.shake(0.4f + age / 300f, 12);
        }
        for (int i = 0; i < 4; i++) {
            double a = r.nextDouble() * Math.PI * 2, b = r.nextDouble() * Math.PI - Math.PI / 2, s = 0.6 + r.nextDouble() * 0.8;
            mc.level.addParticle(net.minecraft.core.particles.ParticleTypes.END_ROD, pos.x, pos.y, pos.z,
                    Math.cos(a) * Math.cos(b) * s, Math.sin(b) * s, Math.sin(a) * Math.cos(b) * s);
        }
        if (age % Math.max(3, 10 - age / 30) == 0)
            explode(mc, pos.add((r.nextDouble() - 0.5) * 12, (r.nextDouble() - 0.5) * 5, (r.nextDouble() - 0.5) * 12), 0.8f + age / 160f);
        for (int i = 0; i < 1 + age / 50; i++) {
            Shard sh = new Shard();
            double a = r.nextDouble() * Math.PI * 2, b = (r.nextDouble() - 0.3) * 1.2, sp = 0.5 + r.nextDouble() * 0.7;
            sh.p = pos.add((r.nextDouble() - 0.5) * 3, (r.nextDouble() - 0.5) * 2, (r.nextDouble() - 0.5) * 3);
            sh.v = new Vec3(Math.cos(a) * Math.cos(b) * sp, Math.sin(b) * sp + 0.15, Math.sin(a) * Math.cos(b) * sp);
            sh.life = 30 + r.nextInt(30);
            if (SHARDS.size() < 120) SHARDS.add(sh);
        }
    }

    /** Trozo de la isla (2-6 bloques) que se desprende cerca del borde y sale despedido por la onda. */
    private static void frag(Minecraft mc) {
        if (FRAGS.size() >= 120) return;
        var r = mc.level.random;
        double a = r.nextDouble() * Math.PI * 2, dd = 45 + r.nextDouble() * 90;
        int x = Mth.floor(Math.cos(a) * dd), z = Mth.floor(Math.sin(a) * dd);
        int y = mc.level.getHeight(Heightmap.Types.MOTION_BLOCKING_NO_LEAVES, x, z);
        if (y <= mc.level.getMinBuildHeight() + 1 || y > 110) return;
        Frag f = new Frag();
        BlockState top = mc.level.getBlockState(new BlockPos(x, y - 1, z));
        f.top = top.isAir() || !top.isSolidRender(mc.level, new BlockPos(x, y - 1, z)) ? Blocks.END_STONE.defaultBlockState() : top;
        int n = 2 + r.nextInt(5);
        f.rel = new int[n * 3];
        for (int i = 1; i < n; i++) { f.rel[i * 3] = r.nextInt(2); f.rel[i * 3 + 1] = -r.nextInt(2); f.rel[i * 3 + 2] = r.nextInt(2); }
        f.p = new Vec3(x, y - 1, z);
        double up = 0.25 + r.nextDouble() * 0.4, outv = 0.15 + r.nextDouble() * 0.25;
        f.v = new Vec3(Math.cos(a) * outv, up, Math.sin(a) * outv);
        f.axis = new Vector3f((float) r.nextGaussian(), (float) r.nextGaussian(), (float) r.nextGaussian()).normalize();
        f.spin = 0.05f + r.nextFloat() * 0.12f;
        f.delay = r.nextFloat() * 22;
        FRAGS.add(f);
    }

    /** Posicion de un trozo: en la implosion vuelve al nucleo acelerando y en espiral. */
    private static Vec3 fragAt(Frag f, float t, float pt) {
        if (t < IMPLODE - 2 || f.p0 == null) return f.p.add(f.v.scale(pt));
        float span = NOVA_IN - 6 - IMPLODE - f.delay, u = Mth.clamp((t - IMPLODE - f.delay) / span, 0, 1);
        float k = (float) Math.pow(u, 2.4);
        Vec3 rel = f.p0.subtract(core);
        double sw = 3 * k, cs = Math.cos(sw), sn = Math.sin(sw);
        Vec3 rot = new Vec3(rel.x * cs - rel.z * sn, rel.y, rel.x * sn + rel.z * cs).scale(1 - k);
        if (u >= 1) f.gone = true;
        return core.add(rot);
    }

    /** Explosion morada: destello, chispas, humo morado, particulas de Minecraft y un punado de estrellas gemini. */
    private static void explode(Minecraft mc, Vec3 c, float k) {
        var r = mc.level.random;
        ClientVfx.add(4, c.x, c.y, c.z, r.nextBoolean() ? 0xC060FF : 0xFF7AE8, 3.5f * k, 8);
        for (int i = 0; i < 14; i++) {
            ClientVfx.P q = ClientVfx.add(3, c.x, c.y, c.z, r.nextInt(3) == 0 ? 0xFFFFFF : 0xD070FF, 0.18f * k, 10 + r.nextInt(8));
            Vec3 d = new Vec3(r.nextGaussian(), r.nextGaussian(), r.nextGaussian()).normalize().scale(0.5 + r.nextDouble() * 0.6);
            q.vx = d.x; q.vy = d.y; q.vz = d.z; q.drag = 0.86f;
        }
        for (int i = 0; i < 5; i++) {
            ClientVfx.P q = ClientVfx.add(2, c.x + r.nextGaussian(), c.y + r.nextGaussian(), c.z + r.nextGaussian(), 0x5A1F8A, 1.6f * k, 24 + r.nextInt(12));
            q.vy = 0.05; q.drag = 0.92f;
        }
        ExplosiveCompat.boom(c.x, c.y, c.z, 1.5f + k);
        for (int i = 0; i < 6; i++) mc.level.addParticle(net.minecraft.core.particles.ParticleTypes.DRAGON_BREATH, c.x, c.y, c.z, r.nextGaussian() * 0.2, r.nextGaussian() * 0.2, r.nextGaussian() * 0.2);
        for (int i = 0; i < 8 && STARS.size() < 260; i++) {
            Vec3 d = new Vec3(r.nextGaussian(), r.nextGaussian() * 0.7, r.nextGaussian()).normalize().scale(0.4 + r.nextDouble() * 0.7);
            STARS.add(new double[]{c.x, c.y, c.z, d.x, d.y, d.z, 0, 24 + r.nextInt(20), (0.25 + r.nextDouble() * 0.35) * k});
        }
        mc.level.playLocalSound(c.x, c.y, c.z, SoundEvents.FIREWORK_ROCKET_LARGE_BLAST, SoundSource.HOSTILE, 3f, 0.6f + r.nextFloat() * 0.3f, false);
    }

    // ------------------------------------------------------------------------------------------------ dibujo

    /** Rayos de luz que salen del centro: cada vez mas y mas largos, giran despacio, blancos en el centro y morados en la punta. */
    private static void rays(VertexConsumer vc, Matrix4f m, Vec3 o, float t, float grow, float out, float scale) {
        int n = (int) (8 + 52 * grow);
        java.util.Random r = new java.util.Random(432L);
        float rot = t * 0.01f;
        for (int i = 0; i < n; i++) {
            Vector3f d = new Vector3f((float) r.nextGaussian(), (float) r.nextGaussian(), (float) r.nextGaussian()).normalize();
            d.rotateY(rot * (i % 2 == 0 ? 1 : -1)).rotateX(rot * 0.6f);
            float len = (18 + r.nextFloat() * 42) * (0.3f + 0.7f * grow) * (0.85f + 0.15f * Mth.sin(t * 0.3f + i)) * scale;
            float w = (1.2f + r.nextFloat() * 2.4f) * (0.5f + grow) * Math.max(1, scale * 0.3f);
            Vec3 tip = o.add(d.x * len, d.y * len, d.z * len);
            Intro.ribbon(vc, m, o, o.add(d.x * len * 0.5, d.y * len * 0.5, d.z * len * 0.5), w, 0xFFFFFF, 0.9f * out);
            Intro.ribbon(vc, m, o.add(d.x * len * 0.5, d.y * len * 0.5, d.z * len * 0.5), tip, w * 0.6f, 0xC86EFF, 0.45f * out);
        }
    }

    /** Anillo (textura ring) de radio r con normal n, centrado en o (relativo a la camara). */
    private static void ring(VertexConsumer vc, Matrix4f m, Vec3 o, Vector3f n, float r, int c, float a) {
        Vector3f ref = Math.abs(n.y) > 0.9f ? new Vector3f(1, 0, 0) : new Vector3f(0, 1, 0);
        Vector3f a1 = new Vector3f(n).cross(ref).normalize(), a2 = new Vector3f(n).cross(a1).normalize();
        quad(vc, m, o, a1, a2, r * 2, c, a);
    }

    /** Brillo, rayos, ondas, estrellas, esquirlas, aura de los trozos, nucleo de la implosion y supernova. */
    private static void onRender(RenderLevelStageEvent e) {
        if (ent < 0 || e.getStage() != RenderLevelStageEvent.Stage.AFTER_PARTICLES || pos == null) return;
        float pt = e.getPartialTick().getGameTimeDeltaPartialTick(false), t = age + pt;
        Matrix4f m = e.getPoseStack().last().pose();
        Vec3 cp = e.getCamera().getPosition(), o = core.subtract(cp);
        MultiBufferSource.BufferSource bs = VfxBuffers.get();
        Vector3f l = e.getCamera().getLeftVector(), u = e.getCamera().getUpVector();
        RenderType glow = ClientVfx.spriteType("glow", false, true);
        VertexConsumer vc = bs.getBuffer(glow);
        if (t < IMPLODE + 4) {   // brillo y rayos del dragon que muere
            float grow = Mth.clamp(t / DRAGON, 0, 1), out = t > IMPLODE ? Mth.clamp(1 - (t - IMPLODE) / 4f, 0, 1) : 1;
            float pulse = 1 + 0.08f * Mth.sin(t * 0.9f);
            quad(vc, m, o, l, u, (4 + 70 * grow * grow) * pulse, 0xC070FF, 0.9f * out);
            quad(vc, m, o, l, u, (2 + 36 * grow * grow) * pulse, 0xFFFFFF, out);
            rays(vc, m, o, t, grow, out, 1);
        }
        if (t >= IMPLODE - 2 && t < NOVA) {   // nucleo: crece mientras traga todo y se encoge de golpe antes de estallar
            float k = Mth.clamp((t - IMPLODE) / (NOVA_IN - IMPLODE), 0, 1);
            float size = t < NOVA_IN ? 24 + 30 * k + 4 * Mth.sin(t * 1.3f) : Mth.lerp(sm((t - NOVA_IN) / 5f), 54, 2.5f);
            quad(vc, m, o, l, u, size * 2.2f, 0x7A1FD0, 0.7f);
            quad(vc, m, o, l, u, size, 0xD080FF, 0.9f);
            quad(vc, m, o, l, u, size * 0.45f, 0xFFFFFF, 1f);
            if (t < NOVA_IN) rays(vc, m, o, t, 0.6f + 0.4f * k, 0.8f, 0.8f + k);
        }
        if (t >= NOVA) {   // supernova
            float k = Mth.clamp((t - NOVA) / (LIFE - NOVA), 0, 1), rad = 1000 * (1 - (float) Math.pow(1 - k, 3));
            quad(vc, m, o, l, u, rad * 2.2f, 0x9B30FF, 0.75f);
            quad(vc, m, o, l, u, rad * 1.2f, 0xE6A8FF, 0.85f);
            quad(vc, m, o, l, u, rad * 0.5f + 6, 0xFFFFFF, 1f);
            rays(vc, m, o, t, 1, 1, 1 + rad / 30);
        }
        // aura morada de los trozos que vuelven
        if (t >= IMPLODE - 2) for (Frag f : FRAGS) {
            Vec3 fp = fragAt(f, t, pt).add(0.5, 0.5, 0.5).subtract(cp);
            quad(vc, m, fp, l, u, 4.5f, 0xB040FF, 0.7f);
            quad(vc, m, fp, l, u, 1.8f, 0xFFFFFF, 0.6f);
        }
        // esquirlas de alma: estela de luz que se estrecha y se apaga hacia la cola
        for (Shard sh : SHARDS) {
            float fa = Mth.clamp((sh.life - sh.age) / 10f, 0, 1);
            Vec3 prev = null;
            int i = 0, n = sh.tr.size();
            for (Vec3 tp : sh.tr) {
                Vec3 rel = tp.subtract(cp);
                if (prev != null) {
                    float k = 1 - i / (float) n;
                    Intro.ribbon(vc, m, prev, rel, 0.55f * k, 0xD9A0FF, 0.5f * k * fa);
                    Intro.ribbon(vc, m, prev, rel, 0.18f * k, 0xFFFFFF, 0.9f * k * fa);
                }
                prev = rel; i++;
            }
        }
        bs.endBatch(glow);
        RenderType ringT = ClientVfx.spriteType("ring", false, true);
        vc = bs.getBuffer(ringT);
        for (float[] w : WAVES) {
            float wt = w[0] + pt, r = wt * w[5] * 1.4f, a = Mth.clamp(1 - wt / 40f, 0, 1);
            ring(vc, m, o, new Vector3f(w[1], w[2], w[3]), r, (int) w[4], a);
        }
        for (float[] w : BIG) {   // ondas grandes: hacia fuera hasta el infinito o hacia dentro hasta el nucleo
            float wt = t - w[0], f = Mth.clamp(wt / w[4], 0, 1), r, a;
            Vec3 c;
            if (w[3] == 0) { r = wt * w[1] * (1 + wt / 60f); a = 0.85f * (1 - f); c = new Vec3(w[8], w[9], w[10]).subtract(cp); }
            else { r = 700 * (1 - (float) Math.pow(f, 1.8)); a = 0.25f + 0.65f * f; c = o; }
            if (r <= 0.5f) continue;
            ring(vc, m, c, new Vector3f(w[5], w[6], w[7]).normalize(), r, (int) w[2], a);
        }
        if (t >= NOVA) {   // disco de la supernova en el plano de la isla
            float k = Mth.clamp((t - NOVA) / (LIFE - NOVA), 0, 1), rad = 1300 * (1 - (float) Math.pow(1 - k, 2.5));
            ring(vc, m, o, new Vector3f(0, 1, 0), rad, 0xF0C0FF, 0.9f);
            ring(vc, m, o, new Vector3f(0.3f, 1, 0.2f).normalize(), rad * 0.8f, 0xA040FF, 0.8f);
        }
        bs.endBatch(ringT);
        RenderType st = ClientVfx.spriteType("spark4", false, false);
        vc = bs.getBuffer(st);
        for (double[] q : STARS) {
            float a = (float) Math.min(1, (q[7] - q[6]) / 8) * (0.8f + 0.2f * Mth.sin((float) (q[6] * 0.9 + q[8] * 40)));
            Vec3 so = new Vec3(q[0] + q[3] * pt, q[1] + q[4] * pt, q[2] + q[5] * pt).subtract(cp);
            quad(vc, m, so, l, u, (float) q[8] * 2, q[6] < 4 ? 0xFFFFFF : 0xE2A8FF, a);
        }
        bs.endBatch(st);
    }

    /** DPB mod 1.0.27: bloques de verdad de los trozos de isla (girando), en la fase de entidades. */
    private static void onBlocks(RenderLevelStageEvent e) {
        if (ent < 0 || FRAGS.isEmpty() || e.getStage() != RenderLevelStageEvent.Stage.AFTER_ENTITIES) return;
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) return;
        float pt = e.getPartialTick().getGameTimeDeltaPartialTick(false), t = age + pt;
        Vec3 cp = e.getCamera().getPosition();
        PoseStack ps = e.getPoseStack();
        var buf = mc.renderBuffers().bufferSource();
        BlockState stone = Blocks.END_STONE.defaultBlockState();
        for (Frag f : FRAGS) {
            Vec3 at = fragAt(f, t, pt);
            float s = t >= IMPLODE ? 1 - 0.7f * Mth.clamp((t - IMPLODE - f.delay) / (NOVA_IN - IMPLODE - f.delay), 0, 1) : 1;
            ps.pushPose();
            ps.translate(at.x - cp.x + 0.5, at.y - cp.y + 0.5, at.z - cp.z + 0.5);
            ps.mulPose(new Quaternionf().rotateAxis(t * f.spin * (t >= IMPLODE ? 3 : 1), f.axis));
            ps.scale(s, s, s);
            for (int i = 0; i < f.rel.length / 3; i++) {
                ps.pushPose();
                ps.translate(f.rel[i * 3] - 0.5, f.rel[i * 3 + 1] - 0.5, f.rel[i * 3 + 2] - 0.5);
                mc.getBlockRenderer().renderSingleBlock(i == 0 ? f.top : stone, ps, buf, 0xF000F0, OverlayTexture.NO_OVERLAY);
                ps.popPose();
            }
            ps.popPose();
        }
        buf.endBatch();
    }

    /** Cuadro de lado "s" centrado en o con ejes a y b. */
    private static void quad(VertexConsumer vc, Matrix4f m, Vec3 o, Vector3f a, Vector3f b, float s, int c, float alpha) {
        int al = (int) (Mth.clamp(alpha, 0, 1) * 255);
        if (al <= 0) return;
        float h = s * 0.5f;
        float[][] k = {{-1, -1, 0, 1}, {1, -1, 1, 1}, {1, 1, 1, 0}, {-1, 1, 0, 0}};
        for (float[] q : k)
            vc.addVertex(m, (float) o.x + (a.x * q[0] + b.x * q[1]) * h, (float) o.y + (a.y * q[0] + b.y * q[1]) * h, (float) o.z + (a.z * q[0] + b.z * q[1]) * h)
                    .setUv(q[2], q[3]).setColor((c >> 16) & 255, (c >> 8) & 255, c & 255, al).setLight(ClientVfx.FULL_LIGHT);
    }

    /**
     * 1.0.27: pantalla: un instante oscuro antes de la supernova, luego tinte morado (la camara queda dentro de la luz) y blanco
     * total al acabar; el blanco se queda FLASH_HOLD y se disuelve en FLASH_OUT con el jugador ya en el suelo.
     */
    private static void onGui(RenderGuiEvent.Post e) {
        if (ent < 0) return;
        float t = age + e.getPartialTick().getGameTimeDeltaPartialTick(false);
        var g = e.getGuiGraphics();
        if (t >= NOVA_IN && t < NOVA + 2) g.fill(0, 0, g.guiWidth(), g.guiHeight(), ((int) (150 * sm((t - NOVA_IN) / 4f)) << 24));
        if (t >= NOVA && t < LIFE) g.fill(0, 0, g.guiWidth(), g.guiHeight(), ((int) (140 * sm((t - NOVA) / 8f)) << 24) | 0xB050FF);
        float a = t < NOVA + 4 ? 0 : t < LIFE - 4 ? (float) Math.pow((t - NOVA - 4) / (LIFE - 8 - NOVA), 1.8)
                : t < LIFE + FLASH_HOLD ? 1 : (float) Math.pow(Math.max(0, 1 - (t - LIFE - FLASH_HOLD) / FLASH_OUT), 1.6);
        if (a <= 0) return;
        g.fill(0, 0, g.guiWidth(), g.guiHeight(), ((int) (Mth.clamp(a, 0, 1) * 255) << 24) | 0xFFF8FF);
    }
}
