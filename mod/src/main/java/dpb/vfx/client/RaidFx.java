package dpb.vfx.client;

import com.mojang.blaze3d.vertex.VertexConsumer;
import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.util.Mth;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.client.event.ClientTickEvent;
import net.neoforged.neoforge.client.event.RenderLevelStageEvent;
import net.neoforged.neoforge.common.NeoForge;
import org.joml.Matrix4f;

import java.util.ArrayList;
import java.util.List;

/**
 * DPB mod 1.0.12: aparicion de los mobs de la raid sin particulas vanilla (/dpbvfx raid shot|fall|hit, desde raid/so_vfx,
 * sp_go y sp_hit): la chispa que sale del cofre de ender (1.0.13; antes de la punta del pincho) y vuela a 8 bloques por tick, el rayo que cae sobre el sitio
 * del mob (columna con nucleo blanco, halo y espiral) y el impacto (destello, ondas en el suelo y fragmentos de luz).
 * Todo se calcula con la edad, sin estado por chispa. Forzar: /function dke:force/wave_skip
 */
final class RaidFx {
    private RaidFx() {}

    static final int SHOT = 0, FALL = 1, HIT = 2;
    private static final float DROP = 4;                   // ticks que tarda el rayo en llegar al suelo (raid/sp_tick)

    /** a = salida o centro; b = llegada (shot, fall); go = ticks de viaje. */
    private static final class Fx { int kind, color, age, life, seed; Vec3 a, b; float size, go; }

    private static final List<Fx> LIST = new ArrayList<>();
    private static int seeds;

    static void init() {
        NeoForge.EVENT_BUS.addListener(RaidFx::onTick);
        NeoForge.EVENT_BUS.addListener(RaidFx::onRender);
    }

    private static float sm(float x) { return Intro.sm(x); }
    private static float rnd(int a, int b) { return (Intro.hash(a, b) >>> 8 & 0xFFFF) / 65535f; }

    static void add(int kind, Vec3 a, Vec3 b, int color, float size) {
        if (LIST.size() > 120) return;
        Fx f = new Fx();
        f.kind = kind; f.a = a; f.b = b; f.color = color; f.size = size; f.seed = ++seeds * 131;
        // mismos ticks que raid/so_mv: 8 bloques por tick hasta quedar a 8,5 (20 como mucho)
        f.go = kind == SHOT ? Mth.clamp(Mth.ceil((a.distanceTo(b) - 8.5) / 8) + 1, 1, 20) : DROP;
        f.life = kind == SHOT ? (int) f.go + 9 : kind == FALL ? 18 : 26;
        LIST.add(f);
    }

    private static void onTick(ClientTickEvent.Post e) {
        if (LIST.isEmpty()) return;
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) { LIST.clear(); return; }
        if (!mc.isPaused()) LIST.removeIf(f -> ++f.age >= f.life);
    }

    private static void onRender(RenderLevelStageEvent e) {
        if (LIST.isEmpty() || e.getStage() != RenderLevelStageEvent.Stage.AFTER_PARTICLES) return;
        MultiBufferSource.BufferSource bs = VfxBuffers.get();
        var type = ClientVfx.spriteType("glow", false, true);
        draw(bs.getBuffer(type), e.getPoseStack().last().pose(), e.getCamera().getPosition(), e.getCamera().getLeftVector(), e.getCamera().getUpVector(),
                e.getPartialTick().getGameTimeDeltaPartialTick(false));
        bs.endBatch(type);
        VfxBuffers.flush();
    }

    static void draw(VertexConsumer g, Matrix4f m, Vec3 cp, org.joml.Vector3f l, org.joml.Vector3f u, float pt) {
        for (Fx f : LIST) {
            float t = f.age + pt;
            Vec3 a = f.a.subtract(cp), b = f.b.subtract(cp);
            switch (f.kind) {
                case SHOT -> shot(g, m, l, u, f, a, b, t);
                case FALL -> fall(g, m, l, u, f, a, b, t);
                default -> hit(g, m, l, u, f, a, t);
            }
        }
    }

    private static int pale(int c) { return IntroFx.mix(c, 0xFFFFFF, 0.6f); }

    private static void shot(VertexConsumer g, Matrix4f m, org.joml.Vector3f l, org.joml.Vector3f u, Fx f, Vec3 a, Vec3 b, float t) {
        float q = Math.min(1, t / f.go), out = 1 - sm((t - f.go) / 8f), fl = 1 - t / 6f;
        if (fl > 0) {                                      // destello de salida en la boca del cofre
            Intro.Plane p = new Intro.Plane(g, m, a, l, u);
            p.sprite(0, 0, 8 * (1.2f - fl * 0.4f), 0, 1, f.color, 0.8f * fl);
            p.sprite(0, 0, 3.5f * fl, 0, 1, 0xFFFFFF, fl);
            Intro.annulus(g, m, (float) a.x, (float) a.y - 0.6f, (float) a.z, 0.5f + t * 0.7f, 0.9f, 24, f.color, 0.9f * fl);
        }
        Vec3 d = b.subtract(a);
        double len = Math.max(1e-3, d.length());
        Vec3 n = d.scale(1 / len), s1 = Math.abs(n.y) > 0.95 ? new Vec3(1, 0, 0) : n.cross(new Vec3(0, 1, 0)).normalize(), s2 = n.cross(s1);
        // estela: se queda por el camino y se apaga desde la salida; dos hilos dan vueltas a su alrededor
        int seg = 16;
        double head = q * len, tail = Math.max(0, head - 46) + sm((t - f.go) / 8f) * 30;
        Vec3 prev = null, pa = null, pb = null;
        for (int i = 0; i <= seg && tail < head; i++) {
            float k = i / (float) seg;
            double at = Mth.lerp(k, tail, head);
            float an = (float) at * 0.55f - t * 0.5f, r = 0.55f * (1 - k * 0.6f);
            Vec3 x = a.add(n.scale(at)), o = s1.scale(Mth.cos(an) * r).add(s2.scale(Mth.sin(an) * r));
            if (prev != null) {
                Intro.ribbon(g, m, prev, x, 1.9f * k, f.color, 0.55f * k * out);
                Intro.ribbon(g, m, prev, x, 0.5f * k, 0xFFFFFF, 0.95f * k * out);
                Intro.ribbon(g, m, pa, x.add(o), 0.22f, pale(f.color), 0.8f * k * out);
                Intro.ribbon(g, m, pb, x.subtract(o), 0.22f, f.color, 0.9f * k * out);
            }
            prev = x; pa = x.add(o); pb = x.subtract(o);
        }
        if (q < 1) {
            Intro.Plane p = new Intro.Plane(g, m, a.add(n.scale(head)), l, u);
            float tw = 1 + 0.2f * Mth.sin(t * 2.4f);
            p.sprite(0, 0, 4.6f * tw, 0, 1, f.color, 0.9f);
            p.sprite(0, 0, 1.9f * tw, 0, 1, 0xFFFFFF, 1);
            p.line(-2.6f * tw, 0, 2.6f * tw, 0, 0.3f, 0xFFFFFF, 0.8f);
            p.line(0, -2.6f * tw, 0, 2.6f * tw, 0.3f, 0xFFFFFF, 0.8f);
        }
    }

    private static void fall(VertexConsumer g, Matrix4f m, org.joml.Vector3f l, org.joml.Vector3f u, Fx f, Vec3 a, Vec3 b, float t) {
        float q = Math.min(1, t / f.go), after = sm((t - f.go) / (f.life - f.go)), out = 1 - after;
        double h = a.y - b.y, y = a.y - h * q;
        Vec3 top = a, end = new Vec3(a.x, y, a.z);
        float w = f.size * (1 + 0.5f * (1 - sm((t - f.go) / 3f)) * (q >= 1 ? 1 : 0)) * (0.35f + 0.65f * out);   // se ensancha al tocar el suelo y luego se afila
        // columna: rectangulos de ancho fijo, halo, cuerpo y nucleo
        Intro.ribbon(g, m, top, end, 4.6f * w, f.color, 0.4f * out);
        Intro.ribbon(g, m, top, end, 2.1f * w, f.color, 0.95f * out);
        Intro.ribbon(g, m, top, end, 0.95f * w, 0xFFFFFF, out);
        // dos hilos en espiral que bajan con el
        int seg = 26;
        for (int s = 0; s < 2; s++) {
            Vec3 prev = null;
            for (int i = 0; i <= seg; i++) {
                double yy = h * i / seg;
                if (yy > h * q) break;
                float an = (float) yy * 0.75f - t * 0.7f + s * Mth.PI, r = (1.15f + 0.8f * after) * f.size;
                Vec3 x = new Vec3(a.x + Mth.cos(an) * r, a.y - yy, a.z + Mth.sin(an) * r);
                if (prev != null) Intro.ribbon(g, m, prev, x, 0.26f, s == 0 ? pale(f.color) : f.color, 0.9f * out);
                prev = x;
            }
        }
        for (int i = 0; i < 26; i++) {                     // chispas que se desprenden y suben
            float born = rnd(f.seed + i, 1) * f.go * 1.5f, g1 = t - born, lf = 6 + 7 * rnd(f.seed + i, 2);
            if (g1 <= 0 || g1 > lf) continue;
            float an = rnd(f.seed + i, 3) * Mth.TWO_PI, r = 0.5f + g1 * (0.08f + 0.16f * rnd(f.seed + i, 4)), al = 1 - g1 / lf;
            Vec3 x = new Vec3(a.x + Mth.cos(an) * r, a.y - h * Math.min(1, born / f.go) * rnd(f.seed + i, 5) + g1 * 0.22, a.z + Mth.sin(an) * r);
            Intro.ribbon(g, m, x, x.add(Mth.cos(an) * 0.12, 0.9 * al, Mth.sin(an) * 0.12), 0.2f, i % 3 == 0 ? 0xFFFFFF : pale(f.color), al);
        }
        Intro.Plane p = new Intro.Plane(g, m, a, l, u);    // donde nace
        float fl = 1 - sm(t / 9f);
        p.sprite(0, 0, 4 + 6 * fl, 0, 1, f.color, 0.9f * out * (0.4f + 0.6f * fl));
        p.sprite(0, 0, 1.6f + 3 * fl, 0, 1, 0xFFFFFF, out * (0.3f + 0.7f * fl));
        if (q < 1) {                                       // punta que cae
            p = new Intro.Plane(g, m, end, l, u);
            p.sprite(0, 0, 6, 0, 1, f.color, 0.95f);
            p.sprite(0, 0, 2.8f, 0, 1, 0xFFFFFF, 1);
        }
    }

    private static void hit(VertexConsumer g, Matrix4f m, org.joml.Vector3f l, org.joml.Vector3f u, Fx f, Vec3 a, float t) {
        float s = f.size, fl = 1 - sm(t / 7f);
        Intro.Plane p = new Intro.Plane(g, m, a.add(0, 0.6, 0), l, u);
        if (fl > 0) {
            p.sprite(0, 0, (6 + 5 * (1 - fl)) * s, 0, 1, f.color, fl);
            p.sprite(0, 0, 4.2f * s * fl, 0, 1, 0xFFFFFF, fl);
        }
        for (int k = 0; k < 2; k++) {                      // dos ondas a ras de suelo
            float q = (t - k * 3) / (13f + k * 5);
            if (q <= 0 || q >= 1) continue;
            float r = (0.5f + (5.2f - k * 1.6f) * (1 - (1 - q) * (1 - q))) * s;
            Intro.annulus(g, m, (float) a.x, (float) a.y + 0.12f + k * 0.03f, (float) a.z, r, 1.5f * s * (1 - q * 0.5f), 40, f.color, 1 - q);
            Intro.annulus(g, m, (float) a.x, (float) a.y + 0.16f + k * 0.03f, (float) a.z, r, 0.4f * s, 40, 0xFFFFFF, 0.8f * (1 - q));
        }
        Intro.annulus(g, m, (float) a.x, (float) a.y + 0.1f, (float) a.z, 1.1f * s, 2.2f * s, 32, f.color, 0.8f * (1 - sm(t / f.life)));
        for (int i = 0; i < 22; i++) {                     // fragmentos de luz: salen del suelo, caen y dan un bote
            int id = f.seed + i;
            float an = (i + rnd(id, 11)) / 22f * Mth.TWO_PI, v = (0.13f + 0.2f * rnd(id, 12)) * s, vy = 0.3f + 0.4f * rnd(id, 13), lf = 13 + 12 * rnd(id, 14);
            if (t >= lf) continue;
            Vec3 x = frag(a, an, v, vy, t), y = frag(a, an, v, vy, Math.max(0, t - 1.3f));
            float al = 1 - sm((t / lf - 0.5f) / 0.5f);
            Intro.ribbon(g, m, y, x, 0.55f, f.color, 0.6f * al);
            Intro.ribbon(g, m, y, x, 0.2f, i % 3 == 0 ? pale(f.color) : 0xFFFFFF, al);
        }
        for (int i = 0; i < 9; i++) {                      // agujas de luz que brotan alrededor
            int id = f.seed + i;
            float an = (i + rnd(id, 21)) / 9f * Mth.TWO_PI, r = (0.7f + 1.1f * rnd(id, 22)) * s, hh = (1.6f + 2.2f * rnd(id, 23)) * sm(t / 3f) * (1 - sm((t - 4) / 9f));
            if (hh <= 0.02f) continue;
            Vec3 x = a.add(Mth.cos(an) * r, 0.05, Mth.sin(an) * r);
            Intro.ribbon(g, m, x, x.add(Mth.cos(an) * hh * 0.3, hh, Mth.sin(an) * hh * 0.3), 0.4f, f.color, 0.9f);
            Intro.ribbon(g, m, x, x.add(Mth.cos(an) * hh * 0.3, hh, Mth.sin(an) * hh * 0.3), 0.13f, 0xFFFFFF, 0.9f);
        }
    }

    private static Vec3 frag(Vec3 a, float an, float v, float vy, float t) {
        final float gr = 0.06f;
        float t1 = 2 * vy / gr, y = t < t1 ? vy * t - 0.5f * gr * t * t : Math.max(0, vy * 0.35f * (t - t1) - 0.5f * gr * (t - t1) * (t - t1));
        float run = v * 11 * (1 - (float) Math.exp(-t / 11f));
        return a.add(Mth.cos(an) * (0.4 + run), 0.12 + y, Mth.sin(an) * (0.4 + run));
    }
}
