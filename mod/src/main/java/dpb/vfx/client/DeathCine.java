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
import java.util.Random;

/**
 * DPB mod 1.0.2g: MUERTE CINEMATOGRAFICA del dragon, toda en el cliente.
 * DPB mod 1.0.29: rehecha (guion de 20 s, camara guionizada con Cinema.script):
 *  - 0-40 SIGUE AL DRAGON: la camara lo rodea de cerca mientras revienta por dentro.
 *  - 40-80 TORRES: 2 planos, cada uno a una torre que revienta (el servidor las rompe en el mismo orden y ticks:
 *    DeathBroadcast.TOWER_AT, Pillars.wreckPlan); las demas revientan en los planos siguientes.
 *  - 80-130 PLANO LEJANO acostado (roll) que se aleja despacio; ondas expansivas que llegan al borde de la isla.
 *  - 130-190 CENITAL: la isla vista desde arriba, la camara gira alrededor del dragon y baja hasta su altura.
 *  - 190-218 FRENADA: se aleja frenando; las ondas se paran y vuelven hacia dentro.
 *  - 218-356 AGUJERO NEGRO (7 s): el dragon se desploma en un agujero negro gigante que crece (horizonte, anillo de fotones,
 *    disco de acrecion morado, chorros de plasma, rayos cada vez mas seguidos, materia en espiral) con distorsion: Lens
 *    (postproceso propio) sin pack de shaders; con Iris, lente de geometria (anillo de Einstein) y el bloom del pack.
 *  - 356-400 EXPLOSION: el agujero se encoge y estalla; la camara se aleja a 1000 bloques mientras cientos de destellos,
 *    estelas a la velocidad de la luz y ondas consumen la isla; la luz alcanza la camara y todo queda blanco.
 *  - BLANCO: el servidor pone a cada jugador en el suelo mirando al cielo; suena Ascent y el blanco (con brillo en el mundo para
 *    el bloom de los shaders) se disuelve en 10 s mientras llueve la experiencia (DeathBroadcast).
 * DPB mod 1.0.30: tomas de torres cercanas e inclinadas (y ya no se pierden si el cliente empieza antes del paquete), agujero
 * negro casi entero en 1,3 s con el sonido del usuario (tono y volumen suben), sonidos propios (gen_sfx.sh), las ondas vuelven a salir
 * al estallar, destello blanco del golpe final y blanco final uniforme (cubo, sin disco redondo) que se va a la vez que la pantalla.
 * Ejecutor: cliente (paquete DEATHCINE) / forzar: matar al dragon (/dpb skip roar y golpearlo)
 */
public final class DeathCine {
    private static final int TOW = 40, WIDE = 80, TOP = 130, SLOW = 190, COLL = DeathBroadcast.COLLAPSE, NOVA_IN = 356, NOVA = 361;
    private static final int LIFE = DeathBroadcast.END, FLASH_HOLD = 30, FLASH_OUT = 200;
    private static final double GROUND = 63, FAR = 1000;
    /** eje del disco de acrecion y de los chorros (algo inclinado) */
    private static final Vector3f DN = new Vector3f(0.22f, 1f, 0.1f).normalize();
    private static final Vector3f E1 = new Vector3f(DN).cross(1, 0, 0).normalize(), E2 = new Vector3f(DN).cross(E1).normalize();
    /** estrellas: x, y, z, vx, vy, vz, edad, vida, tamano */
    private static final List<double[]> STARS = new ArrayList<>();
    /** esquirlas de alma: posicion, velocidad y estela (puntos, el primero el mas nuevo) */
    private static final class Shard { Vec3 p, v; int age, life; final java.util.ArrayDeque<Vec3> tr = new java.util.ArrayDeque<>(); }
    private static final List<Shard> SHARDS = new ArrayList<>();
    /** ondas en planos al azar alrededor del dragon: {edad, nx, ny, nz, color, velocidad} */
    private static final List<float[]> WAVES = new ArrayList<>();
    /** ondas grandes hacia fuera (en tiempo de ondas, que se frena y va hacia atras): {nace, radio max, color, duracion, nx, ny, nz, cx, cy, cz} */
    private static final List<float[]> BIG = new ArrayList<>();
    /** ondas hacia dentro del agujero negro: {nace, color, duracion, nx, ny, nz} */
    private static final List<float[]> IN = new ArrayList<>();
    /** rayos del agujero negro: {nace, vida, dx, dy, dz, largo, semilla} */
    private static final List<float[]> RAYS = new ArrayList<>();
    /** trozos de la isla que se desprenden y luego se los traga el agujero */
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
    private static float a0, wa0, wclk, ws = 1;
    /** DPB mod 1.0.30: destello blanco del golpe final (todos lo ven; se va en 10 ticks) */
    private static float flash;
    private static BhSound bhSound;

    private DeathCine() {}

    /** DPB mod 1.0.30: true mientras dura la muerte (RoarFx quita su blanco) / ejecutor: cliente */
    static boolean running() { return ent >= 0; }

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
    // DPB mod 1.0.30: si el cliente ya la habia empezado al ver morir al dragon (antes de llegar el paquete) se quedaba sin torres y
    // sin sus 2 tomas: ahora el paquete le pone las torres / ejecutor: cliente (paquete DEATHCINE) / forzar: matar al dragon
    static void start(int id, Vec3 at, int key, int seed) {
        if (ent == id) { if (towers == null && key >= 0 && age < TOW) towers = towerOrder(key, seed); return; }
        DONE.add(id);
        begin(id, at, key, seed);
    }

    private static List<EndSpike> towerOrder(int key, int seed) {
        List<EndSpike> l = new ArrayList<>(dpb.island.Pillars.spikesFor(key));
        java.util.Collections.shuffle(l, new Random(seed));
        return l;
    }

    private static void begin(int id, Vec3 at, int key, int seed) {
        Minecraft mc = Minecraft.getInstance();
        ent = id; age = 0; pos = at; core = at; wclk = 0; ws = 1;
        clearFx();
        towers = key >= 0 ? towerOrder(key, seed) : null;
        flash = 1;
        Vec3 me = mc.player != null ? mc.player.position() : at.add(1, 0, 0);
        a0 = (float) Math.atan2(me.z - at.z, me.x - at.x);
        wa0 = a0 + 2.4f;
        Cinema.script(LIFE, DeathCine::shot);
    }

    private static void clearFx() { WAVES.clear(); STARS.clear(); SHARDS.clear(); BIG.clear(); IN.clear(); RAYS.clear(); FRAGS.clear(); }

    // ------------------------------------------------------------------------------------------------ guion de la camara

    private static float sm(float x) { x = Mth.clamp(x, 0f, 1f); return x * x * (3 - 2 * x); }

    private static double ta0() { return wa0 + 0.6; }
    /** velocidad de giro del plano cenital (rad/tick), con la que empieza la frenada */
    private static final double TOP_W = 1.6 / (SLOW - TOP);
    private static double bhA0() { return ta0() + 1.6 + TOP_W * (COLL - SLOW) * 0.5; }

    /** DPB mod 1.0.29: plano de la camara en el tiempo t (ver cabecera) / ejecutor: Cinema.script / forzar: matar al dragon */
    private static Cinema.Shot shot(float t) {
        Vec3 d = core;
        int near = towers == null ? WIDE : TOW;
        if (t < near) {   // de cerca alrededor del dragon
            float u = t / near;
            double a = a0 + 1.4 * u, r = 30 - 6 * u, h = 1 + 5 * u;
            return new Cinema.Shot(d.add(Math.cos(a) * r, h, Math.sin(a) * r), d, 4 * Mth.sin(t * 0.05f));
        }
        if (t < WIDE) {   // 2 cortes a 2 torres
            int i = Mth.clamp((int) ((t - TOW) / 20), 0, 1);
            float u = (t - TOW - 20 * i) / 20f;
            EndSpike s = towers.get(Math.min(i, towers.size() - 1));
            Vec3 base = new Vec3(s.getCenterX() + 0.5, dpb.island.Pillars.TOP_Y, s.getCenterZ() + 0.5);
            double out = Math.atan2(s.getCenterZ(), s.getCenterX()), side = (i == 0 ? 1 : -1) * 1.2;
            // DPB mod 1.0.30: plano cercano e inclinado (antes a 36 bloques y 7-13 grados)
            double ca = out + side + 0.22 * u * (i == 0 ? 1 : -1), dist = 19 - 4 * u;
            Vec3 cam = base.add(Math.cos(ca) * dist, (i == 0 ? 4 : 14) + 3 * u, Math.sin(ca) * dist);
            Vec3 look = base.add(Math.cos(out) * 3, 12 + 6 * u, Math.sin(out) * 3);
            return new Cinema.Shot(cam, look, (i == 0 ? -1 : 1) * (18 + 9 * u));
        }
        Vec3 mid = new Vec3(0.5, GROUND, 0.5);
        if (t < TOP) {   // plano lejano acostado que se aleja despacio
            float u = (t - WIDE) / (TOP - WIDE);
            double a = wa0 + 0.2 * u, r = 100 + 50 * sm(u);
            return new Cinema.Shot(new Vec3(Math.cos(a) * r, GROUND + 62 + 18 * u, Math.sin(a) * r), mid.add(0, 4, 0), -20 - 6 * u);
        }
        if (t < SLOW) {   // cenital: desde arriba, girando alrededor del dragon y bajando hasta su altura
            float u = (t - TOP) / (SLOW - TOP), k = sm(u);
            double a = ta0() + 1.6 * u, r = Mth.lerp(k, 8, 70), h = Mth.lerp(k, 190, 3);
            return new Cinema.Shot(d.add(Math.cos(a) * r, h, Math.sin(a) * r), d, 0);
        }
        if (t < COLL) {   // se aleja frenando
            float u = (t - SLOW) / (COLL - SLOW);
            double a = ta0() + 1.6 + TOP_W * (COLL - SLOW) * (u - u * u / 2), r = 70 + 50 * (1 - (1 - u) * (1 - u)), h = 3 + 11 * u;
            return new Cinema.Shot(d.add(Math.cos(a) * r, h, Math.sin(a) * r), d, 0);
        }
        if (t < NOVA_IN) return bhShot(t);
        // explosion: se aleja hasta 1000 bloques y va subiendo para ver la isla entera
        Vec3 p0 = bhShot(NOVA_IN).pos(), dir0 = p0.subtract(d).normalize();
        float u = Mth.clamp((t - NOVA_IN) / (LIFE - NOVA_IN), 0, 1);
        Vec3 dir = dir0.add(0, 0.5 * sm(u), 0).normalize();
        float kick = t > NOVA ? 3 * Mth.sin(t * 2.3f) * (1 - u) : 0;
        return new Cinema.Shot(d.add(dir.scale(blastDist(t))), d, kick);
    }

    /** Agujero negro: casi a ras de suelo, mirandolo desde abajo, acercandose un poco y apartandose al final. */
    private static Cinema.Shot bhShot(float t) {
        Vec3 d = core;
        float u = Mth.clamp((t - COLL) / (NOVA_IN - COLL), 0, 1);
        double a = bhA0() + 0.35 * u, r = 120 - 32 * sm(u * 1.4f) + 30 * sm((u - 0.82f) / 0.18f);
        double x = d.x + Math.cos(a) * r, z = d.z + Math.sin(a) * r;
        double y = Mth.lerp(sm(u * 1.6f), d.y + 14, GROUND + 3);
        Minecraft mc = Minecraft.getInstance();
        if (mc.level != null) y = Math.max(y, mc.level.getHeight(Heightmap.Types.MOTION_BLOCKING_NO_LEAVES, Mth.floor(x), Mth.floor(z)) + 2.2);
        return new Cinema.Shot(new Vec3(x, y, z), d, 2 * Mth.sin(t * 0.07f));
    }

    /** Distancia de la camara al nucleo durante la explosion (rapido al principio, frenando hasta FAR). */
    private static double blastDist(float t) {
        double d0 = bhShot(NOVA_IN).pos().distanceTo(core);
        if (t < NOVA) return d0 + 4 * sm((t - NOVA_IN) / 5f);
        double k = Mth.clamp((t - NOVA) / (LIFE - NOVA), 0, 1);
        return d0 + 4 + (FAR - d0 - 4) * (1 - (1 - k) * (1 - k));
    }

    /** Radio de la luz de la explosion: alcanza a la camara justo antes de acabar. */
    private static float novaR(float t) {
        float k = Mth.clamp((t - NOVA) / (LIFE - NOVA), 0, 1);
        return 8 + 1060 * (float) Math.pow(k, 1.15);
    }

    /** Radio del horizonte: crece desde el colapso, se encoge antes de estallar. */
    private static float bhR(float t) {
        if (t < COLL || t >= NOVA) return 0;
        if (t < NOVA_IN) return 2 + 17 * sm((t - COLL) / 26f) + 3 * bhK(t);   // DPB mod 1.0.30: casi entero en 1,3 s (antes 7 s)
        return Mth.lerp(sm((t - NOVA_IN) / 5f), 22, 0.4f);
    }

    private static float bhK(float t) { return Mth.clamp((t - COLL) / (NOVA_IN - COLL), 0, 1); }

    /** Blanco de la pantalla (0..1): la luz alcanza la camara, se queda y se disuelve en FLASH_OUT. */
    private static float white(float t) {
        if (t < NOVA) return 0;
        if (t < LIFE) {
            float near = (float) (novaR(t) / Math.max(1, blastDist(t)));
            return Math.max(sm((near - 0.7f) / 0.3f), sm((t - LIFE + 6) / 6f));
        }
        if (t < LIFE + FLASH_HOLD) return 1;
        return (float) Math.pow(Math.max(0, 1 - (t - LIFE - FLASH_HOLD) / FLASH_OUT), 1.6);
    }

    // ------------------------------------------------------------------------------------------------ tiempo

    /** DPB mod 1.0.28: salta al final del guion de muerte: queda el blanco que se disuelve con el jugador ya en el suelo /
     *  ejecutor: cliente (CineSkip) / forzar: saltar la cinematica de muerte */
    static void skip() {
        if (ent >= 0 && age < LIFE) {
            age = LIFE; clearFx(); GardenMusic.once();
            if (bhSound != null) { Minecraft.getInstance().getSoundManager().stop(bhSound); bhSound = null; }
        }
    }

    private static void reset() {
        ent = -1; clearFx(); towers = null;
        if (bhSound != null) { Minecraft.getInstance().getSoundManager().stop(bhSound); bhSound = null; }
    }

    /** DPB mod 1.0.30: sonido propio dke:&lt;id&gt; (sounds.json) / ejecutor: cliente */
    private static SoundEvent sfx(String id) { return SoundEvent.createVariableRangeEvent(net.minecraft.resources.ResourceLocation.fromNamespaceAndPath("dke", id)); }

    /**
     * DPB mod 1.0.30: sonido del agujero negro (el del usuario, dke:death.blackhole) pegado al oido: el tono acelera y el volumen sube
     * a medida que se acerca la explosion / ejecutor: cliente (colapso) / forzar: matar al dragon
     */
    private static final class BhSound extends net.minecraft.client.resources.sounds.AbstractTickableSoundInstance {
        BhSound() {
            super(sfx("death.blackhole"), SoundSource.HOSTILE, net.minecraft.client.resources.sounds.SoundInstance.createUnseededRandom());
            relative = true; attenuation = Attenuation.NONE; x = 0; y = 0; z = 0; volume = 0.6f; pitch = 0.8f;
        }

        @Override
        public void tick() {
            if (ent < 0 || age >= NOVA) { stop(); return; }
            float u = bhK(age);
            pitch = 0.8f + 1.1f * u * u;
            volume = 0.6f + 0.4f * u;
        }
    }

    private static void snd(Minecraft mc, Vec3 at, SoundEvent s, float vol, float pitch) {
        mc.level.playLocalSound(at.x, at.y, at.z, s, SoundSource.HOSTILE, vol, pitch, false);
    }

    /**
     * DPB mod 1.0.29: busca un dragon moribundo nuevo (si no llego el paquete) y avanza el guion: efectos y sonidos de cada parte /
     * ejecutor: cliente / forzar: matar al dragon
     */
    private static void onTick(ClientTickEvent.Post e) {
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) { reset(); DONE.clear(); return; }
        if (ent < 0 && (mc.level.getGameTime() & 3) == 0) {
            for (Entity en : mc.level.entitiesForRendering()) {
                if (en instanceof EnderDragon d && d.dragonDeathTime > 0 && d.dragonDeathTime < 40 && !CpDeath.active(d) && DONE.add(d.getId())) {   // DPB mod 1.0.44: no con la muerte de Chaos Prison
                    begin(d.getId(), d.position().add(0, 2.5, 0), -1, 0);
                    break;
                }
            }
        }
        if (ent < 0) return;
        Entity d = mc.level.getEntity(ent);
        if (d != null && age < COLL) { pos = d.position().add(0, 2.5, 0); core = pos; }
        age++;
        var r = mc.level.random;
        Vec3 ear = mc.gameRenderer.getMainCamera().getPosition();
        // tiempo de las ondas: normal, se frena en la frenada y luego va hacia atras (vuelven hacia dentro)
        ws = age < SLOW ? 1 : age < SLOW + 12 ? 1 - (age - SLOW) / 12f : age < NOVA ? -1.6f * sm((age - SLOW - 12) / 10f) : 1;   // 1.0.30: al estallar vuelven a salir
        wclk += ws;
        if (age < COLL) dragonFx(mc);
        // torres: destello, onda y explosion en el momento en que revientan (el servidor rompe los bloques)
        if (towers != null) for (int i = 0; i < Math.min(towers.size(), DeathBroadcast.TOWER_AT.length); i++) {
            if (age != DeathBroadcast.TOWER_AT[i]) continue;
            EndSpike s = towers.get(i);
            Vec3 b = new Vec3(s.getCenterX() + 0.5, dpb.island.Pillars.TOP_Y + 18, s.getCenterZ() + 0.5);
            ClientVfx.add(4, b.x, b.y, b.z, 0xD060FF, 30f, 12);
            ClientVfx.add(4, b.x, b.y, b.z, 0xFFFFFF, 14f, 8);
            for (int k = 0; k < 3; k++) ExplosiveCompat.boom(b.x + r.nextGaussian() * 3, b.y + r.nextGaussian() * 6, b.z + r.nextGaussian() * 3, 5f);
            BIG.add(new float[]{wclk, 45, 0xE08CFF, 24, 0, 1, 0, (float) b.x, (float) (dpb.island.Pillars.TOP_Y + 1), (float) b.z});
            snd(mc, ear, sfx("death.tower"), i < 2 ? 1f : 0.6f, 0.9f + r.nextFloat() * 0.2f);   // 1.0.30
            ClientVfx.shake(i < 2 ? 0.9f : 0.5f, 14);
        }
        // plano lejano y cenital: ondas que llegan al borde de la isla y trozos que se desprenden
        if (age >= WIDE && age < SLOW) {
            if ((age - WIDE) % 6 == 0) {
                int c = r.nextInt(3) == 0 ? 0xFFFFFF : r.nextBoolean() ? 0xB050FF : 0xFF7AE8;
                BIG.add(new float[]{wclk, 150 + r.nextFloat() * 25, c, 46, 0, 1, 0, (float) core.x, (float) GROUND + 1.5f, (float) core.z});
                if ((age - WIDE) % 12 == 0)
                    BIG.add(new float[]{wclk, 120 + r.nextFloat() * 30, c, 40, (float) (r.nextGaussian() * 0.15), 1, (float) (r.nextGaussian() * 0.15),
                            (float) core.x, (float) core.y, (float) core.z});
                snd(mc, ear, SoundEvents.GENERIC_EXPLODE.value(), 0.8f, 0.4f + r.nextFloat() * 0.15f);
            }
            if (age == WIDE) { snd(mc, ear, SoundEvents.WARDEN_SONIC_BOOM, 1.5f, 0.5f); ClientVfx.shake(0.6f, 30); }
            for (int k = 0; k < 2; k++) frag(mc);
        }
        if (age == 1) snd(mc, ear, sfx("death.rumble"), 1f, 1f);   // DPB mod 1.0.30: sonidos propios (gen_sfx.sh)
        if (age == SLOW + 10) { snd(mc, ear, SoundEvents.BEACON_DEACTIVATE, 2f, 0.4f); snd(mc, ear, sfx("death.waves_back"), 1f, 1f); }
        if (age == SLOW + 14) snd(mc, ear, SoundEvents.WARDEN_SONIC_CHARGE, 2f, 0.5f);
        // colapso: el dragon cae en su propio agujero negro
        if (age == COLL) {
            ClientVfx.add(4, core.x, core.y, core.z, 0xFFFFFF, 50f, 10);
            for (Frag f : FRAGS) f.p0 = f.p;
            snd(mc, ear, sfx("death.collapse"), 1f, 1f);
            snd(mc, ear, SoundEvents.BEACON_ACTIVATE, 2f, 0.5f);
            snd(mc, ear, SoundEvents.GENERIC_EXPLODE.value(), 3f, 0.3f);
            ClientVfx.shake(1.2f, 20);
            if (bhSound != null) mc.getSoundManager().stop(bhSound);
            bhSound = new BhSound();   // DPB mod 1.0.30: sonido del agujero negro: tono y volumen suben hasta la explosion
            mc.getSoundManager().play(bhSound);
        }
        if (age > COLL && age < NOVA_IN) {
            float u = bhK(age);
            // ondas hacia dentro, cada vez mas seguidas
            int every = Math.max(3, (int) (10 - 7 * u));
            if ((age - COLL) % every == 0) {
                boolean disk = r.nextInt(3) > 0;
                IN.add(new float[]{age, r.nextBoolean() ? 0xC060FF : 0xFFFFFF, Math.max(14, 34 - 18 * u),
                        disk ? DN.x : (float) r.nextGaussian() * 0.4f, disk ? DN.y : 1, disk ? DN.z : (float) r.nextGaussian() * 0.4f});
            }
            // rayos: cada vez mas
            int n = (int) (u * 3 + r.nextFloat() * (0.4f + u));
            for (int k = 0; k < n && RAYS.size() < 60; k++) {
                Vector3f dv = new Vector3f((float) r.nextGaussian(), (float) r.nextGaussian(), (float) r.nextGaussian()).normalize();
                RAYS.add(new float[]{age, 5 + r.nextInt(5), dv.x, dv.y, dv.z, 40 + r.nextFloat() * (80 + 300 * u), r.nextInt(100000)});
            }
            if (n > 0 && r.nextInt(3) == 0) snd(mc, ear, SoundEvents.LIGHTNING_BOLT_IMPACT, 0.6f + u, 0.5f + r.nextFloat() * 0.4f);
            if ((age - COLL) % 20 == 0) snd(mc, ear, SoundEvents.WARDEN_HEARTBEAT, 2f + 2 * u, 0.5f + 0.4f * u);
            if ((age - COLL) % 5 == 0) ClientVfx.shake(0.12f + 0.45f * u, 7);
        }
        if (age == NOVA_IN - 26) snd(mc, ear, sfx("death.nova_charge"), 1f, 0.8f);
        if (age == NOVA_IN) { snd(mc, ear, SoundEvents.BEACON_DEACTIVATE, 3f, 0.5f); snd(mc, ear, sfx("death.nova_charge"), 1f, 1.3f); }
        if (age == NOVA) {
            // DPB mod 1.0.30: explosion larga (11 s, dke:death.nova) + las ondas que se habia tragado salen otra vez, gigantes
            if (bhSound != null) { mc.getSoundManager().stop(bhSound); bhSound = null; }
            snd(mc, ear, sfx("death.nova"), 1f, 1f);
            snd(mc, ear, SoundEvents.GENERIC_EXPLODE.value(), 4f, 0.35f);
            snd(mc, ear, SoundEvents.WARDEN_SONIC_BOOM, 3f, 0.4f);
            snd(mc, ear, SoundEvents.END_PORTAL_SPAWN, 3f, 0.5f);
            ClientVfx.shake(1.8f, 40);
            for (int k = 0; k < 7; k++) {
                int c = k % 3 == 0 ? 0xFFFFFF : k % 3 == 1 ? 0xFF8CF0 : 0xB050FF;
                boolean flat = k < 3;
                BIG.add(new float[]{wclk - k * 3, 500 + k * 90, c, 34 + k * 4, flat ? 0 : (float) r.nextGaussian() * 0.5f, 1, flat ? 0 : (float) r.nextGaussian() * 0.5f,
                        (float) core.x, flat ? (float) GROUND + 1.5f : (float) core.y, (float) core.z});
            }
        }
        if (age > NOVA && age < LIFE && (age - NOVA) % 9 == 0)
            BIG.add(new float[]{wclk, 700, r.nextBoolean() ? 0xFFFFFF : 0xD070FF, 40, 0, 1, 0, (float) core.x, (float) GROUND + 1.5f, (float) core.z});
        if (age == LIFE) GardenMusic.once();   // Ascent en el blanco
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
        BIG.removeIf(w -> wclk - w[0] > w[3] || (ws < 0 && wclk - w[0] <= 0));
        IN.removeIf(w -> age - w[0] > w[2]);
        RAYS.removeIf(w -> age - w[0] > w[1]);
        if (age < COLL) { float sp = Math.max(0, ws); for (Frag f : FRAGS) { f.p = f.p.add(f.v.scale(sp)); f.v = f.v.scale(0.985).add(0, -0.01 * sp, 0); } }
        else FRAGS.removeIf(f -> f.gone);
        if (age >= LIFE + FLASH_HOLD + FLASH_OUT) reset();
    }

    /** 1.0.2g: lo de siempre mientras el dragon sigue ahi: ondas, chispas, explosiones moradas y esquirlas de alma. */
    private static void dragonFx(Minecraft mc) {
        var r = mc.level.random;
        int every = Math.max(6, 22 - age / 12);
        if (age < COLL - 10 && age % every == 0) {
            float nx = r.nextFloat() * 2 - 1, ny = r.nextFloat() * 2 - 1, nz = r.nextFloat() * 2 - 1;
            if (r.nextInt(3) == 0) { nx = 0; ny = 1; nz = 0; }
            float l = Mth.sqrt(nx * nx + ny * ny + nz * nz) + 1e-4f;
            int c = r.nextInt(3) == 0 ? 0xFFFFFF : r.nextBoolean() ? 0xC060FF : 0xFF7AE8;
            WAVES.add(new float[]{0, nx / l, ny / l, nz / l, c, 1.6f + r.nextFloat() * 1.4f + age / 80f});
            if (age < WIDE) snd(mc, pos, SoundEvents.GENERIC_EXPLODE.value(), 1.2f + age / 120f, 0.6f + r.nextFloat() * 0.3f);
            ExplosiveCompat.boom(pos.x, pos.y, pos.z, 3f + age / 40f);
            if (age < WIDE && age % (every * 3) == 0) ClientVfx.shake(0.4f + age / 300f, 12);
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
        if (FRAGS.size() >= 140) return;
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
        f.delay = r.nextFloat() * 60;
        FRAGS.add(f);
    }

    /** DPB mod 1.0.29: posicion de un trozo: desde el colapso cae al agujero negro acelerando y en espiral / ejecutor: cliente / forzar: matar al dragon */
    private static Vec3 fragAt(Frag f, float t, float pt) {
        if (t < COLL || f.p0 == null) return f.p.add(f.v.scale(pt * Math.max(0, ws)));
        float span = NOVA_IN - 10 - COLL - f.delay, u = Mth.clamp((t - COLL - f.delay) / span, 0, 1);
        float k = (float) Math.pow(u, 2.4);
        Vec3 rel = f.p0.subtract(core);
        double sw = 4 * k, cs = Math.cos(sw), sn = Math.sin(sw);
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

    /** Brillo aditivo; con un pack de shaders, translucido (el aditivo se ve mal con Iris) y el pack le pone su bloom. */
    private static RenderType addType(String tex) { return ClientVfx.spriteType(tex, ClientVfx.shaderPack(), true); }

    /** Rayos de luz que salen del centro: cada vez mas y mas largos, giran despacio, blancos en el centro y morados en la punta. */
    private static void rays(VertexConsumer vc, Matrix4f m, Vec3 o, float t, float grow, float out, float scale) {
        int n = (int) (8 + 52 * grow);
        Random r = new Random(432L);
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

    /**
     * DPB mod 1.0.29: todo lo de la muerte en el mundo (dragon, ondas, agujero negro, explosion, brillo del blanco); a mas de ~450
     * bloques se dibuja encogido hacia la camara (se ve igual y no lo recorta el plano lejano) / ejecutor: cliente / forzar: matar al dragon
     */
    private static void onRender(RenderLevelStageEvent e) {
        if (ent < 0 || e.getStage() != RenderLevelStageEvent.Stage.AFTER_PARTICLES || pos == null) return;
        Minecraft mc = Minecraft.getInstance();
        float pt = e.getPartialTick().getGameTimeDeltaPartialTick(false), t = age + pt;
        Vec3 cp = e.getCamera().getPosition(), o = core.subtract(cp);
        double dist = o.length(), lim = Math.max(60, Math.min(450, mc.gameRenderer.getDepthFar() * 0.6));
        float sc = dist > lim ? (float) (lim / dist) : 1;
        Matrix4f m0 = e.getPoseStack().last().pose(), m = sc < 1 ? new Matrix4f(m0).scale(sc) : m0;
        MultiBufferSource.BufferSource bs = VfxBuffers.get();
        Vector3f l = e.getCamera().getLeftVector(), u = e.getCamera().getUpVector();
        float wh = white(t);
        if (t < LIFE) {
            if (t >= NOVA && dist > 170) island(bs, m, cp, (float) dist, wh);
            RenderType glow = addType("glow");
            VertexConsumer vc = bs.getBuffer(glow);
            if (t < COLL + 12) {   // brillo y rayos del dragon que muere; en el colapso se encoge de golpe
                float grow = Mth.clamp(t / COLL, 0, 1), out = t > COLL ? 1 - sm((t - COLL) / 12f) : 1;
                float pulse = 1 + 0.08f * Mth.sin(t * 0.9f);
                quad(vc, m, o, l, u, (4 + 70 * grow * grow) * pulse * out, 0xC070FF, 0.9f);
                quad(vc, m, o, l, u, (2 + 36 * grow * grow) * pulse * out, 0xFFFFFF, 1f);
                rays(vc, m, o, t, grow, out, out);
                if (t >= COLL) quad(vc, m, o, l, u, 90 * (1 - sm((t - COLL) / 6f)), 0xFFFFFF, 1f);
            }
            for (Frag f : FRAGS) if (t >= COLL) {   // aura morada de los trozos que caen al agujero
                Vec3 fp = fragAt(f, t, pt).add(0.5, 0.5, 0.5).subtract(cp);
                quad(vc, m, fp, l, u, 4.5f, 0xB040FF, 0.7f);
                quad(vc, m, fp, l, u, 1.8f, 0xFFFFFF, 0.6f);
            }
            for (Shard sh : SHARDS) {   // esquirlas de alma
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
            if (t >= NOVA_IN && t < NOVA + 3) {   // fogonazo antes de estallar
                float s = sm((t - NOVA_IN) / (NOVA - NOVA_IN));
                quad(vc, m, o, l, u, 6 + 60 * s, 0xFFFFFF, 1f);
                quad(vc, m, o, l, u, 20 + 140 * s, 0xE0A0FF, 0.7f);
            }
            bs.endBatch(glow);
            waves(bs, m, cp, o, t, pt);
            if (t >= COLL && t < NOVA) blackHole(bs, m, cp, o, l, u, t);
            if (t >= NOVA) nova(bs, m, cp, o, l, u, t);
            RenderType st = ClientVfx.spriteType("spark4", false, false);
            VertexConsumer sv = bs.getBuffer(st);
            for (double[] q : STARS) {
                float a = (float) Math.min(1, (q[7] - q[6]) / 8) * (0.8f + 0.2f * Mth.sin((float) (q[6] * 0.9 + q[8] * 40)));
                Vec3 so = new Vec3(q[0] + q[3] * pt, q[1] + q[4] * pt, q[2] + q[5] * pt).subtract(cp);
                quad(sv, m, so, l, u, (float) q[8] * 2, q[6] < 4 ? 0xFFFFFF : 0xE2A8FF, a);
            }
            bs.endBatch(st);
        }
        lens(t);
        if (wh > 0.001f) bloom(bs, m0, e, t, wh);
    }

    /** DPB mod 1.0.29: distorsion de pantalla del agujero negro y de la onda de la explosion (Lens; sin pack de shaders) / ejecutor: cliente / forzar: matar al dragon */
    private static void lens(float t) {
        if (t >= COLL && t < NOVA) {
            float s = sm((t - COLL) / 12f) * (t < NOVA_IN ? 1 : 1 - sm((t - NOVA_IN) / 5f));
            Lens.set(core, bhR(t), s, 1.4f, 0, 0);
        } else if (t >= NOVA && t < LIFE) {
            float k = Mth.clamp((t - NOVA) / (LIFE - NOVA), 0, 1);
            Lens.set(core, 0.01f, 0, 0, novaR(t), 0.9f * (1 - k));
        }
    }

    /** Silueta de la isla vista de lejos (los chunks de verdad dejan de verse a mas distancia que la de renderizado). */
    private static void island(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, float dist, float wh) {
        float a = sm((dist - 170) / 120f) * (1 - wh);
        if (a <= 0.01f) return;
        RenderType t = ClientVfx.spriteType("bh_disc", true, true);
        VertexConsumer vc = bs.getBuffer(t);
        Vec3 c = new Vec3(0.5, GROUND - 1, 0.5).subtract(cp);
        Vector3f x = new Vector3f(1, 0, 0), z = new Vector3f(0, 0, 1);
        quad(vc, m, c, x, z, 260, 0x3A3628, 0.9f * a);
        quad(vc, m, c.add(0, -3, 0), x, z, 200, 0x24201A, 0.9f * a);
        bs.endBatch(t);
    }

    /** Ondas: las del dragon, las grandes (hasta el borde de la isla; con el tiempo de ondas, que se frena y se invierte) y las que caen al agujero. */
    private static void waves(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, Vec3 o, float t, float pt) {
        RenderType ringT = addType("ring");
        VertexConsumer vc = bs.getBuffer(ringT);
        for (float[] w : WAVES) {
            float wt = w[0] + pt, r = wt * w[5] * 1.4f, a = Mth.clamp(1 - wt / 40f, 0, 1);
            ring(vc, m, o, new Vector3f(w[1], w[2], w[3]), r, (int) w[4], a);
        }
        float clk = wclk + ws * pt, R = bhR(t);
        for (float[] w : BIG) {
            float wt = clk - w[0], f = Mth.clamp(wt / w[3], 0, 1);
            float r = w[1] * (1 - (1 - f) * (1 - f)), a = 0.9f * (1 - f * f);
            if (r <= 0.5f) continue;
            ring(vc, m, new Vec3(w[7], w[8], w[9]).subtract(cp), new Vector3f(w[4], w[5], w[6]).normalize(), r, (int) w[2], a);
        }
        for (float[] w : IN) {
            float f = Mth.clamp((t - w[0]) / w[2], 0, 1), r = R * 1.3f + 190 * (1 - (float) Math.pow(f, 1.6));
            ring(vc, m, o, new Vector3f(w[3], w[4], w[5]).normalize(), r, (int) w[1], 0.2f + 0.6f * f);
        }
        bs.endBatch(ringT);
    }

    // ------------------------------------------------------------------------------------------------ agujero negro

    /**
     * DPB mod 1.0.29: agujero negro gigante en 3 pasadas: (1) halo, chorros de plasma, rayos y la mitad trasera del disco y de la
     * materia que cae; (2) horizonte negro; (3) mitad delantera, anillo de fotones y anillo de Einstein (la parte de atras del disco
     * que la gravedad dobla por encima y por debajo) / ejecutor: cliente / forzar: matar al dragon
     */
    private static void blackHole(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, Vec3 o, Vector3f l, Vector3f u, float t) {
        float R = bhR(t);
        if (R <= 0.05f) return;
        float kb = bhK(t), in = sm((t - COLL) / 8f);
        Vec3 toCam = cp.subtract(core).normalize();
        RenderType glow = addType("glow"), band = addType("band"), hole = ClientVfx.spriteType("bh_disc", true, true);
        // 1) detras
        VertexConsumer vc = bs.getBuffer(glow);
        quad(vc, m, o, l, u, R * 16, 0x3A1080, 0.35f * in);
        quad(vc, m, o, l, u, R * 8, 0xB040FF, 0.4f * in);
        jets(vc, m, o, t, R, kb, in);
        bolts(vc, m, o, t, R);
        spiral(vc, m, o, l, u, toCam, t, R, kb, false);
        bs.endBatch(glow);
        vc = bs.getBuffer(band);
        disk(vc, m, o, toCam, t, R, kb, false, in);
        bs.endBatch(band);
        // 2) horizonte
        vc = bs.getBuffer(hole);
        quad(vc, m, o, l, u, R * 2.15f, 0x000000, 1f);
        quad(vc, m, o, l, u, R * 2.6f, 0x05000A, 0.35f);
        bs.endBatch(hole);
        // 3) delante
        vc = bs.getBuffer(band);
        disk(vc, m, o, toCam, t, R, kb, true, in);
        einstein(vc, m, o, l, u, toCam, t, R, in);
        faceRing(vc, m, o, l, u, R * 1.07f, R * 0.18f, 72, 0xFFE6FF, 0.95f * in, null, 0);
        bs.endBatch(band);
        vc = bs.getBuffer(glow);
        spiral(vc, m, o, l, u, toCam, t, R, kb, true);
        bs.endBatch(glow);
    }

    private static Vec3 onDisk(Vec3 o, double a, double r) {
        double c = Math.cos(a), s = Math.sin(a);
        return o.add((E1.x * c + E2.x * s) * r, (E1.y * c + E2.y * s) * r, (E1.z * c + E2.z * s) * r);
    }

    /** Disco de acrecion: anillos que giran mas deprisa por dentro, blanco-rosa en el borde interior y morado oscuro fuera, con grumos. */
    private static void disk(VertexConsumer vc, Matrix4f m, Vec3 o, Vec3 toCam, float t, float R, float kb, boolean front, float in) {
        float rin = R * 1.6f, rout = R * (3.4f + 1.8f * kb) + 4;
        int rings = 10, seg = 72;
        int[] cols = {0xFFF0FF, 0xFFB8F4, 0xFF6EE0, 0xE04CF0, 0xB040FF, 0x8A30E8, 0x6A22C8, 0x5018A8, 0x3C1290, 0x2A0C70};
        for (int j = 0; j < rings; j++) {
            float f0 = j / (float) rings, f1 = (j + 1) / (float) rings;
            float r0 = Mth.lerp(f0 * f0, rin, rout), r1 = Mth.lerp(f1 * f1, rin, rout) + R * 0.15f, rm = (r0 + r1) / 2;
            double w = 0.09 * Math.pow(rin / rm, 1.5), rot = t * w + j * 1.7;
            float base = (0.95f - 0.6f * f0) * in;
            for (int i = 0; i < seg; i++) {
                double a = i * Math.PI * 2 / seg + rot, b = (i + 1) * Math.PI * 2 / seg + rot;
                Vec3 mid = onDisk(Vec3.ZERO, (a + b) / 2, rm);
                if ((mid.dot(toCam) > 0) != front) continue;
                int k = Math.floorMod((int) Math.floor(i + rot * seg / (Math.PI * 2) * 0.35), 997);
                float lump = 0.55f + 0.45f * ((Intro.hash(j * 31 + 7, k) & 255) / 255f);
                float al = base * lump;
                // lado que se acerca mas brillante (efecto Doppler)
                double side = onDisk(Vec3.ZERO, (a + b) / 2 + Math.PI / 2, 1).dot(toCam);
                al *= (float) (0.75 + 0.35 * side);
                seg4(vc, m, onDisk(o, a, r0), onDisk(o, b, r0), onDisk(o, b, r1), onDisk(o, a, r1), cols[j], al);
            }
        }
    }

    /** Anillo de Einstein: la parte trasera del disco vista por encima y por debajo del horizonte, doblada por la gravedad. */
    private static void einstein(VertexConsumer vc, Matrix4f m, Vec3 o, Vector3f l, Vector3f u, Vec3 toCam, float t, float R, float in) {
        Vec3 n = new Vec3(DN.x, DN.y, DN.z);
        Vec3 np = n.subtract(toCam.scale(n.dot(toCam)));
        if (np.lengthSqr() < 1e-4) np = new Vec3(u.x, u.y, u.z);
        np = np.normalize();
        faceRing(vc, m, o, l, u, R * 1.55f, R * 0.7f, 72, 0xFF9CF0, 0.75f * in, np, 1.6f);
        faceRing(vc, m, o, l, u, R * 1.3f, R * 0.25f, 72, 0xFFFFFF, 0.6f * in, np, 2.5f);
    }

    /**
     * Anillo de cara a la camara (textura band): radio r y ancho w; si dir no es null, brilla mas en esa direccion y en la contraria
     * (potencia pw).
     */
    private static void faceRing(VertexConsumer vc, Matrix4f m, Vec3 o, Vector3f l, Vector3f u, float r, float w, int seg, int c, float a, Vec3 dir, float pw) {
        for (int i = 0; i < seg; i++) {
            double a0 = i * Math.PI * 2 / seg, a1 = (i + 1) * Math.PI * 2 / seg;
            float al = a;
            if (dir != null) {
                double am = (a0 + a1) / 2;
                Vec3 d = new Vec3(l.x * Math.cos(am) + u.x * Math.sin(am), l.y * Math.cos(am) + u.y * Math.sin(am), l.z * Math.cos(am) + u.z * Math.sin(am));
                al *= (float) (0.15 + 0.85 * Math.pow(Math.abs(d.dot(dir)), pw));
            }
            seg4(vc, m, fr(o, l, u, a0, r - w / 2), fr(o, l, u, a1, r - w / 2), fr(o, l, u, a1, r + w / 2), fr(o, l, u, a0, r + w / 2), c, al);
        }
    }

    private static Vec3 fr(Vec3 o, Vector3f l, Vector3f u, double a, double r) {
        double c = Math.cos(a) * r, s = Math.sin(a) * r;
        return o.add(l.x * c + u.x * s, l.y * c + u.y * s, l.z * c + u.z * s);
    }

    /** Chorros de plasma por los dos polos: cada vez mas largos, con nudos que salen disparados y una funda morada. */
    private static void jets(VertexConsumer vc, Matrix4f m, Vec3 o, float t, float R, float kb, float in) {
        float len = 30 + 420 * (float) Math.pow(kb, 1.3), w = R * 0.55f;
        for (int sgn = -1; sgn <= 1; sgn += 2) {
            Vec3 ax = new Vec3(DN.x * sgn, DN.y * sgn, DN.z * sgn);
            int n = 12;
            for (int i = 0; i < n; i++) {
                float f0 = i / (float) n, f1 = (i + 1) / (float) n, taper = 1 - 0.6f * f0;
                double wob0 = Mth.sin(t * 0.4f + i * 0.9f) * w * 0.25, wob1 = Mth.sin(t * 0.4f + (i + 1) * 0.9f) * w * 0.25;
                Vec3 p0 = o.add(ax.scale(R * 0.8 + len * f0)).add(E1.x * wob0, E1.y * wob0, E1.z * wob0);
                Vec3 p1 = o.add(ax.scale(R * 0.8 + len * f1)).add(E1.x * wob1, E1.y * wob1, E1.z * wob1);
                float fade = (1 - f0) * in;
                Intro.ribbon(vc, m, p0, p1, w * 2.6f * taper, 0x7A22E0, 0.35f * fade);
                Intro.ribbon(vc, m, p0, p1, w * 1.2f * taper, 0xFF70E8, 0.6f * fade);
                Intro.ribbon(vc, m, p0, p1, w * 0.4f * taper, 0xFFFFFF, 0.9f * fade);
            }
            for (int i = 0; i < 10; i++) {   // nudos de plasma
                float s = (t * 0.035f + i * 0.1f) % 1f;
                Vec3 p = o.add(ax.scale(R + s * len));
                Intro.ribbon(vc, m, p, o.add(ax.scale(R + s * len + w * 3)), w * 3 * (1 - s * 0.5f), 0xFFD8FF, 0.8f * (1 - s) * in);
            }
        }
    }

    /** Rayos que salen del agujero: quebrados, nacen de golpe y se apagan en unos ticks. */
    private static void bolts(VertexConsumer vc, Matrix4f m, Vec3 o, float t, float R) {
        for (float[] b : RAYS) {
            float age = t - b[0], g = Mth.clamp(age / 2f, 0, 1), a = Mth.clamp(1 - age / b[1], 0, 1);
            if (a <= 0) continue;
            Vec3 d = new Vec3(b[2], b[3], b[4]);
            Vec3 ref = Math.abs(d.y) > 0.9 ? new Vec3(1, 0, 0) : new Vec3(0, 1, 0);
            Vec3 p1 = d.cross(ref).normalize(), p2 = d.cross(p1).normalize();
            Random r = new Random((long) b[6]);
            Vec3 prev = o.add(d.scale(R * 1.2));
            int n = 7;
            for (int i = 1; i <= n; i++) {
                float f = i / (float) n;
                if (f > g) break;
                double j = b[5] * 0.07 * (i < n ? 1 : 0);
                Vec3 p = o.add(d.scale(R * 1.2 + b[5] * f)).add(p1.scale(r.nextGaussian() * j)).add(p2.scale(r.nextGaussian() * j));
                float w = (0.8f + R * 0.06f) * (1 - f * 0.6f);
                Intro.ribbon(vc, m, prev, p, w * 4, 0xB050FF, 0.35f * a);
                Intro.ribbon(vc, m, prev, p, w, 0xFFFFFF, 0.95f * a);
                prev = p;
            }
        }
    }

    /** Materia que cae en espiral hacia el horizonte por el plano del disco (delante o detras segun la camara). */
    private static void spiral(VertexConsumer vc, Matrix4f m, Vec3 o, Vector3f l, Vector3f u, Vec3 toCam, float t, float R, float kb, boolean front) {
        Random r = new Random(77L);
        float reach = R * 8 + 70;
        for (int i = 0; i < 200; i++) {
            float ph = r.nextFloat(), spd = 0.004f + r.nextFloat() * 0.008f, a0 = r.nextFloat() * 6.283f, h = (r.nextFloat() - 0.5f) * 0.3f;
            float sz = 0.6f + r.nextFloat() * 1.4f;
            int c = r.nextInt(4) == 0 ? 0xFFFFFF : r.nextBoolean() ? 0xFF7AE8 : 0xB050FF;
            float s = (t * spd + ph) % 1f;
            double rr = R * 1.15 + reach * Math.pow(1 - s, 1.5), a = a0 + 9 * s * s + t * 0.02;
            Vec3 p = onDisk(Vec3.ZERO, a, rr).add(DN.x * h * rr * 0.3, DN.y * h * rr * 0.3, DN.z * h * rr * 0.3);
            if ((p.dot(toCam) > 0) != front) continue;
            quad(vc, m, o.add(p), l, u, sz * (0.6f + R * 0.05f) * (0.5f + s), s > 0.75f ? 0xFFFFFF : c, sm(s * 4) * 0.9f);
        }
    }

    // ------------------------------------------------------------------------------------------------ explosion

    /**
     * DPB mod 1.0.29: supernova del agujero negro: esfera de luz que llega hasta la camara, cientos de destellos, estelas a la
     * velocidad de la luz, ondas en muchos planos y el disco de acrecion que sale disparado / ejecutor: cliente / forzar: matar al dragon
     */
    private static void nova(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, Vec3 o, Vector3f l, Vector3f u, float t) {
        float k = Mth.clamp((t - NOVA) / (LIFE - NOVA), 0, 1), L = novaR(t), fade = 1 - 0.4f * k;
        RenderType glow = addType("glow");
        VertexConsumer vc = bs.getBuffer(glow);
        quad(vc, m, o, l, u, L * 2.4f, 0x7A22E0, 0.7f);
        quad(vc, m, o, l, u, L * 1.5f, 0xFF8CF0, 0.85f);
        quad(vc, m, o, l, u, L * 0.8f + 10, 0xFFFFFF, 1f);
        Random r = new Random(911L);
        Vec3 dn = new Vec3(DN.x, DN.y, DN.z);
        for (int i = 0; i < 420; i++) {   // destellos
            Vec3 d = new Vec3(r.nextGaussian(), r.nextGaussian(), r.nextGaussian()).normalize();
            if (i % 3 == 0) d = d.subtract(dn.scale(d.dot(dn) * 0.85)).normalize();
            float v = 0.55f + 0.5f * r.nextFloat(), sz = (0.03f + 0.07f * r.nextFloat()) * L + 4;
            int c = r.nextInt(3) == 0 ? 0xFFFFFF : r.nextBoolean() ? 0xFF7AE8 : 0xB050FF;
            quad(vc, m, o.add(d.scale(L * v)), l, u, sz, c, 0.85f * fade);
        }
        for (int i = 0; i < 300; i++) {   // estelas
            Vec3 d = new Vec3(r.nextGaussian(), r.nextGaussian(), r.nextGaussian()).normalize();
            if (i % 2 == 0) d = d.subtract(dn.scale(d.dot(dn) * 0.9)).normalize();
            float v = 0.6f + 0.5f * r.nextFloat();
            Vec3 a = o.add(d.scale(L * v * 0.45f)), b = o.add(d.scale(L * v * 1.1f));
            Intro.ribbon(vc, m, a, b, 0.009f * L + 2.4f, 0xC060FF, 0.3f * fade);
            Intro.ribbon(vc, m, a, b, 0.003f * L + 0.8f, 0xFFFFFF, 0.85f * fade);
        }
        bs.endBatch(glow);
        RenderType ringT = addType("ring");
        vc = bs.getBuffer(ringT);
        for (int i = 0; i < 9; i++) {
            Vector3f n = new Vector3f((float) r.nextGaussian(), (float) r.nextGaussian(), (float) r.nextGaussian()).normalize();
            int c = i % 3 == 0 ? 0xFFFFFF : i % 3 == 1 ? 0xFF8CF0 : 0xA040FF;
            ring(vc, m, o, n, L * (0.75f + 0.5f * r.nextFloat()), c, 0.9f * fade);
        }
        ring(vc, m, o, DN, L * 1.4f, 0xF0C0FF, 0.95f);
        ring(vc, m, o, DN, L * 1.1f, 0xFF6EE0, 0.8f);
        ring(vc, m, new Vec3(core.x, GROUND, core.z).subtract(cp), new Vector3f(0, 1, 0), L * 1.2f, 0xFFFFFF, 0.8f);
        bs.endBatch(ringT);
    }

    /**
     * DPB mod 1.0.29: brillo del blanco en el mundo (delante de la camara y un sol en el cielo, donde mira el jugador ya en el suelo):
     * con un pack de shaders le pone bloom; dura algo mas que el blanco de la pantalla / ejecutor: cliente / forzar: matar al dragon
     */
    // DPB mod 1.0.30: ahora es un cubo blanco uniforme alrededor de la camara (sin el disco redondo que se quedaba al desvanecerse) con
    // la misma curva que el blanco de la pantalla: todo se va a la vez; con shaders el pack le pone bloom al cielo / ejecutor: cliente
    private static void bloom(MultiBufferSource.BufferSource bs, Matrix4f m, RenderLevelStageEvent e, float t, float wh) {
        RenderType px = ClientVfx.spriteType("px", ClientVfx.shaderPack(), false);
        VertexConsumer vc = bs.getBuffer(px);
        float a = Mth.clamp(wh, 0, 1) * (ClientVfx.shaderPack() ? 1f : 0.85f);
        Vector3f X = new Vector3f(1, 0, 0), Y = new Vector3f(0, 1, 0), Z = new Vector3f(0, 0, 1);
        float d = 60;
        quad(vc, m, new Vec3(0, d, 0), X, Z, 2 * d, 0xFFFFFF, a);
        quad(vc, m, new Vec3(0, -d, 0), X, Z, 2 * d, 0xFFFFFF, a);
        quad(vc, m, new Vec3(d, 0, 0), Y, Z, 2 * d, 0xFFFFFF, a);
        quad(vc, m, new Vec3(-d, 0, 0), Y, Z, 2 * d, 0xFFFFFF, a);
        quad(vc, m, new Vec3(0, 0, d), X, Y, 2 * d, 0xFFFFFF, a);
        quad(vc, m, new Vec3(0, 0, -d), X, Y, 2 * d, 0xFFFFFF, a);
        bs.endBatch(px);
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
            float s = t >= COLL ? 1 - 0.7f * Mth.clamp((t - COLL - f.delay) / (NOVA_IN - COLL - f.delay), 0, 1) : 1;
            ps.pushPose();
            ps.translate(at.x - cp.x + 0.5, at.y - cp.y + 0.5, at.z - cp.z + 0.5);
            ps.mulPose(new Quaternionf().rotateAxis(t * f.spin * (t >= COLL ? 3 : 1), f.axis));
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
        if (al <= 0 || s <= 0) return;
        float h = s * 0.5f;
        float[][] k = {{-1, -1, 0, 1}, {1, -1, 1, 1}, {1, 1, 1, 0}, {-1, 1, 0, 0}};
        for (float[] q : k)
            vc.addVertex(m, (float) o.x + (a.x * q[0] + b.x * q[1]) * h, (float) o.y + (a.y * q[0] + b.y * q[1]) * h, (float) o.z + (a.z * q[0] + b.z * q[1]) * h)
                    .setUv(q[2], q[3]).setColor((c >> 16) & 255, (c >> 8) & 255, c & 255, al).setLight(ClientVfx.FULL_LIGHT);
    }

    /** Cuadrilatero p0-p1 (borde interior, v=0) y p2-p3 (exterior, v=1): con la textura band queda una banda suave. */
    private static void seg4(VertexConsumer vc, Matrix4f m, Vec3 p0, Vec3 p1, Vec3 p2, Vec3 p3, int c, float alpha) {
        int al = (int) (Mth.clamp(alpha, 0, 1) * 255);
        if (al <= 0) return;
        int rr = (c >> 16) & 255, gg = (c >> 8) & 255, bb = c & 255;
        vc.addVertex(m, (float) p0.x, (float) p0.y, (float) p0.z).setUv(0, 0).setColor(rr, gg, bb, al).setLight(ClientVfx.FULL_LIGHT);
        vc.addVertex(m, (float) p1.x, (float) p1.y, (float) p1.z).setUv(1, 0).setColor(rr, gg, bb, al).setLight(ClientVfx.FULL_LIGHT);
        vc.addVertex(m, (float) p2.x, (float) p2.y, (float) p2.z).setUv(1, 1).setColor(rr, gg, bb, al).setLight(ClientVfx.FULL_LIGHT);
        vc.addVertex(m, (float) p3.x, (float) p3.y, (float) p3.z).setUv(0, 1).setColor(rr, gg, bb, al).setLight(ClientVfx.FULL_LIGHT);
    }

    /**
     * DPB mod 1.0.29: pantalla: un instante oscuro antes de estallar, tinte morado mientras la luz se acerca, blanco total cuando
     * alcanza la camara; se queda FLASH_HOLD y se disuelve en FLASH_OUT (10 s) con el jugador ya en el suelo /
     * ejecutor: cliente / forzar: matar al dragon
     */
    private static void onGui(RenderGuiEvent.Post e) {
        if (ent < 0) return;
        float t = age + e.getPartialTick().getGameTimeDeltaPartialTick(false);
        var g = e.getGuiGraphics();
        // DPB mod 1.0.30: destello del golpe final: blanco casi instantaneo que se va en 10 ticks (quien atacaba ya venia con la
        // vista blanca del Final Roar, RoarFx; asi todos ven la misma secuencia)
        if (t < 12 && flash > 0) g.fill(0, 0, g.guiWidth(), g.guiHeight(), ((int) (255 * flash * (1 - sm(t / 11f))) << 24) | 0xFFFFFF);
        if (t >= NOVA_IN && t < NOVA + 2) g.fill(0, 0, g.guiWidth(), g.guiHeight(), ((int) (150 * sm((t - NOVA_IN) / 4f)) << 24));
        if (t >= NOVA && t < LIFE) g.fill(0, 0, g.guiWidth(), g.guiHeight(), ((int) (90 * sm((t - NOVA) / 10f)) << 24) | 0xB050FF);
        float a = white(t);
        if (a <= 0) return;
        g.fill(0, 0, g.guiWidth(), g.guiHeight(), ((int) (Mth.clamp(a, 0, 1) * 255) << 24) | 0xFFF8FF);
    }
}
