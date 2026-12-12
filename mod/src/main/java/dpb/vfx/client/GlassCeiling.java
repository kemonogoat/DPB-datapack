package dpb.vfx.client;

import com.mojang.blaze3d.vertex.VertexConsumer;
import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.sounds.SoundEvents;
import net.minecraft.sounds.SoundSource;
import net.minecraft.util.Mth;
import net.minecraft.world.level.levelgen.Heightmap;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.client.event.ClientTickEvent;
import net.neoforged.neoforge.client.event.RenderLevelStageEvent;
import net.neoforged.neoforge.common.NeoForge;
import org.joml.Matrix4f;
import org.joml.Quaternionf;
import org.joml.Vector3f;

import java.util.ArrayList;
import java.util.List;
import java.util.function.DoubleBinaryOperator;

/**
 * DPB mod 1.0.10: techo de cristal invisible que el huevo rompe al explotar en el cielo (/dpbvfx figure <ent> ceiling
 * <radio> 0 <vida>, desde si/boom). Las grietas se extienden desde el golpe, el techo se parte en trozos que caen girando
 * por la isla y al tocar el suelo se hacen anicos que rebotan y se apagan. Solo visual: ni dano ni bloques. Todo el
 * movimiento se calcula con el tiempo (sin estado por trozo). 1.0.11: mas grande, con menos trozos y mayores, y
 * bloom en los contornos. 1.0.12: efecto de cine 3D: cada contorno se separa en rojo y celeste, con hilo blanco donde coinciden. Forzar: /function dke:force/summon_intro
 */
final class GlassCeiling {
    private GlassCeiling() {}

    /** Triangulo de cristal: c = centro respecto al golpe, v = esquinas respecto al centro, land = ticks de caida hasta el suelo. */
    private record Shard(Vec3 c, Vector3f[] v, float r, float delay, float g, float vy, double ox, double oz, Vector3f axis, float spin,
                         double ground, float land, int color, boolean small, boolean solid) {}

    private static final List<Shard> SHARDS = new ArrayList<>();
    private static final float BREAK = 15;                // ticks de grietas antes de romperse
    private static final int[] TINT = {0xFFFFFF, 0xE4F4FF, 0x8CF4F0, 0xFF8CF6, 0xD8B4FF, 0xFFFFFF};
    private static final int RED = IntroRelics.RED, CYAN = IntroRelics.CYAN3;   // 1.0.12: cine 3D
    private static boolean on;
    /** DPB mod 1.0.28: quita el techo de cristal / ejecutor: cliente (CineSkip) / forzar: saltar la invocacion */
    static void stopAll() { on = false; SHARDS.clear(); }
    private static Vec3 at;
    private static float radius;
    private static int age, life;

    static void init() {
        ClientHub.tick(GlassCeiling::onTick);
        ClientHub.render(GlassCeiling::onRender);
    }

    private static float sm(float x) { return Intro.sm(x); }
    private static float rnd(int a, int b) { return (Intro.hash(a, b) >>> 8 & 0xFFFF) / 65535f; }

    static void start(Vec3 pos, float r, int ticks) {
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null || ticks <= 0) { on = false; return; }
        int min = mc.level.getMinBuildHeight();
        build(pos, r, ticks, (x, z) -> {
            int h = mc.level.getHeight(Heightmap.Types.MOTION_BLOCKING, Mth.floor(x), Mth.floor(z));
            return h <= min + 1 ? Double.NaN : h;          // fuera de la isla: cae al vacio
        });
    }

    /** Telarana de grietas: anillos con esquinas movidas al azar; cada celda son 2 trozos. Ademas, esquirlas pequenas. */
    static void build(Vec3 pos, float r, int ticks, DoubleBinaryOperator height) {
        SHARDS.clear();
        at = pos; radius = r; life = ticks; age = 0; on = true;
        int[] n = {7, 7, 14, 14, 28, 28, 28};      // gajos de cada anillo
        int rings = n.length, id = 0;
        for (int k = 0; k < rings; k++) for (int i = 0; i < n[k]; i++) {
            int out = k + 1 < rings ? n[k + 1] : n[k];
            Vec3 a = knot(k, i, n[k], r, rings), b = knot(k, i + 1, n[k], r, rings);
            if (out == n[k]) {
                Vec3 c = knot(k + 1, i + 1, out, r, rings), d = knot(k + 1, i, out, r, rings);
                if (k > 0) add(id++, a, b, c, height);
                add(id++, a, c, d, height);
            } else {                                       // el anillo de fuera tiene el doble de gajos: 3 trozos
                Vec3 c = knot(k + 1, i * 2 + 2, out, r, rings), e = knot(k + 1, i * 2 + 1, out, r, rings), d = knot(k + 1, i * 2, out, r, rings);
                add(id++, a, e, d, height);
                add(id++, a, b, e, height);
                add(id++, b, c, e, height);
            }
        }
        for (int i = 0; i < 150; i++) {
            float d = r * Mth.sqrt(rnd(i, 61)), an = rnd(i, 62) * Mth.TWO_PI, s = 1 + 2 * rnd(i, 63);
            Vec3 c = new Vec3(Mth.cos(an) * d, 0, Mth.sin(an) * d);
            make(5000 + i, c, new Vector3f[]{new Vector3f(s, 0, 0), new Vector3f(-s * 0.6f, 0, s * 0.5f), new Vector3f(-s * 0.4f, 0, -s * 0.7f)}, true, height);
        }
    }

    private static Vec3 knot(int k, int i, int n, float r, int rings) {
        if (k == 0) return Vec3.ZERO;
        i = Math.floorMod(i, n);
        int key = k * 100 + i;
        float q = (k + (rnd(key, 64) - 0.5f) * 0.9f) / rings, an = (i + (rnd(key, 65) - 0.5f) * 0.85f) * Mth.TWO_PI / n;
        double d = r * Math.pow(q, 1.25);
        return new Vec3(Math.cos(an) * d, 0, Math.sin(an) * d);
    }

    private static void add(int id, Vec3 a, Vec3 b, Vec3 c, DoubleBinaryOperator height) {
        Vec3 o = a.add(b).add(c).scale(1 / 3.0);
        make(id, o, new Vector3f[]{a.subtract(o).toVector3f(), b.subtract(o).toVector3f(), c.subtract(o).toVector3f()}, false, height);
    }

    private static void make(int id, Vec3 c, Vector3f[] v, boolean small, DoubleBinaryOperator height) {
        float r = (float) c.length(), g = 0.036f + 0.022f * rnd(id, 71), vy = 0.38f + 0.3f * rnd(id, 72) * (1 - r / (radius * 1.6f));   // DPB mod 1.0.20: los trozos suben un poco con el huevo y luego caen a la isla
        double len = Math.max(1e-3, c.length()), push = 5 + 22 * rnd(id, 73), ox = c.x / len * push + (rnd(id, 74) - 0.5) * 12, oz = c.z / len * push + (rnd(id, 75) - 0.5) * 12;
        double h = height.applyAsDouble(at.x + c.x + ox, at.z + c.z + oz);
        boolean solid = !Double.isNaN(h);
        double fall = Math.max(4, at.y - (solid ? h + 0.15 : at.y - 260));
        float land = (float) ((vy + Math.sqrt(vy * vy + 2 * g * fall)) / g);
        Vector3f ax = new Vector3f(rnd(id, 76) - 0.5f, (rnd(id, 77) - 0.5f) * 0.5f, rnd(id, 78) - 0.5f);
        if (ax.lengthSquared() < 1e-3f) ax.set(1, 0, 0);
        SHARDS.add(new Shard(c, v, r, r * 0.11f + 7 * rnd(id, 79), g, vy, ox, oz, ax.normalize(), (0.05f + 0.16f * rnd(id, 80)) * (small ? 1.8f : 1),
                at.y - fall, land, TINT[(int) (rnd(id, 81) * 5.99f)], small, solid));
    }

    private static void onTick(ClientTickEvent.Post e) {
        if (!on) return;
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) { on = false; SHARDS.clear(); return; }
        if (mc.isPaused()) return;
        // cristal que se rompe donde cae cada trozo grande cerca del jugador (como mucho 2 por tick)
        Vec3 ear = mc.gameRenderer.getMainCamera().getPosition();
        int n = 0;
        for (Shard s : SHARDS) {
            if (n >= 2) break;
            float l = BREAK + s.delay + s.land;
            if (s.small || !s.solid || l < age || l >= age + 1) continue;
            double x = at.x + s.c.x + s.ox, z = at.z + s.c.z + s.oz;
            if (ear.distanceToSqr(x, s.ground, z) > 45 * 45) continue;
            mc.level.playLocalSound(x, s.ground, z, SoundEvents.GLASS_BREAK, SoundSource.HOSTILE, 1.6f, 0.7f + mc.level.random.nextFloat() * 0.8f, false);
            n++;
        }
        if (++age >= life) { on = false; SHARDS.clear(); }
    }

    private static void onRender(RenderLevelStageEvent e) {
        if (!on || e.getStage() != RenderLevelStageEvent.Stage.AFTER_PARTICLES) return;
        MultiBufferSource.BufferSource bs = VfxBuffers.get();
        var type = ClientVfx.spriteType("glow", false, true);
        float pt = e.getPartialTick().getGameTimeDeltaPartialTick(false);
        draw(bs.getBuffer(type), e.getPoseStack().last().pose(), e.getCamera().getPosition(), e.getCamera().getLeftVector(), age + pt);
        bs.endBatch(type);
        VfxBuffers.flush();
    }

    static void draw(VertexConsumer g, Matrix4f m, Vec3 cp, Vector3f left, float t) {
        Vec3 o = at.subtract(cp);
        float front = radius * 1.08f * sm(t / (BREAK - 1)), out = Mth.clamp((life - t) / 10f, 0, 1);
        // golpe: luz en el punto del choque y anillo que corre por el techo
        float hit = 1 - sm((t - BREAK) / 12f);
        if (hit > 0) {
            Intro.annulus(g, m, (float) o.x, (float) o.y, (float) o.z, front * 0.8f, front * 0.5f, 64, 0xD8F6FF, 0.13f * hit);
            Intro.annulus(g, m, (float) o.x, (float) o.y, (float) o.z, 4, 14, 32, 0xFFFFFF, 0.6f * hit);
        }
        Vector3f[] w = {new Vector3f(), new Vector3f(), new Vector3f()};
        Quaternionf q = new Quaternionf();
        Vector3f nrm = new Vector3f(), e1 = new Vector3f();
        for (int i = 0; i < SHARDS.size(); i++) {
            Shard s = SHARDS.get(i);
            float f = t - BREAK - s.delay;
            if (f >= s.land) { if (s.solid) crumbs(g, m, o, left, s, i, f - s.land, out); continue; }
            // el frente de grietas avanza mas por unas direcciones que por otras: borde roto, no un circulo
            float an = (float) Mth.atan2(s.c.z, s.c.x), reach = front * (0.72f + 0.16f * Mth.sin(an * 5 + 1) + 0.12f * Mth.sin(an * 11 + 2));
            if (f < 0 && (s.small || s.r > reach && t < BREAK)) continue;
            Vec3 p = o.add(s.c);
            float ang = 0, shake = 0;
            if (f > 0) {
                double k = 1 - Math.exp(-f / 32.0);
                k /= 1 - Math.exp(-s.land / 32.0);
                p = p.add(s.ox * k, s.vy * f - 0.5 * s.g * f * f, s.oz * k);
                ang = f * s.spin;
            } else shake = 0.25f * Mth.clamp((t - BREAK + 4) / 4f, 0, 1);   // tiembla antes de soltarse
            if (shake > 0) p = p.add(0, Mth.sin(t * 2.6f + i) * shake, 0);
            double d = p.length();
            float near = Mth.clamp(((float) d - 4) / 12f, 0, 1);               // no tapa la vista si pasa pegado a la camara
            if (near <= 0) continue;
            q.identity().rotateAxis(ang, s.axis.x, s.axis.y, s.axis.z);
            float size = s.small ? 1 : 1 - 0.4f * sm(f / 30f);               // al soltarse pierden los bordes: se separan unos de otros
            for (int j = 0; j < 3; j++) q.transform(s.v[j], w[j]).mul(size);
            w[1].sub(w[0], nrm); w[2].sub(w[0], e1);
            nrm.cross(e1).normalize();
            // destello cuando la cara refleja la luz hacia la camara
            float face = (float) Math.abs((nrm.x * p.x + nrm.y * p.y + nrm.z * p.z) / Math.max(1e-3, d));
            float glint = f > 0 ? (float) Math.pow(Mth.clamp(0.5f + 0.5f * Mth.sin(ang * 2 + i * 1.7f), 0, 1), 10) * face : 0;
            float fresh = f > 0 ? 0 : 1 - sm((reach - s.r) / 26f);           // la grieta brilla al pasar
            float a = out * near * (f > 0 ? 1 : 1 - 0.75f * sm(s.r / radius * 1.25f - 0.25f));
            float fa = a * (f > 0 ? 0.2f + 0.65f * glint : 0.03f + 0.1f * rnd(i, 97) + 0.12f * fresh);
            Vec3 fo = new Vec3(left).scale(d * 0.0045);      // caras: roja y celeste, casi blanco donde se juntan
            tri(g, m, p.add(fo), w, RED, fa * 0.8f);
            tri(g, m, p.subtract(fo), w, CYAN, fa * 0.8f);
            float lw = Math.max(0.07f, (float) d * 0.0026f), la = a * (f > 0 ? 0.6f + 0.4f * glint : 0.55f + 0.45f * fresh);
            // separacion roja / celeste: tiron al romperse y luego fija segun la distancia
            float sep = (float) d * (0.0045f + 0.008f * sm((t - BREAK + 3) / 3f) * (1 - sm((t - BREAK - 4) / 14f))) * (s.small ? 0.7f : 1);
            for (int j = 0; j < 3; j++) {
                Vector3f x = w[j], y = w[(j + 1) % 3];
                float k = 1;
                if (f <= 0) {                              // grietas: ramas que salen del golpe muy marcadas; las que las unen, finas y salteadas
                    double ex = y.x - x.x, ez = y.z - x.z, rad = Math.abs(ex * s.c.x + ez * s.c.z) / Math.max(1e-3, Math.hypot(ex, ez) * s.r);
                    k = rad > 0.86 ? 2.6f : rnd(i * 3 + j, 98) < 0.45f ? 0.15f : 0.7f;
                }
                Vec3 va = p.add(x.x, x.y, x.z), vb = p.add(y.x, y.y, y.z);
                float bw = Math.max(f > 0 ? 0.9f : 1.3f, (float) d * 0.013f) * (s.small ? 0.5f : 1) * Math.min(1.4f, Math.max(0.6f, k)), kk = Math.min(1, k);
                for (int c = 0; c < 2; c++) {
                    Vec3 of = new Vec3(left).scale((c == 0 ? 1 : -1) * sep);
                    Vec3 ra = va.add(of), rb = vb.add(of);
                    bloom(g, m, ra, rb, bw, c == 0 ? RED : CYAN, la * kk * (f > 0 ? 0.55f : 0.4f));
                    Intro.ribbon(g, m, ra, rb, lw * 1.3f * Math.max(0.7f, k), c == 0 ? RED : CYAN, la * kk);
                }
                Intro.ribbon(g, m, va, vb, lw * 0.8f * Math.max(0.7f, k), 0xFFFFFF, la * kk * 0.9f);
            }
        }
    }

    /** Anicos del trozo i: saltan al romperse contra el suelo, rebotan una vez y se apagan. */
    private static void crumbs(VertexConsumer g, Matrix4f m, Vec3 o, Vector3f left, Shard s, int i, float f, float out) {
        float end = 26 + 12 * rnd(i, 91);
        if (f >= end) return;
        Vec3 b = new Vec3(o.x + s.c.x + s.ox, o.y + s.ground - at.y, o.z + s.c.z + s.oz);
        double d = b.length();
        if (d > 130) return;
        float a = out * (1 - sm((f - end * 0.5f) / (end * 0.5f))), flash = 1 - f / 5f;
        if (!s.small && flash > 0) Intro.annulus(g, m, (float) b.x, (float) b.y + 0.1f, (float) b.z, 0.6f + f * 0.7f, 0.8f, 16, s.color, 0.7f * flash);
        Vector3f[] w = {new Vector3f(), new Vector3f(), new Vector3f()};
        Quaternionf q = new Quaternionf();
        int n = s.small ? 2 : 6;
        for (int j = 0; j < n; j++) {
            int id = i * 8 + j;
            float an = rnd(id, 92) * Mth.TWO_PI, v = 0.08f + 0.2f * rnd(id, 93), up = 0.22f + 0.28f * rnd(id, 94), gr = 0.045f, t1 = 2 * up / gr;
            float y = f < t1 ? up * f - 0.5f * gr * f * f : Math.max(0, up * 0.4f * (f - t1) - 0.5f * gr * (f - t1) * (f - t1));
            float run = (1 - (float) Math.exp(-f / 14f)) * 14 * v, sz = (s.small ? 0.16f : 0.35f + 0.6f * rnd(id, 95));
            Vec3 p = b.add(Mth.cos(an) * run, y + 0.08, Mth.sin(an) * run);
            if (p.lengthSqr() < 1) continue;
            q.identity().rotateAxis(Math.min(f, t1 * 1.6f) * (0.2f + 0.3f * rnd(id, 96)), s.axis.z, s.axis.x, s.axis.y);
            q.transform(w[0].set(sz, 0, 0)); q.transform(w[1].set(-sz * 0.7f, 0, sz * 0.6f)); q.transform(w[2].set(-sz * 0.4f, 0, -sz * 0.8f));
            tri(g, m, p, w, j % 3 == 0 ? 0xFFFFFF : s.color, a * (0.35f + 0.35f * Mth.sin(f * 0.9f + id)));
            for (int k = 0; k < 3; k++) {
                Vector3f x = w[k], z = w[(k + 1) % 3];
                Vec3 va = p.add(x.x, x.y, x.z), vb = p.add(z.x, z.y, z.z);
                for (int c = 0; c < 2; c++) {
                    Vec3 of = new Vec3(left).scale((c == 0 ? 1 : -1) * Math.max(0.05, d * 0.004));
                    if (!s.small) bloom(g, m, va.add(of), vb.add(of), 0.3f, c == 0 ? RED : CYAN, a * 0.28f);
                    Intro.ribbon(g, m, va.add(of), vb.add(of), 0.08f, c == 0 ? RED : CYAN, a * 0.8f);
                }
                Intro.ribbon(g, m, va, vb, 0.05f, 0xFFFFFF, a * 0.7f);
            }
        }
    }

    /** Halo de un borde: luz en la linea que se degrada a los lados hasta nada (2 capas: resplandor ancho y otro mas junto). */
    private static void bloom(VertexConsumer g, Matrix4f m, Vec3 a, Vec3 b, float w, int c, float al) {
        Vec3 d = b.subtract(a), n = d.cross(a.add(b).scale(0.5));
        if (n.lengthSqr() < 1e-8) return;
        n = n.normalize();
        for (int k = 0; k < 2; k++) {
            int aa = (int) (Mth.clamp(al * (k == 0 ? 0.45f : 0.8f), 0, 1) * 255);
            if (aa <= 0) continue;
            for (int s = -1; s <= 1; s += 2) {
                Vec3 o = n.scale(s * w * (k == 0 ? 1 : 0.4));
                vert(g, m, a, c, aa); vert(g, m, b, c, aa); vert(g, m, b.add(o), c, 0); vert(g, m, a.add(o), c, 0);
            }
        }
    }

    private static void vert(VertexConsumer g, Matrix4f m, Vec3 p, int c, int al) {
        g.addVertex(m, (float) p.x, (float) p.y, (float) p.z).setUv(0.5f, 0.5f).setColor(c >> 16 & 255, c >> 8 & 255, c & 255, al).setLight(ClientVfx.FULL_LIGHT);
    }

    private static void tri(VertexConsumer g, Matrix4f m, Vec3 p, Vector3f[] w, int c, float a) {
        int al = (int) (Mth.clamp(a, 0, 1) * 255);
        if (al <= 0) return;
        for (int j = 0; j < 4; j++) {
            Vector3f x = w[Math.min(j, 2)];
            g.addVertex(m, (float) p.x + x.x, (float) p.y + x.y, (float) p.z + x.z).setUv(0.5f, 0.5f).setColor(c >> 16 & 255, c >> 8 & 255, c & 255, al).setLight(ClientVfx.FULL_LIGHT);
        }
    }
}
