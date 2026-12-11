package dpb.vfx.client;

import com.mojang.blaze3d.vertex.VertexConsumer;
import dpb.vfx.VfxPayload;
import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.util.Mth;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.client.event.ClientTickEvent;
import net.neoforged.neoforge.client.event.RenderLevelStageEvent;
import net.neoforged.neoforge.common.NeoForge;
import org.joml.Matrix4f;
import org.joml.Vector3f;

import java.util.ArrayList;
import java.util.List;

/**
 * DPB mod 1.0.15: efectos de combate sin particulas vanilla (VfxPayload.BATTLEFX, count = efecto). Se dibujan con la edad, sin
 * estado por chispa.
 *   0 FLARE: llamarada de una grieta: a = salida, b = llegada, size = alto, life = ticks de viaje (0 = vertical).
 */
final class BattleFx {
    static final int FLARE = 0;

    static final class Fx { int kind, color, age, life, seed; Vec3 a, b; float size, go; }

    private static final List<Fx> LIST = new ArrayList<>();
    private static int seeds;

    private BattleFx() {}

    static void init() {
        NeoForge.EVENT_BUS.addListener(BattleFx::onTick);
        NeoForge.EVENT_BUS.addListener(BattleFx::onRender);
    }

    static void add(VfxPayload p) {
        if (LIST.size() > 160) return;
        Fx f = new Fx();
        f.kind = p.count(); f.color = p.color(); f.size = p.size(); f.seed = ++seeds * 131;
        f.a = new Vec3(p.x(), p.y(), p.z()); f.b = new Vec3(p.x2(), p.y2(), p.z2());
        f.go = p.life();
        f.life = f.kind == FLARE ? (f.go > 0 ? (int) f.go + 40 : 56) : p.life();
        LIST.add(f);
    }

    static float sm(float x) { return Intro.sm(x); }
    static float rnd(int a, int b) { return (Intro.hash(a, b) >>> 8 & 0xFFFF) / 65535f; }

    private static void onTick(ClientTickEvent.Post e) {
        if (LIST.isEmpty()) return;
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) { LIST.clear(); return; }
        if (!mc.isPaused()) LIST.removeIf(f -> ++f.age >= f.life);
    }

    private static void onRender(RenderLevelStageEvent e) {
        if (LIST.isEmpty() || e.getStage() != RenderLevelStageEvent.Stage.AFTER_PARTICLES) return;
        MultiBufferSource.BufferSource bs = VfxBuffers.get();
        Matrix4f m = e.getPoseStack().last().pose();
        Vec3 cp = e.getCamera().getPosition();
        Vector3f l = e.getCamera().getLeftVector(), u = e.getCamera().getUpVector();
        float pt = e.getPartialTick().getGameTimeDeltaPartialTick(false);
        for (Fx f : LIST) {
            float t = f.age + pt;
            Vec3 a = f.a.subtract(cp), b = f.b.subtract(cp);
            if (f.kind == FLARE) flare(bs, m, l, u, f, a, b, t);
        }
        VfxBuffers.flush();
    }

    // ============================================================================================ llamaradas de las grietas

    private static final int[] FIRE = {0xFFFFFF, 0xFFC8FF, 0xE070FF, 0xA030FF, 0x5A12B0};

    /** Color de una llama segun lo quemada que esta (0 recien salida, 1 apagandose). */
    static int fire(float k) {
        float x = Mth.clamp(k, 0f, 0.999f) * (FIRE.length - 1);
        int i = (int) x;
        return IntroFx.mix(FIRE[i], FIRE[i + 1], x - i);
    }

    /** Cuadrado de fuego de cara a la camara con su halo. */
    private static void ember(VertexConsumer px, VertexConsumer g, Matrix4f m, Vector3f l, Vector3f u, Vec3 p, float s, float k, float al) {
        int c = fire(k);
        new Intro.Plane(g, m, p, l, u).sprite(0, 0, s * 3.4f, 0, 1, c, 0.30f * al);
        new Intro.Plane(px, m, p, l, u).sprite(0, 0, s, 0, 1, c, al);
    }

    private static void flare(MultiBufferSource.BufferSource bs, Matrix4f m, Vector3f l, Vector3f u, Fx f, Vec3 a, Vec3 b, float t) {
        VertexConsumer g = bs.getBuffer(ClientVfx.spriteType("glow", false, true)), px = bs.getBuffer(ClientVfx.spriteType("px", false, false));
        boolean up = f.go <= 0;
        // erupcion en la boca: resplandor sobre la grieta y gotas que saltan y vuelven a caer
        burst(px, g, m, l, u, f.seed, a, t, up ? 1.5f : 1f);
        if (up) {
            float emit = 30, pw = sm(t / 5f) * (1 - sm((t - emit) / 10f));
            Intro.ribbon(g, m, a, a.add(0, f.size * 0.85 * pw, 0), 3.6f * pw, f.color, 0.45f * pw);
            Intro.ribbon(g, m, a, a.add(0, f.size * 0.6 * pw, 0), 1.3f * pw, 0xFFD8FF, 0.7f * pw);
            for (int i = 0; i < 150; i++) {
                int id = f.seed + i;
                float born = rnd(id, 1) * emit, lf = 12 + 12 * rnd(id, 2), q = (t - born) / lf;
                if (q <= 0 || q >= 1) continue;
                double y = f.size * (0.55 + 0.6 * rnd(id, 3)) * (1 - (1 - q) * (1 - q));
                float an = rnd(id, 4) * Mth.TWO_PI + t * 0.12f, r = (0.25f + 0.55f * rnd(id, 5)) * (1 - 0.35f * q) + 0.5f * q * q;
                ember(px, g, m, l, u, a.add(Mth.cos(an) * r, y, Mth.sin(an) * r), (0.62f - 0.45f * q) * (0.7f + 0.6f * rnd(id, 6)), q, Math.min(1, (1 - q) * 2.2f));
            }
            return;
        }
        // arco: chorro de fuego que viaja de a a b; cada llama nace donde va la cabeza, sigue un poco y se queda flotando
        float head = t / f.go;
        for (int i = 0; i < 190; i++) {
            int id = f.seed + i;
            float at = i / 190f, age = t - at * f.go, lf = 9 + 13 * rnd(id, 2), q = age / lf;
            if (q <= 0 || q >= 1) continue;
            Vec3 p = arc(a, b, f.size, Math.min(1, at + 0.05f * sm(q * 2)));
            float sp = 0.15f + 0.75f * q;
            p = p.add((rnd(id, 3) - 0.5) * 2 * sp, (rnd(id, 4) - 0.5) * sp - q * q * 0.9, (rnd(id, 5) - 0.5) * 2 * sp);
            ember(px, g, m, l, u, p, (0.75f - 0.55f * q) * (0.7f + 0.6f * rnd(id, 6)), q, Math.min(1, (1 - q) * 2));
        }
        if (head < 1) {
            Vec3 h = arc(a, b, f.size, head);
            Intro.Plane p = new Intro.Plane(g, m, h, l, u);
            p.sprite(0, 0, 4.4f, 0, 1, f.color, 0.8f);
            p.sprite(0, 0, 1.8f, 0, 1, 0xFFFFFF, 0.95f);
        } else burst(px, g, m, l, u, f.seed + 777, b, t - f.go, 1.25f);
    }

    /** Punto de la parabola de a a b que sube h por encima de la linea recta. */
    private static Vec3 arc(Vec3 a, Vec3 b, float h, float k) {
        return a.lerp(b, k).add(0, 4 * h * k * (1 - k), 0);
    }

    private static void burst(VertexConsumer px, VertexConsumer g, Matrix4f m, Vector3f l, Vector3f u, int seed, Vec3 a, float t, float s) {
        if (t < 0 || t > 34) return;
        float fl = 1 - sm(t / 12f);
        Intro.annulus(g, m, (float) a.x, (float) a.y + 0.08f, (float) a.z, 0.6f + 2.6f * s * sm(t / 14f), 1.2f, 28, 0xC050FF, 0.8f * (1 - sm(t / 16f)));
        Intro.Plane p = new Intro.Plane(g, m, a.add(0, 0.5, 0), l, u);
        p.sprite(0, 0, 5.5f * s * (1.1f - 0.4f * fl), 0, 1, 0xB04CFF, 0.8f * fl);
        p.sprite(0, 0, 2.4f * s * fl, 0, 1, 0xFFFFFF, fl);
        for (int i = 0; i < 34; i++) {
            int id = seed + i * 7;
            float lf = 14 + 18 * rnd(id, 11);
            if (t >= lf) continue;
            float an = rnd(id, 12) * Mth.TWO_PI, v = (0.05f + 0.16f * rnd(id, 13)) * s, vy = (0.28f + 0.35f * rnd(id, 14)) * s, q = t / lf;
            double y = vy * t - 0.022 * t * t;
            if (y < -0.3) continue;
            ember(px, g, m, l, u, a.add(Mth.cos(an) * v * t, y, Mth.sin(an) * v * t), 0.42f * (1 - 0.6f * q), q * 0.9f, Math.min(1, (1 - q) * 2));
        }
    }
}
