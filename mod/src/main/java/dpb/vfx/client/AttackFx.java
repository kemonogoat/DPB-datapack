package dpb.vfx.client;

import com.mojang.blaze3d.vertex.VertexConsumer;
import dpb.vfx.Fx;
import dpb.vfx.VfxPayload;
import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.util.Mth;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.level.levelgen.Heightmap;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.client.event.ClientTickEvent;
import net.neoforged.neoforge.client.event.RenderLevelStageEvent;
import net.neoforged.neoforge.common.NeoForge;
import org.joml.Matrix4f;
import org.joml.Vector3f;

import java.util.ArrayList;
import java.util.List;

/**
 * DPB mod 1.0.23: efectos de ataques que antes eran particulas vanilla (VfxPayload.BATTLEFX con count >= Fx.SEAL; BattleFx se los pasa).
 *  - SEAL: sello en el suelo (poligono de b.x lados, 0 = circulo; giro inicial b.y grados, giro b.z grados/tick; radio size) que gira
 *    y se cierra acelerando hasta el centro en life ticks; sigue el relieve. BLAST: lzr/run.
 *  - ORB: esfera de energia en la boca del dragon que la ejecuta (^ ^1 ^-6 con su giro): crece y absorbe rayos de luz durante life.
 *  - CRACK: grietas brillantes que se ramifican desde el centro por el suelo (radio size) y laten; en los ultimos 12 ticks se
 *    encogen hasta el centro. FURIOUS BLAST: fbl/impact.
 * Ejecutor: cliente. Forzar: /dpbvfx fx seal|orb ... o /dpb attack blast
 */
final class AttackFx {
    private AttackFx() {}

    private static final class One { int kind, ent, color, age, life, seed, miss; boolean seen; Vec3 a, b; float size; List<float[]> geo; }
    private static final List<One> LIST = new ArrayList<>();
    private static int seeds;

    static void init() {
        ClientHub.tick(AttackFx::onTick);
        ClientHub.render(AttackFx::onRender);
    }

    private static float sm(float x) { return Intro.sm(x); }
    private static float rnd(int a, int b) { return (Intro.hash(a, b) >>> 8 & 0xFFFF) / 65535f; }

    static void add(VfxPayload p) {
        if (LIST.size() > 300) return;
        One f = new One();
        f.kind = p.count(); f.ent = p.ent(); f.color = p.color(); f.size = p.size(); f.seed = ++seeds * 197;
        f.a = new Vec3(p.x(), p.y(), p.z()); f.b = new Vec3(p.x2(), p.y2(), p.z2());
        f.life = Math.max(1, p.life());
        LIST.add(f);
    }

    private static void onTick(ClientTickEvent.Post e) {
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) { LIST.clear(); return; }
        if (mc.isPaused()) return;
        LIST.removeIf(f -> {
            boolean end = ++f.age >= f.life + tail(f.kind);
            if (!end && Fx.follows(f.kind)) {   // el paquete puede llegar antes que la entidad: se esperan 20 ticks
                boolean here = mc.level.getEntity(f.ent) != null;
                if (here) { f.seen = true; f.miss = 0; }
                end = !here && (f.seen || ++f.miss > 20);
            }
            return end;
        });
    }

    /** ticks extra para apagarse tras life */
    private static int tail(int kind) { return kind == Fx.SEAL ? 6 : 4; }

    private static void onRender(RenderLevelStageEvent e) {
        if (LIST.isEmpty() || e.getStage() != RenderLevelStageEvent.Stage.AFTER_PARTICLES) return;
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) return;
        MultiBufferSource.BufferSource bs = VfxBuffers.get();
        Matrix4f m = e.getPoseStack().last().pose();
        Vec3 cp = e.getCamera().getPosition();
        Vector3f l = e.getCamera().getLeftVector(), u = e.getCamera().getUpVector();
        float pt = e.getPartialTick().getGameTimeDeltaPartialTick(false);
        VertexConsumer g = bs.getBuffer(ClientVfx.spriteType("glow", false, true)), px = bs.getBuffer(ClientVfx.spriteType("px", false, false));
        for (One f : LIST) {
            float t = f.age + pt;
            switch (f.kind) {
                case Fx.SEAL -> seal(g, px, m, l, u, f, cp, t);
                case Fx.CRACK -> crack(g, px, m, l, u, f, cp, t);
                case Fx.ORB -> {
                    Entity en = mc.level.getEntity(f.ent);
                    if (en == null) continue;
                    float yaw = Mth.rotLerp(pt, en.yRotO, en.getYRot()) * Mth.DEG_TO_RAD;
                    Vec3 mouth = en.getPosition(pt).add(Mth.sin(yaw) * 6, 1, -Mth.cos(yaw) * 6);
                    orb(g, px, m, l, u, f, mouth.subtract(cp), t);
                }
                default -> { }
            }
        }
        VfxBuffers.flush();
    }

    // ------------------------------------------------------------------ piezas comunes

    /** Cinta plana tumbada en el suelo (normal hacia arriba) de a a b, coordenadas relativas a la camara. */
    private static void flat(VertexConsumer vc, Matrix4f m, Vec3 a, Vec3 b, float w, int c, float al) {
        Vec3 d = b.subtract(a);
        Vec3 n = new Vec3(-d.z, 0, d.x);
        if (n.lengthSqr() < 1e-8) return;
        n = n.normalize().scale(w * 0.5);
        int r = (c >> 16) & 255, gg = (c >> 8) & 255, bl = c & 255, aa = (int) (Mth.clamp(al, 0f, 1f) * 255);
        if (aa <= 0) return;
        vc.addVertex(m, (float) (a.x - n.x), (float) a.y, (float) (a.z - n.z)).setUv(0.5f, 0).setColor(r, gg, bl, aa).setLight(ClientVfx.FULL_LIGHT);
        vc.addVertex(m, (float) (b.x - n.x), (float) b.y, (float) (b.z - n.z)).setUv(0.5f, 0).setColor(r, gg, bl, aa).setLight(ClientVfx.FULL_LIGHT);
        vc.addVertex(m, (float) (b.x + n.x), (float) b.y, (float) (b.z + n.z)).setUv(0.5f, 1).setColor(r, gg, bl, aa).setLight(ClientVfx.FULL_LIGHT);
        vc.addVertex(m, (float) (a.x + n.x), (float) a.y, (float) (a.z + n.z)).setUv(0.5f, 1).setColor(r, gg, bl, aa).setLight(ClientVfx.FULL_LIGHT);
    }

    /** Punto del suelo (bloque solido mas alto) en x,z + alto, en coordenadas del mundo. */
    private static Vec3 ground(double x, double z, double fallbackY, float lift) {
        Minecraft mc = Minecraft.getInstance();
        int h = mc.level.getHeight(Heightmap.Types.MOTION_BLOCKING_NO_LEAVES, Mth.floor(x), Mth.floor(z));
        double y = h <= mc.level.getMinBuildHeight() ? fallbackY : h;
        return new Vec3(x, y + lift, z);
    }

    // ------------------------------------------------------------------ SEAL (BLAST)

    private static void seal(VertexConsumer g, VertexConsumer px, Matrix4f m, Vector3f l, Vector3f u, One f, Vec3 cp, float t) {
        float k = Mth.clamp(t / f.life, 0, 1), in = sm(t / 4f), out = 1 - sm((t - f.life) / tail(f.kind)), al = in * out;
        if (al <= 0) return;
        int n = (int) f.b.x;
        float sc = 1 - 0.97f * (float) Math.pow(k, 1.6), R = f.size * sc;
        float yaw = (float) (f.b.y + f.b.z * Math.min(t, f.life)) * Mth.DEG_TO_RAD;
        double fx = -Mth.sin(yaw), fz = Mth.cos(yaw), lx = Mth.cos(yaw), lz = Mth.sin(yaw);
        // contorno: lados subdivididos cada ~0,8 bloques, pegados al suelo
        int corners = n < 3 ? 48 : n;
        List<Vec3> pts = new ArrayList<>();
        for (int i = 0; i < corners; i++) {
            float a0 = i * Mth.TWO_PI / corners, a1 = (i + 1) * Mth.TWO_PI / corners;
            double x0 = Mth.cos(a0) * R, z0 = Mth.sin(a0) * R, x1 = Mth.cos(a1) * R, z1 = Mth.sin(a1) * R;
            int sub = Math.max(1, (int) (Math.hypot(x1 - x0, z1 - z0) / 0.8));
            for (int s = 0; s < sub; s++) {
                double q = (double) s / sub, sx = x0 + (x1 - x0) * q, sz = z0 + (z1 - z0) * q;
                // sx = hacia delante, sz = hacia la izquierda (como ^izq ^ ^delante de las funciones)
                pts.add(ground(f.a.x + fx * sx + lx * sz, f.a.z + fz * sx + lz * sz, f.a.y, 0.3f).subtract(cp));
            }
        }
        float pulse = 0.8f + 0.2f * Mth.sin(t * 1.3f);
        float w = 0.9f + 0.6f * k;
        int hot = IntroFx.mix(f.color, 0xFFFFFF, 0.55f + 0.45f * k);
        for (int i = 0; i < pts.size(); i++) {
            Vec3 a = pts.get(i), b = pts.get((i + 1) % pts.size());
            flat(g, m, a, b, w * 2.2f, f.color, 0.45f * al * pulse);
            flat(g, m, a, b, w * 0.6f, hot, 0.95f * al);
            if (i % 2 == 0) flat(g, m, a.add(0, 0.02, 0), b.add(0, 0.02, 0), 0.12f, 0xFFFFFF, 0.9f * al);
        }
        // anillo interior que gira al reves y lineas al centro (solo poligonos)
        Vec3 c = ground(f.a.x, f.a.z, f.a.y, 0.32f).subtract(cp);
        if (n >= 3) for (int i = 0; i < n; i++) {
            float an = i * Mth.TWO_PI / n;
            Vec3 v = ground(f.a.x + (fx * Mth.cos(an) + lx * Mth.sin(an)) * R, f.a.z + (fz * Mth.cos(an) + lz * Mth.sin(an)) * R, f.a.y, 0.3f).subtract(cp);
            flat(g, m, c, v, 0.35f, f.color, 0.35f * al * k);
            Intro.Plane p = new Intro.Plane(g, m, v.add(0, 0.25, 0), l, u);
            p.sprite(0, 0, 1.6f + 1.2f * k, 0, 1, f.color, 0.7f * al);
            p.sprite(0, 0, 0.6f + 0.4f * k, 0, 1, 0xFFFFFF, 0.9f * al);
        }
        float r2 = R * 0.55f, sp = -yaw * 1.6f;
        Vec3 prev = null;
        for (int i = 0; i <= 40; i++) {
            float an = sp + i * Mth.TWO_PI / 40;
            Vec3 q = ground(f.a.x + Mth.cos(an) * r2, f.a.z + Mth.sin(an) * r2, f.a.y, 0.31f).subtract(cp);
            if (prev != null && i % 4 != 0) flat(g, m, prev, q, 0.25f, hot, 0.55f * al);
            prev = q;
        }
        // chispas que suben desde el contorno
        for (int i = 0; i < 18; i++) {
            int id = f.seed + i;
            float q = (t * 0.06f + rnd(id, 1)) % 1f;
            Vec3 b = pts.get((int) (rnd(id, 2) * pts.size()) % pts.size());
            new Intro.Plane(px, m, b.add(0, q * 2.5f, 0), l, u).sprite(0, 0, 0.18f, 0, 1, i % 3 == 0 ? 0xFFFFFF : f.color, al * (1 - q));
        }
        // destello del centro al cerrarse
        Intro.Plane cc = new Intro.Plane(g, m, c.add(0, 0.4, 0), l, u);
        cc.sprite(0, 0, 2 + 6 * k * k, 0, 1, f.color, 0.5f * al * k);
        cc.sprite(0, 0, 0.8f + 3 * k * k, 0, 1, 0xFFFFFF, 0.7f * al * k * k);
    }

    // ------------------------------------------------------------------ ORB (BLAST: carga en la boca)

    private static void orb(VertexConsumer g, VertexConsumer px, Matrix4f m, Vector3f l, Vector3f u, One f, Vec3 a, float t) {
        float k = Mth.clamp(t / f.life, 0, 1), al = Math.min(1, t / 4f) * (1 - sm((t - f.life) / tail(f.kind)));
        if (al <= 0) return;
        float S = f.size, beat = 1 + 0.14f * Mth.sin(t * (0.6f + 1.2f * k));
        Intro.Plane c = new Intro.Plane(g, m, a, l, u);
        c.sprite(0, 0, S * (2.5f + 4f * k) * beat, 0, 1, f.color, 0.4f * al);
        c.sprite(0, 0, S * (1.2f + 2.2f * k) * beat, 0, 1, IntroFx.mix(f.color, 0xFFFFFF, 0.5f), 0.6f * al);
        c.sprite(0, 0, S * (0.5f + 1.1f * k) * beat, 0, 1, 0xFFFFFF, 0.85f * al);
        // rayos de luz que entran al centro (cada vez mas)
        int n = (int) (14 + 40 * k);
        for (int i = 0; i < n; i++) {
            int id = f.seed + i;
            float dur = (18 - 8 * k) * (0.7f + 0.6f * rnd(id, 1)), q = (t / dur + rnd(id, 2)) % 1f;
            float far = S * (3 + 3 * rnd(id, 3)), r = far * (1 - q * q), r2 = Math.max(0, r - far * 0.25f);
            float an = rnd(id, 4) * Mth.TWO_PI + t * 0.02f, el = (rnd(id, 5) - 0.5f) * 2.6f, ce = Mth.cos(el);
            Vec3 d = new Vec3(Mth.cos(an) * ce, Mth.sin(el), Mth.sin(an) * ce);
            float w = al * Math.min(1, q * 4);
            int col = i % 3 == 0 ? 0xFFFFFF : f.color;
            Intro.ribbon(g, m, a.add(d.scale(r)), a.add(d.scale(r2)), 0.22f, col, 0.75f * w);
            new Intro.Plane(px, m, a.add(d.scale(r)), l, u).sprite(0, 0, 0.14f, 0, 1, col, w);
        }
        // anillos que se cierran sobre la esfera
        for (int j = 0; j < 2; j++) {
            float q = (t * (0.06f + 0.05f * k) + j * 0.5f) % 1f, rr = S * 4 * (1 - q);
            Vec3 prev = null;
            for (int i = 0; i <= 28; i++) {
                float an = i * Mth.TWO_PI / 28;
                Vec3 p = a.add(new Vec3(l).scale(Mth.cos(an) * rr)).add(new Vec3(u).scale(Mth.sin(an) * rr));
                if (prev != null) Intro.ribbon(g, m, prev, p, 0.25f, f.color, 0.6f * al * q);
                prev = p;
            }
        }
    }

    // ------------------------------------------------------------------ CRACK (FURIOUS BLAST)

    /** Tramos {x0,z0,x1,z1,grosor,distancia al centro} de grietas ramificadas, en bloques desde el centro. */
    private static List<float[]> crackGeo(int seed, float R) {
        List<float[]> out = new ArrayList<>();
        int arms = 6 + (int) (rnd(seed, 0) * 3);
        for (int i = 0; i < arms; i++) {
            float an = (i + 0.4f * rnd(seed, i * 7 + 1)) * Mth.TWO_PI / arms;
            grow(out, seed + i * 101, 0, 0, an, R * (0.75f + 0.25f * rnd(seed, i * 7 + 2)), 0.32f, 0, 0);
        }
        return out;
    }

    private static void grow(List<float[]> out, int seed, float x, float z, float an, float len, float w, float d, int depth) {
        int steps = Math.max(2, (int) (len / 0.7f));
        for (int s = 0; s < steps && out.size() < 400; s++) {
            an += (rnd(seed, s * 3) - 0.5f) * 0.9f;
            float st = len / steps, nx = x + Mth.cos(an) * st, nz = z + Mth.sin(an) * st;
            float ww = w * (1 - 0.6f * s / steps);
            out.add(new float[]{x, z, nx, nz, ww, d});
            d += st;
            if (depth < 2 && rnd(seed, s * 3 + 1) < 0.22f)
                grow(out, seed * 31 + s, nx, nz, an + (rnd(seed, s * 3 + 2) < 0.5f ? 0.9f : -0.9f), (len - st * s) * 0.5f, ww * 0.7f, d, depth + 1);
            x = nx; z = nz;
        }
    }

    private static void crack(VertexConsumer g, VertexConsumer px, Matrix4f m, Vector3f l, Vector3f u, One f, Vec3 cp, float t) {
        if (f.geo == null) f.geo = crackGeo(f.seed, f.size);
        float grow = sm(t / 6f), shrink = 1 - Mth.clamp((t - (f.life - 12)) / 12f, 0, 1), out = 1 - sm((t - f.life) / tail(f.kind));
        float reach = f.size * 1.3f * grow * shrink, al = out;
        if (al <= 0 || reach <= 0) return;
        int hot = IntroFx.mix(f.color, 0xFFFFFF, 0.6f);
        for (float[] sgm : f.geo) {
            if (sgm[5] > reach) continue;
            float edge = Mth.clamp((reach - sgm[5]) / 1.5f, 0, 1);
            float pulse = 0.7f + 0.3f * Mth.sin(t * 0.35f - sgm[5] * 0.8f);
            Vec3 a = ground(f.a.x + sgm[0], f.a.z + sgm[1], f.a.y, 0.06f).subtract(cp);
            Vec3 b = ground(f.a.x + sgm[2], f.a.z + sgm[3], f.a.y, 0.06f).subtract(cp);
            flat(g, m, a, b, sgm[4] * 4f, f.color, 0.35f * al * edge * pulse);
            flat(g, m, a.add(0, 0.01, 0), b.add(0, 0.01, 0), sgm[4] * 1.4f, f.color, 0.9f * al * edge);
            flat(g, m, a.add(0, 0.02, 0), b.add(0, 0.02, 0), sgm[4] * 0.5f, hot, al * edge * pulse);
        }
        // brasas que suben de las grietas
        for (int i = 0; i < 14; i++) {
            int id = f.seed + i;
            float[] sgm = f.geo.get((int) (rnd(id, 1) * f.geo.size()) % f.geo.size());
            if (sgm[5] > reach) continue;
            float q = (t * 0.04f + rnd(id, 2)) % 1f;
            Vec3 p = ground(f.a.x + sgm[2], f.a.z + sgm[3], f.a.y, 0.1f + q * 1.6f).subtract(cp);
            new Intro.Plane(px, m, p, l, u).sprite(0, 0, 0.15f, 0, 1, i % 3 == 0 ? hot : f.color, al * (1 - q));
        }
    }

    // ------------------------------------------------------------------ PUFF (sustituto de "particle")

    private static final java.util.Random R = new java.util.Random();

    /** DPB mod 1.0.23: /dpbvfx puff: misma dispersion (gaussiana dx dy dz), velocidad y cantidad que "particle", con sprites del mod.
     *  Estilos (dpb.vfx.VfxCommand.PUFFS): 0 glow, 1 spark, 2 star, 3 flame, 4 soul, 5 smoke, 6 shard, 7 portal, 8 flash, 9 boom, 10 sonic.
     *  Ejecutor: cliente. Forzar: /dpbvfx puff glow ~ ~1 ~ 0.5 0.5 0.5 0 10 1 FF00FF */
    static void puff(VfxPayload p) {
        puffAt(p.count(), p.color(), p.x(), p.y(), p.z(), p.x2(), p.y2(), p.z2(), p.speed(), p.life(), p.size());
    }

    /** DPB mod 1.0.24: figura de /dpbvfx shape: un puff por punto (8 floats: x y z dx dy dz velocidad cantidad). Ejecutor: cliente.
     *  Forzar: /dpbvfx shape glow 1 1 FF00FF 0,0.2,0 1,0.2,0 */
    static void shape(dpb.vfx.ShapePayload p) {
        float[] d = p.data();
        for (int k = 0; k + 7 < d.length; k += 8)
            puffAt(p.style(), p.color(), d[k], d[k + 1], d[k + 2], d[k + 3], d[k + 4], d[k + 5], d[k + 6], (int) d[k + 7], p.size());
    }

    /** DPB mod 1.0.24: cuerpo comun de puff y shape (antes dentro de puff). Ejecutor: cliente. Forzar: /dpbvfx puff ... */
    private static void puffAt(int st, int col, double x, double y, double z, double dx, double dy, double dz, float sp, int n, float size) {
        float sz = Math.max(0.2f, size);
        if (st == 8) { ClientVfx.handle(new VfxPayload(VfxPayload.FLASH, 0, x, y, z, 0, 0, 0, col, 3f * sz, 6, 0, 0)); return; }
        if (st == 9) { ClientVfx.handle(new VfxPayload(VfxPayload.BURST, 0, x, y, z, 0, 0, 0, col, 1.4f * sz, 0, 0, 0)); return; }
        if (st == 10) { ClientVfx.handle(new VfxPayload(VfxPayload.SONICBURST, 0, x, y, z, 0, 0, 0, col, sz, 0, 0, 0)); return; }
        boolean dir = n == 0;
        n = dir ? 1 : Math.min(n, 60);
        for (int i = 0; i < n; i++) {
            double px = x + (dir ? 0 : R.nextGaussian() * dx), py = y + (dir ? 0 : R.nextGaussian() * dy), pz = z + (dir ? 0 : R.nextGaussian() * dz);
            double vx, vy, vz;
            if (dir) { vx = dx * sp; vy = dy * sp; vz = dz * sp; }
            else { vx = R.nextGaussian() * sp; vy = R.nextGaussian() * sp; vz = R.nextGaussian() * sp; }
            ClientVfx.P q;
            switch (st) {
                case 1 -> {   // chispa con estela
                    q = ClientVfx.add(3, px, py, pz, col, 0.08f + 0.06f * sz, 8 + R.nextInt(10));
                    if (Math.abs(vx) + Math.abs(vy) + Math.abs(vz) < 0.05) { vx = R.nextGaussian() * 0.12; vy = R.nextGaussian() * 0.12; vz = R.nextGaussian() * 0.12; }
                    q.grav = 0.015f; q.drag = 0.9f;
                }
                case 2 -> { q = ClientVfx.add(19, px, py, pz, col, 0.35f * sz, 10 + R.nextInt(10)); q.rot = R.nextFloat() * 6.28f; q.drag = 0.9f; }
                case 3, 4 -> {   // llama: sube y se apaga
                    int c = st == 4 ? (R.nextInt(3) == 0 ? 0xBFF6FF : 0x3FD0FF) : (R.nextInt(3) == 0 ? 0xFFE08A : col);
                    q = ClientVfx.add(8, px, py, pz, c, 0.12f * sz * (0.7f + R.nextFloat() * 0.6f), 10 + R.nextInt(12));
                    vy += 0.03 + R.nextDouble() * 0.03; q.drag = 0.92f;
                }
                case 5 -> {
                    q = ClientVfx.add(2, px, py, pz, col, 0.9f * sz * (0.6f + R.nextFloat() * 0.6f), 22 + R.nextInt(18));
                    vy += 0.02; q.drag = 0.93f; q.spin = (R.nextFloat() - 0.5f) * 0.08f; q.rot = R.nextFloat() * 6.28f;
                }
                case 6 -> {   // trozos que saltan, caen y rebotan
                    q = ClientVfx.add(10, px, py, pz, col, 0.1f * sz * (0.7f + R.nextFloat() * 0.8f), 24 + R.nextInt(20));
                    vy = Math.abs(vy) + 0.12 + R.nextDouble() * 0.12; vx += R.nextGaussian() * 0.06; vz += R.nextGaussian() * 0.06;
                    q.grav = 0.04f; q.drag = 0.98f;
                }
                case 7 -> {   // energia del portal: mota que se encoge hacia su origen
                    q = ClientVfx.add(8, px, py, pz, R.nextInt(4) == 0 ? 0xFFFFFF : col, 0.1f * sz, 12 + R.nextInt(14));
                    vx -= (px - x) * 0.06; vy -= (py - y) * 0.06 - 0.01; vz -= (pz - z) * 0.06; q.drag = 0.9f;
                }
                default -> {  // glow: mota de luz pixelada que flota
                    q = ClientVfx.add(8, px, py, pz, col, 0.11f * sz * (0.8f + R.nextFloat() * 0.4f), 10 + R.nextInt(12));
                    vy += 0.004; q.drag = 0.9f;
                }
            }
            q.vx = vx; q.vy = vy; q.vz = vz;
            q.round = true;   // DPB mod 1.0.34: todas las motas de puff/shape redondas
        }
    }
}
