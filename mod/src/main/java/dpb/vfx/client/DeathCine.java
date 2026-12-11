package dpb.vfx.client;

import com.mojang.blaze3d.vertex.VertexConsumer;
import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.client.renderer.RenderType;
import net.minecraft.sounds.SoundEvents;
import net.minecraft.sounds.SoundSource;
import net.minecraft.util.Mth;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.entity.boss.enderdragon.EnderDragon;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.client.event.ClientTickEvent;
import net.neoforged.neoforge.client.event.RenderGuiEvent;
import net.neoforged.neoforge.client.event.RenderLevelStageEvent;
import net.neoforged.neoforge.common.NeoForge;
import org.joml.Matrix4f;
import org.joml.Vector3f;

import java.util.ArrayList;
import java.util.List;

/**
 * DPB mod 1.0.2g: MUERTE CINEMATOGRAFICA del dragon, toda en el cliente. Cuando un dragon empieza su animacion de muerte
 * vanilla (dragonDeathTime > 0) la camara lo rodea despacio (Cinema.orbit), salen ondas expansivas en planos al azar cada
 * vez mas seguidas, un brillo blanco-morado crece poco a poco en el dragon y al final un fogonazo llena la pantalla.
 * 1.0.2g (2): tambien estrellas gemini pixeladas, explosiones moradas por el cuerpo, esquirlas de alma con estela que
 * salen del dragon y el fogonazo final deja la pantalla blanca ~10 s (FLASH_OUT) mientras se disuelve.
 */
public final class DeathCine {
    private static final int LIFE = 200, FLASH_HOLD = 40, FLASH_OUT = 200;
    /** estrellas: x, y, z, vx, vy, vz, edad, vida, tamano */
    private static final List<double[]> STARS = new ArrayList<>();
    /** esquirlas de alma: posicion, velocidad y estela (puntos, el primero el mas nuevo) */
    private static final class Shard { Vec3 p, v; int age, life; final java.util.ArrayDeque<Vec3> tr = new java.util.ArrayDeque<>(); }
    private static final List<Shard> SHARDS = new ArrayList<>();
    private static int ent = -1, age;
    private static Vec3 pos;
    private static final List<float[]> WAVES = new ArrayList<>();   // {edad, nx, ny, nz, color, velocidad}
    private static final java.util.Set<Integer> DONE = new java.util.HashSet<>();

    private DeathCine() {}

    public static void init() {
        NeoForge.EVENT_BUS.addListener(DeathCine::onTick);
        NeoForge.EVENT_BUS.addListener((RenderLevelStageEvent e) -> { onRender(e); VfxBuffers.flush(); });   // 1.0.2h: buffer propio
        NeoForge.EVENT_BUS.addListener(DeathCine::onGui);
    }

    /**
     * 1.0.2h: el servidor avisa a TODOS los jugadores del End de que el dragon muere (aunque esten lejos y no lo vean):
     * empieza la misma muerte cinematografica para todos.
     */
    static void start(int id, Vec3 at) {
        if (!DONE.add(id) && ent == id) return;
        ent = id; age = 0; pos = at; WAVES.clear(); STARS.clear(); SHARDS.clear();
        Cinema.orbitCut(ent, LIFE + 6, at);   // 1.0.18: corta en blanco (el servidor pone al jugador en el suelo)
    }

    /** Busca un dragon moribundo nuevo; mientras dura la muerte lanza ondas y sonidos. */
    private static void onTick(ClientTickEvent.Post e) {
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) { ent = -1; DONE.clear(); WAVES.clear(); STARS.clear(); SHARDS.clear(); return; }
        if (ent < 0 && (mc.level.getGameTime() & 3) == 0) {
            for (Entity en : mc.level.entitiesForRendering()) {
                if (en instanceof EnderDragon d && d.dragonDeathTime > 0 && d.dragonDeathTime < 40 && DONE.add(d.getId())) {
                    ent = d.getId(); age = 0; pos = d.position(); WAVES.clear(); STARS.clear(); SHARDS.clear();
                    Cinema.orbitCut(ent, LIFE + 6, d.position().add(0, 2.5, 0));
                    break;
                }
            }
        }
        if (ent < 0) return;
        Entity d = mc.level.getEntity(ent);
        if (d != null) pos = d.position().add(0, 2.5, 0);
        age++;
        // ondas cada vez mas seguidas (cada 22 ticks al principio, cada 6 al final)
        int every = Math.max(6, 22 - age / 12);
        if (age < LIFE - 10 && age % every == 0) {
            var r = mc.level.random;
            float nx = r.nextFloat() * 2 - 1, ny = r.nextFloat() * 2 - 1, nz = r.nextFloat() * 2 - 1;
            if (r.nextInt(3) == 0) { nx = 0; ny = 1; nz = 0; }   // un tercio horizontales
            float l = Mth.sqrt(nx * nx + ny * ny + nz * nz) + 1e-4f;
            int c = r.nextInt(3) == 0 ? 0xFFFFFF : r.nextBoolean() ? 0xC060FF : 0xFF7AE8;
            WAVES.add(new float[]{0, nx / l, ny / l, nz / l, c, 1.6f + r.nextFloat() * 1.4f + age / 80f});
            mc.level.playLocalSound(pos.x, pos.y, pos.z, SoundEvents.GENERIC_EXPLODE.value(), SoundSource.HOSTILE, 1.2f + age / 120f, 0.6f + r.nextFloat() * 0.3f, false);
            ExplosiveCompat.boom(pos.x, pos.y, pos.z, 3f + age / 40f);   // 1.0.2h: cada onda sale con su explosion (Explosive Enhancement)
            if (age % (every * 3) == 0) ClientVfx.shake(0.4f + age / 300f, 12);
        }
        for (int i = 0; i < 4 && age < LIFE - 10; i++) {   // chispas de Minecraft que salen del brillo
            var r = mc.level.random;
            double a = r.nextDouble() * Math.PI * 2, b = r.nextDouble() * Math.PI - Math.PI / 2, s = 0.6 + r.nextDouble() * 0.8;
            mc.level.addParticle(net.minecraft.core.particles.ParticleTypes.END_ROD, pos.x, pos.y, pos.z,
                    Math.cos(a) * Math.cos(b) * s, Math.sin(b) * s, Math.sin(a) * Math.cos(b) * s);
        }
        var r = mc.level.random;
        // explosiones moradas por el cuerpo con estrellas gemini que salen disparadas
        if (age < LIFE && age % Math.max(3, 10 - age / 30) == 0) {
            Vec3 c = pos.add((r.nextDouble() - 0.5) * 12, (r.nextDouble() - 0.5) * 5, (r.nextDouble() - 0.5) * 12);
            explode(mc, c, 0.8f + age / 160f);
        }
        // esquirlas de alma: salen hacia fuera con estela y se curvan un poco hacia arriba
        if (age < LIFE) for (int i = 0; i < 1 + age / 50; i++) {
            Shard sh = new Shard();
            double a = r.nextDouble() * Math.PI * 2, b = (r.nextDouble() - 0.3) * 1.2, sp = 0.5 + r.nextDouble() * 0.7;
            sh.p = pos.add((r.nextDouble() - 0.5) * 3, (r.nextDouble() - 0.5) * 2, (r.nextDouble() - 0.5) * 3);
            sh.v = new Vec3(Math.cos(a) * Math.cos(b) * sp, Math.sin(b) * sp + 0.15, Math.sin(a) * Math.cos(b) * sp);
            sh.life = 30 + r.nextInt(30);
            if (SHARDS.size() < 120) SHARDS.add(sh);
        }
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
        if (age >= LIFE + FLASH_HOLD + FLASH_OUT) { ent = -1; WAVES.clear(); STARS.clear(); SHARDS.clear(); }
    }

    /**
     * 1.0.2i: rayos de luz que salen del dragon (como los de vanilla pero dibujados por el mod: se ven siempre con la camara
     * cinematografica y con shaders): cada vez mas y mas largos, giran despacio, blancos en el centro y morados en la punta.
     */
    private static void rays(VertexConsumer vc, Matrix4f m, Vec3 o, float t, float grow, float out) {
        int n = (int) (8 + 52 * grow);
        java.util.Random r = new java.util.Random(432L);
        float rot = t * 0.01f;
        for (int i = 0; i < n; i++) {
            Vector3f d = new Vector3f((float) r.nextGaussian(), (float) r.nextGaussian(), (float) r.nextGaussian()).normalize();
            d.rotateY(rot * (i % 2 == 0 ? 1 : -1)).rotateX(rot * 0.6f);
            float len = (18 + r.nextFloat() * 42) * (0.3f + 0.7f * grow) * (0.85f + 0.15f * Mth.sin(t * 0.3f + i));
            float w = (1.2f + r.nextFloat() * 2.4f) * (0.5f + grow);
            Vector3f side = new Vector3f(d).cross(Math.abs(d.y) > 0.9f ? new Vector3f(1, 0, 0) : new Vector3f(0, 1, 0)).normalize().mul(w * 0.5f);
            float ex = (float) o.x + d.x * len, ey = (float) o.y + d.y * len, ez = (float) o.z + d.z * len;
            int a0 = (int) (230 * out), a1 = 0;
            float ox = (float) o.x, oy = (float) o.y, oz = (float) o.z;
            vc.addVertex(m, ox, oy, oz).setUv(0.5f, 0.5f).setColor(255, 255, 255, a0).setLight(ClientVfx.FULL_LIGHT);
            vc.addVertex(m, ox, oy, oz).setUv(0.5f, 0.5f).setColor(255, 255, 255, a0).setLight(ClientVfx.FULL_LIGHT);
            vc.addVertex(m, ex + side.x, ey + side.y, ez + side.z).setUv(0.5f, 0.3f).setColor(200, 110, 255, a1 + (int) (90 * out)).setLight(ClientVfx.FULL_LIGHT);
            vc.addVertex(m, ex - side.x, ey - side.y, ez - side.z).setUv(0.5f, 0.3f).setColor(200, 110, 255, a1 + (int) (90 * out)).setLight(ClientVfx.FULL_LIGHT);
        }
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
        ExplosiveCompat.boom(c.x, c.y, c.z, 1.5f + k);   // 1.0.2h: explosion de Explosive Enhancement (o vanilla)
        for (int i = 0; i < 6; i++) mc.level.addParticle(net.minecraft.core.particles.ParticleTypes.DRAGON_BREATH, c.x, c.y, c.z, r.nextGaussian() * 0.2, r.nextGaussian() * 0.2, r.nextGaussian() * 0.2);
        for (int i = 0; i < 8 && STARS.size() < 260; i++) {
            Vec3 d = new Vec3(r.nextGaussian(), r.nextGaussian() * 0.7, r.nextGaussian()).normalize().scale(0.4 + r.nextDouble() * 0.7);
            STARS.add(new double[]{c.x, c.y, c.z, d.x, d.y, d.z, 0, 24 + r.nextInt(20), (0.25 + r.nextDouble() * 0.35) * k});
        }
        mc.level.playLocalSound(c.x, c.y, c.z, SoundEvents.FIREWORK_ROCKET_LARGE_BLAST, SoundSource.HOSTILE, 3f, 0.6f + r.nextFloat() * 0.3f, false);
    }

    /** Brillo que crece en el dragon y ondas en forma de anillo (textura ring) en su plano. */
    private static void onRender(RenderLevelStageEvent e) {
        if (ent < 0 || e.getStage() != RenderLevelStageEvent.Stage.AFTER_PARTICLES || pos == null) return;
        Minecraft mc = Minecraft.getInstance();
        float pt = e.getPartialTick().getGameTimeDeltaPartialTick(false), t = age + pt;
        Matrix4f m = e.getPoseStack().last().pose();
        Vec3 o = pos.subtract(e.getCamera().getPosition());
        MultiBufferSource.BufferSource bs = VfxBuffers.get();
        Vector3f l = e.getCamera().getLeftVector(), u = e.getCamera().getUpVector();
        RenderType glow = ClientVfx.spriteType("glow", false, true);
        VertexConsumer vc = bs.getBuffer(glow);
        float grow = Mth.clamp(t / LIFE, 0, 1);
        float out = t > LIFE ? Mth.clamp(1 - (t - LIFE) / 20f, 0, 1) : 1;
        float pulse = 1 + 0.08f * Mth.sin(t * 0.9f);
        quad(vc, m, o, l, u, (4 + 70 * grow * grow) * pulse, 0xC070FF, 0.9f * out);
        quad(vc, m, o, l, u, (2 + 36 * grow * grow) * pulse, 0xFFFFFF, out);
        rays(vc, m, o, t, grow, out);
        bs.endBatch(glow);
        RenderType ring = ClientVfx.spriteType("ring", false, true);
        vc = bs.getBuffer(ring);
        for (float[] w : WAVES) {
            float wt = w[0] + pt, r = wt * w[5] * 1.4f, a = Mth.clamp(1 - wt / 40f, 0, 1);
            Vector3f n = new Vector3f(w[1], w[2], w[3]);
            Vector3f ref = Math.abs(n.y) > 0.9f ? new Vector3f(1, 0, 0) : new Vector3f(0, 1, 0);
            Vector3f a1 = new Vector3f(n).cross(ref).normalize(), a2 = new Vector3f(n).cross(a1).normalize();
            quad(vc, m, o, a1, a2, r * 2, (int) w[4], a);
        }
        bs.endBatch(ring);
        // estrellas gemini pixeladas (de cara a la camara, parpadean un poco)
        RenderType st = ClientVfx.spriteType("spark4", false, false);
        vc = bs.getBuffer(st);
        Vec3 cp = e.getCamera().getPosition();
        for (double[] q : STARS) {
            float a = (float) Math.min(1, (q[7] - q[6]) / 8) * (0.8f + 0.2f * Mth.sin((float) (q[6] * 0.9 + q[8] * 40)));
            Vec3 so = new Vec3(q[0] + q[3] * pt, q[1] + q[4] * pt, q[2] + q[5] * pt).subtract(cp);
            quad(vc, m, so, l, u, (float) q[8] * 2, q[6] < 4 ? 0xFFFFFF : 0xE2A8FF, a);
        }
        bs.endBatch(st);
        // esquirlas de alma: estela de luz que se estrecha y se apaga hacia la cola
        vc = bs.getBuffer(glow);
        for (Shard sh : SHARDS) {
            float fa = Mth.clamp((sh.life - sh.age) / 10f, 0, 1);
            Vec3 prev = null;
            int i = 0, n = sh.tr.size();
            for (Vec3 tp : sh.tr) {
                Vec3 rel = tp.subtract(cp);
                if (prev != null) {
                    float k = 1 - i / (float) n;
                    ribbon(vc, m, prev, rel, 0.55f * k, 0xD9A0FF, 0.5f * k * fa);
                    ribbon(vc, m, prev, rel, 0.18f * k, 0xFFFFFF, 0.9f * k * fa);
                }
                prev = rel; i++;
            }
        }
        bs.endBatch(glow);
    }

    /** Cinta de "a" a "b" (relativas a la camara) de cara a la camara, con el perfil suave de la textura glow. */
    private static void ribbon(VertexConsumer vc, Matrix4f m, Vec3 a, Vec3 b, float w, int c, float al) {
        Vec3 d = b.subtract(a), n = d.cross(a.add(b).scale(0.5));
        if (n.lengthSqr() < 1e-8) return;
        n = n.normalize().scale(w * 0.5);
        int aa = (int) (Mth.clamp(al, 0f, 1f) * 255);
        if (aa <= 0) return;
        int r = (c >> 16) & 255, g = (c >> 8) & 255, bl = c & 255;
        vc.addVertex(m, (float) (a.x - n.x), (float) (a.y - n.y), (float) (a.z - n.z)).setUv(0.5f, 0).setColor(r, g, bl, aa).setLight(ClientVfx.FULL_LIGHT);
        vc.addVertex(m, (float) (b.x - n.x), (float) (b.y - n.y), (float) (b.z - n.z)).setUv(0.5f, 0).setColor(r, g, bl, aa).setLight(ClientVfx.FULL_LIGHT);
        vc.addVertex(m, (float) (b.x + n.x), (float) (b.y + n.y), (float) (b.z + n.z)).setUv(0.5f, 1).setColor(r, g, bl, aa).setLight(ClientVfx.FULL_LIGHT);
        vc.addVertex(m, (float) (a.x + n.x), (float) (a.y + n.y), (float) (a.z + n.z)).setUv(0.5f, 1).setColor(r, g, bl, aa).setLight(ClientVfx.FULL_LIGHT);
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

    /** La pantalla se va llenando de luz en los ultimos 3 s y acaba en un fogonazo blanco: 1.0.2g: se queda blanca 2 s y se disuelve despacio en 10 s. */
    private static void onGui(RenderGuiEvent.Post e) {
        if (ent < 0) return;
        float t = age + e.getPartialTick().getGameTimeDeltaPartialTick(false);
        float a = t < LIFE - 60 ? 0 : t < LIFE ? (float) Math.pow((t - (LIFE - 60)) / 60f, 2.2)
                : t < LIFE + FLASH_HOLD ? 1 : (float) Math.pow(Math.max(0, 1 - (t - LIFE - FLASH_HOLD) / FLASH_OUT), 1.6);
        if (a <= 0) return;
        var g = e.getGuiGraphics();
        g.fill(0, 0, g.guiWidth(), g.guiHeight(), ((int) (Mth.clamp(a, 0, 1) * 255) << 24) | 0xFFF8FF);
    }
}
