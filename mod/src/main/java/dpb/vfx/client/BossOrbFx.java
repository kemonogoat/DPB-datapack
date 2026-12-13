package dpb.vfx.client;

import com.mojang.blaze3d.vertex.VertexConsumer;
import dpb.vfx.VfxPayload;
import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.util.Mth;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.client.event.ClientTickEvent;
import net.neoforged.neoforge.client.event.RenderLevelStageEvent;
import org.joml.Matrix4f;
import org.joml.Vector3f;

import java.util.ArrayList;
import java.util.List;

/**
 * DPB mod 1.0.34: orbe del jefe de las oleadas 5 y 7 (servidor: dpb.island.BossOrb). Un punto del color del jefe que el cofre
 * deja caer encima del pincho; las almas de los mobs muertos vuelan hasta el (curva con estela) y lo hacen crecer y brillar;
 * antes de soltar al jefe late cada vez mas rapido. DPB mod 1.0.42: 1,8 veces mas grande; antes de estallar baja del pincho al
 * suelo (land). Ejecutor: cliente. Forzar: /dpb skip wave hasta la 5 o la 7.
 */
public final class BossOrbFx {
    private BossOrbFx() {}

    private static final int DROP = 22, SOUL = 34;
    private static boolean on;
    private static Vec3 at = Vec3.ZERO, from = Vec3.ZERO, land = null;
    private static int color, age, quiet, drop = DROP, crit = -1;
    private static float fill, shown, shownO, bump;
    private static final List<Soul> SOULS = new ArrayList<>();

    private static final class Soul { Vec3 a; Vec3 side; int age, seed; }

    static void init() {
        ClientHub.tick(BossOrbFx::onTick);
        ClientHub.render(BossOrbFx::onRender);
    }

    private static float rnd(int a, int b) { return (Intro.hash(a, b) >>> 8 & 0xFFFF) / 65535f; }

    // DPB mod 1.0.34: paquete del servidor (life = modo: 0 fuera, 1 caida desde el cofre, 2 estado, 3 alma, 4 a punto de estallar)
    static void handle(VfxPayload p) {
        int mode = p.life();
        if (mode == 0) { on = false; SOULS.clear(); land = null; return; }
        at = new Vec3(p.x(), p.y(), p.z());
        color = p.color();
        fill = p.size();
        quiet = 0;
        if (!on) { on = true; age = 0; shown = shownO = 0; crit = -1; drop = mode == 1 ? 0 : DROP; from = new Vec3(p.x2(), p.y2(), p.z2()); }
        if (mode == 1) { drop = 0; from = new Vec3(p.x2(), p.y2(), p.z2()); }
        if (mode == 3) {
            Soul s = new Soul();
            s.a = new Vec3(p.x2(), p.y2(), p.z2());
            s.seed = (int) (Math.random() * 1e6);
            Vec3 d = at.subtract(s.a);
            Vec3 sd = d.cross(new Vec3(0, 1, 0));
            s.side = sd.lengthSqr() < 1e-4 ? new Vec3(1, 0, 0) : sd.normalize().scale((rnd(s.seed, 1) - 0.5) * 0.6 * d.length());
            SOULS.add(s);
            for (int i = 0; i < 10; i++) {                 // se suelta del cuerpo
                ClientVfx.P q = ClientVfx.add(8, s.a.x, s.a.y, s.a.z, i % 3 == 0 ? 0xFFFFFF : color, 0.15f + (float) Math.random() * 0.1f, 14 + (int) (Math.random() * 10));
                q.vx = (Math.random() - 0.5) * 0.2; q.vy = Math.random() * 0.2; q.vz = (Math.random() - 0.5) * 0.2; q.drag = 0.88f; q.round = true;
            }
        }
        if (mode == 4) { crit = 0; land = p.x2() == 0 && p.z2() == 0 ? null : new Vec3(p.x2(), p.y2() + 1.6, p.z2()); }   // DPB mod 1.0.42: baja al suelo
    }

    private static void onTick(ClientTickEvent.Post e) {
        if (!on) return;
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) { on = false; SOULS.clear(); return; }
        if (mc.isPaused()) return;
        if (++quiet > 60) { on = false; SOULS.clear(); return; }
        age++;
        if (drop < DROP) drop++;
        if (crit >= 0) crit++;
        shownO = shown;
        shown += (fill - shown) * 0.08f;
        bump *= 0.85f;
        SOULS.removeIf(s -> {
            if (++s.age < SOUL) return false;
            bump = 1;                                      // llega: destello
            for (int i = 0; i < 8; i++) {
                ClientVfx.P q = ClientVfx.add(8, at.x, at.y, at.z, 0xFFFFFF, 0.12f, 10 + (int) (Math.random() * 8));
                double an = Math.random() * Math.PI * 2;
                q.vx = Math.cos(an) * 0.18; q.vy = (Math.random() - 0.5) * 0.2; q.vz = Math.sin(an) * 0.18; q.drag = 0.85f; q.round = true;
            }
            return true;
        });
    }

    // posicion del alma: sube y entra en curva
    private static Vec3 soulAt(Soul s, float t) {
        float q = Mth.clamp(t / SOUL, 0, 1), k = q * q * (3 - 2 * q);
        Vec3 c = s.a.lerp(at, 0.5).add(0, 4 + 3 * rnd(s.seed, 2), 0).add(s.side);
        Vec3 p0 = s.a.lerp(c, k), p1 = c.lerp(at, k);
        return p0.lerp(p1, k);
    }

    private static void onRender(RenderLevelStageEvent e) {
        if (!on || e.getStage() != RenderLevelStageEvent.Stage.AFTER_PARTICLES || Minecraft.getInstance().level == null) return;
        MultiBufferSource.BufferSource bs = VfxBuffers.get();
        Matrix4f m = e.getPoseStack().last().pose();
        Vec3 cp = e.getCamera().getPosition();
        Vector3f l = e.getCamera().getLeftVector(), u = e.getCamera().getUpVector();
        float pt = e.getPartialTick().getGameTimeDeltaPartialTick(false), t = age + pt;
        VertexConsumer g = bs.getBuffer(ClientVfx.spriteType("glow", false, true));
        int white = IntroFx.mix(color, 0xFFFFFF, 0.6f);

        // el punto cae del cofre en parabola
        Vec3 c = at;
        float dq = Math.min(1, (drop + (drop < DROP ? pt : 0)) / DROP);
        if (dq < 1) {
            c = from.lerp(at, dq).add(0, Math.sin(dq * Math.PI) * 4, 0);
            Vec3 pv = from.lerp(at, Math.max(0, dq - 0.12f)).add(0, Math.sin(Math.max(0, dq - 0.12f) * Math.PI) * 4, 0);
            Intro.ribbon(g, m, pv.subtract(cp), c.subtract(cp), 0.25f, color, 0.6f);
        } else if (drop == DROP && age > 0 && dq >= 1 && age - DROP < 8) {
            float f = (age - DROP + pt) / 8f;
            new Intro.Plane(g, m, at.subtract(cp), l, u).sprite(0, 0, 3 * f, 0, 1, white, 1 - f);
        }
        // DPB mod 1.0.42: a punto de estallar baja del pincho al suelo (cae acelerando en 24 ticks) y estalla alli (raid/bs_sum)
        if (crit >= 0 && land != null) {
            float q = Mth.clamp((crit + pt - 4) / 24f, 0, 1);
            c = new Vec3(Mth.lerp(Intro.sm(q), at.x, land.x), Mth.lerp(q * q, at.y, land.y) + Math.sin(q * Math.PI) * 2.5, Mth.lerp(Intro.sm(q), at.z, land.z));
            if (q > 0 && q < 1) {
                float q0 = Math.max(0, q - 0.1f);
                Vec3 pv = new Vec3(Mth.lerp(Intro.sm(q0), at.x, land.x), Mth.lerp(q0 * q0, at.y, land.y) + Math.sin(q0 * Math.PI) * 2.5, Mth.lerp(Intro.sm(q0), at.z, land.z));
                Intro.ribbon(g, m, pv.subtract(cp), c.subtract(cp), 1.2f, color, 0.5f);
                Intro.ribbon(g, m, pv.subtract(cp), c.subtract(cp), 0.35f, 0xFFFFFF, 0.7f);
            }
        }
        Vec3 o = c.subtract(cp);
        float fl = Mth.lerp(pt, shownO, shown), ck = crit < 0 ? 0 : Math.min(1, (crit + pt) / 30f);
        float beat = 0.5f + 0.5f * Mth.sin(t * (0.15f + 0.35f * fl + 1.2f * ck));
        float r = ((0.25f + 1.3f * fl + 1.2f * ck) * (0.9f + 0.1f * beat) + 0.35f * bump) * 1.8f;   // DPB mod 1.0.42: 1,8 veces mas grande
        float br = 0.45f + 0.55f * Math.max(fl, ck);
        Intro.Plane p = new Intro.Plane(g, m, o, l, u);
        p.sprite(0, 0, r * 5, 0, 1, color, 0.18f * br);
        p.sprite(0, 0, r * 2.6f, 0, 1, color, 0.5f * br);
        p.sprite(0, 0, r * 1.3f, 0, 1, white, 0.8f * br);
        p.sprite(0, 0, r * 0.6f, 0, 1, 0xFFFFFF, 0.9f);
        int n = 3 + (int) (fl * 6 + ck * 6);               // motas que le dan vueltas
        for (int i = 0; i < n; i++) {
            float an = t * (0.08f + 0.05f * rnd(i, 3)) + i * Mth.TWO_PI / n, el = (rnd(i, 4) - 0.5f) * 2, rr = r * (1.6f + 0.6f * rnd(i, 5));
            Vec3 q = o.add(Mth.cos(an) * rr * Mth.cos(el), Mth.sin(el) * rr * 0.6, Mth.sin(an) * rr * Mth.cos(el));
            new Intro.Plane(g, m, q, l, u).sprite(0, 0, 0.18f + 0.12f * fl, 0, 1, i % 2 == 0 ? 0xFFFFFF : color, 0.8f * br);
        }
        if (fl > 0.3f || ck > 0) for (int i = 0; i < 8; i++) {   // rayos cuando ya esta lleno
            float an = i * Mth.TWO_PI / 8 + t * 0.03f, len = r * (1.2f + 1.5f * ck) * (0.6f + 0.4f * Mth.sin(t * 0.4f + i * 1.7f));
            Vec3 d = new Vec3(Mth.cos(an), Mth.sin(an * 1.3f) * 0.5, Mth.sin(an)).normalize();
            Intro.ribbon(g, m, o.add(d.scale(r * 0.8)), o.add(d.scale(r * 0.8 + len)), 0.12f + 0.15f * ck, i % 2 == 0 ? white : color, (fl - 0.3f + ck) * 0.8f);
        }
        if (ck > 0) for (int k = 0; k < 2; k++) {          // anillos que se cierran antes de estallar
            float q = (t * (0.05f + 0.1f * ck) + k * 0.5f) % 1f, rr = r * (4 - 3 * q);
            Vec3 prev = null;
            for (int j = 0; j <= 28; j++) {
                float an = j * Mth.TWO_PI / 28;
                Vec3 v = o.add(Mth.cos(an) * rr, Mth.sin(an * 2 + k) * 0.2, Mth.sin(an) * rr);
                if (prev != null) Intro.ribbon(g, m, prev, v, 0.2f, color, 0.7f * q * ck);
                prev = v;
            }
        }
        for (Soul s : SOULS) {                             // almas con estela
            float st = s.age + pt;
            Vec3 h = soulAt(s, st).subtract(cp), prev = h;
            for (int j = 1; j <= 8; j++) {
                Vec3 q = soulAt(s, st - j * 1.2f).subtract(cp);
                float a = 1 - j / 9f;
                Intro.ribbon(g, m, prev, q, 0.45f * a, color, 0.45f * a);
                Intro.ribbon(g, m, prev, q, 0.12f * a, 0xFFFFFF, 0.7f * a);
                prev = q;
            }
            Intro.Plane sp = new Intro.Plane(g, m, h, l, u);
            sp.sprite(0, 0, 0.9f, 0, 1, color, 0.6f);
            sp.sprite(0, 0, 0.35f, 0, 1, 0xFFFFFF, 0.9f);
        }
        bs.endBatch(ClientVfx.spriteType("glow", false, true));
        VfxBuffers.flush();
    }
}
