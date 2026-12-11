package dpb.vfx.client;

import com.mojang.blaze3d.vertex.VertexConsumer;
import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.util.Mth;
import net.minecraft.world.level.levelgen.Heightmap;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.client.event.ClientTickEvent;
import net.neoforged.neoforge.client.event.RenderLevelStageEvent;
import net.neoforged.neoforge.common.NeoForge;
import org.joml.Matrix4f;
import org.joml.Vector3f;

import java.util.ArrayList;
import java.util.List;
import java.util.function.DoubleBinaryOperator;

/**
 * DPB mod 1.0.13: impacto hacia abajo de la onda expansiva de la invocacion (explosion del huevo, si/sw): chorros de luz en
 * cono desde el centro, una lluvia de fragmentos que suelta el frente de la onda al pasar y 3 anillos de choque que bajan
 * abriendose. Al llegar a la isla cada uno estalla contra el suelo (destello, onda y esquirlas). Solo visual. Todo sale de
 * la edad, sin estado por fragmento. Forzar: /function dke:force/summon_intro
 */
final class ShockFall {
    private ShockFall() {}

    /** a -> b: caida (respecto al mundo); born = tick en que sale; fall = ticks que tarda; solid = toca suelo. */
    private record Drop(Vec3 a, Vec3 b, float born, float fall, float w, float len, int color, boolean solid) {}

    private static final int[] COL = {0xFFF8E8, 0xFF50F5, 0x5CF0EA, 0xFFEE70, 0xFF5CE8, 0xB04CFF};
    private static final List<Drop> DROPS = new ArrayList<>();
    private static final int LIFE = 78;
    private static Vec3 at;
    private static double floor;
    private static int age = LIFE;

    static void init() {
        NeoForge.EVENT_BUS.addListener((ClientTickEvent.Post e) -> {
            if (age >= LIFE) return;
            Minecraft mc = Minecraft.getInstance();
            if (mc.level == null) age = LIFE; else if (!mc.isPaused()) age++;
            if (age >= LIFE) DROPS.clear();
        });
        NeoForge.EVENT_BUS.addListener(ShockFall::onRender);
    }

    private static float sm(float x) { return Intro.sm(x); }
    private static float rnd(int a, int b) { return (Intro.hash(a, b) >>> 8 & 0xFFFF) / 65535f; }

    static void start(Vec3 pos) {
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) return;
        int min = mc.level.getMinBuildHeight();
        build(pos, (x, z) -> {
            int h = mc.level.getHeight(Heightmap.Types.MOTION_BLOCKING, Mth.floor(x), Mth.floor(z));
            return h <= min + 1 ? Double.NaN : h;
        });
    }

    static void build(Vec3 pos, DoubleBinaryOperator height) {
        DROPS.clear();
        at = pos; age = 0;
        double h0 = height.applyAsDouble(pos.x + 12, pos.z + 12);
        floor = Double.isNaN(h0) ? 64 : h0;
        for (int i = 0; i < 46; i++) {                     // cono central: gruesos y rapidos
            float an = rnd(i, 1) * Mth.TWO_PI, r = 70 * Mth.sqrt(rnd(i, 2));
            drop(i, pos, an, 2, r, 4 * rnd(i, 3), 13 + 7 * rnd(i, 4), 1.5f + 1.1f * rnd(i, 5), 34, height);
        }
        for (int i = 100; i < 290; i++) {                  // lluvia del frente: sale cuando la onda pasa por encima
            float an = rnd(i, 1) * Mth.TWO_PI, r = 14 + 130 * Mth.sqrt(rnd(i, 2));
            drop(i, pos, an, r, r * (1.02f + 0.14f * rnd(i, 6)), 1 + r / 26f + 9 * rnd(i, 3) * rnd(i, 7), 17 + 16 * rnd(i, 4), 0.6f + 0.8f * rnd(i, 5), 20, height);
        }
    }

    private static void drop(int id, Vec3 c, float an, float r0, float r1, float born, float fall, float w, float len, DoubleBinaryOperator height) {
        double x = c.x + Mth.cos(an) * r1, z = c.z + Mth.sin(an) * r1, h = height.applyAsDouble(x, z);
        boolean solid = !Double.isNaN(h);
        DROPS.add(new Drop(new Vec3(c.x + Mth.cos(an) * r0, c.y, c.z + Mth.sin(an) * r0), new Vec3(x, solid ? h : floor - 30, z), born, fall, w, len, COL[id % COL.length], solid));
    }

    private static void onRender(RenderLevelStageEvent e) {
        if (age >= LIFE || e.getStage() != RenderLevelStageEvent.Stage.AFTER_PARTICLES) return;
        MultiBufferSource.BufferSource bs = VfxBuffers.get();
        var type = ClientVfx.spriteType("glow", false, true);
        draw(bs.getBuffer(type), e.getPoseStack().last().pose(), e.getCamera().getPosition(), e.getCamera().getLeftVector(), e.getCamera().getUpVector(),
                age + e.getPartialTick().getGameTimeDeltaPartialTick(false));
        bs.endBatch(type);
        VfxBuffers.flush();
    }

    /** Parte del camino recorrida: sale lanzado y acelera. */
    private static float ease(float q) { return q * (0.6f + 0.4f * q); }

    static void draw(VertexConsumer g, Matrix4f m, Vec3 cp, Vector3f l, Vector3f u, float t) {
        Vec3 o = at.subtract(cp);
        double h = at.y - floor;
        for (int k = 0; k < 3; k++) {                      // anillos de choque que bajan abriendose y golpean el suelo
            float q = (t - k * 4) / 17f;
            if (q <= 0) continue;
            int c = COL[1 + k];
            if (q < 1) {
                float r = 8 + (46 + 14 * k) * q, y = (float) (o.y - h * ease(q)), a = 0.75f * sm(q * 5);
                Intro.annulus(g, m, (float) o.x, y, (float) o.z, r, 9, 96, c, 0.45f * a);
                Intro.annulus(g, m, (float) o.x, y, (float) o.z, r, 2, 96, 0xFFFFFF, a);
            } else {
                float w = (t - k * 4 - 17) / 18f;
                if (w >= 1) continue;
                float r = 54 + 14 * k + 60 * (1 - (1 - w) * (1 - w));
                Intro.annulus(g, m, (float) o.x, (float) (floor + 1.2 - cp.y), (float) o.z, r, 7 * (1 - w * 0.6f), 120, c, 0.6f * (1 - w));
                Intro.annulus(g, m, (float) o.x, (float) (floor + 1.3 - cp.y), (float) o.z, r, 1.4f, 120, 0xFFFFFF, 0.7f * (1 - w));
            }
        }
        for (int i = 0; i < DROPS.size(); i++) {
            Drop d = DROPS.get(i);
            float b = t - d.born;
            if (b <= 0) continue;
            float q = b / d.fall;
            Vec3 a = d.a.subtract(cp), e = d.b.subtract(cp);
            double way = Math.max(1, d.a.distanceTo(d.b));
            if (q < 1 || ease(q) - d.len / way < 1) {      // la cola entra detras de la punta
                double p1 = Math.min(1, ease(q)), p0 = Math.max(0, ease(q) - d.len / way);
                float al = Math.min(1, b / 2f) * (d.solid ? 1 : 1 - sm((q - 0.6f) / 0.4f));
                Vec3 head = a.lerp(e, p1), prev = a.lerp(e, p0);
                for (int j = 1; j <= 4 && p0 < 1; j++) {   // se afila y se apaga hacia la cola
                    Vec3 x = a.lerp(e, Mth.lerp(j / 4.0, p0, p1));
                    float f = j / 4f;
                    Intro.ribbon(g, m, prev, x, d.w * 3.2f * f, d.color, 0.35f * f * al);
                    Intro.ribbon(g, m, prev, x, d.w * f, d.color, 0.9f * f * al);
                    Intro.ribbon(g, m, prev, x, d.w * 0.4f * f, 0xFFFFFF, f * al);
                    prev = x;
                }
                if (q < 1) {
                    Intro.Plane p = new Intro.Plane(g, m, head, l, u);
                    p.sprite(0, 0, d.w * 3.4f, 0, 1, d.color, 0.8f * al);
                    p.sprite(0, 0, d.w * 1.4f, 0, 1, 0xFFFFFF, al);
                }
            }
            if (d.solid && q >= 1) splash(g, m, l, u, d, i, e, b - d.fall);
        }
    }

    private static void splash(VertexConsumer g, Matrix4f m, Vector3f l, Vector3f u, Drop d, int id, Vec3 c, float t) {
        if (t >= 16) return;
        float s = 1.2f + d.w * 1.5f, f = 1 - sm(t / 8f), q = t / 14f;
        Intro.Plane p = new Intro.Plane(g, m, c.add(0, 0.8, 0), l, u);
        if (f > 0) {
            p.sprite(0, 0, 4.5f * s * (0.6f + 0.4f * f), 0, 1, d.color, f);
            p.sprite(0, 0, 2 * s * f, 0, 1, 0xFFFFFF, f);
        }
        if (q < 1) {
            float r = (0.5f + 4 * (1 - (1 - q) * (1 - q))) * s;
            Intro.annulus(g, m, (float) c.x, (float) c.y + 0.15f, (float) c.z, r, 1.3f * s * (1 - q), 28, d.color, 1 - q);
            Intro.annulus(g, m, (float) c.x, (float) c.y + 0.18f, (float) c.z, r, 0.35f * s, 28, 0xFFFFFF, 0.8f * (1 - q));
        }
        for (int k = 0; k < 6; k++) {                      // esquirlas que rebotan
            float an = (k + rnd(id, 20 + k)) * Mth.TWO_PI / 6, v = (0.28f + 0.3f * rnd(id, 30 + k)) * s, vy = (0.35f + 0.4f * rnd(id, 40 + k)) * s, t0 = Math.max(0, t - 1.4f), al = 1 - sm(t / 16f);
            Vec3 a = c.add(Mth.cos(an) * v * t0, 0.2 + Math.max(0, vy * t0 - 0.045 * t0 * t0), Mth.sin(an) * v * t0), b = c.add(Mth.cos(an) * v * t, 0.2 + Math.max(0, vy * t - 0.045 * t * t), Mth.sin(an) * v * t);
            Intro.ribbon(g, m, a, b, 0.5f, d.color, 0.7f * al);
            Intro.ribbon(g, m, a, b, 0.17f, 0xFFFFFF, al);
        }
    }
}
