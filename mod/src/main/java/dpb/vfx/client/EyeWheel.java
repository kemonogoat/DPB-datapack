package dpb.vfx.client;

import com.mojang.blaze3d.vertex.VertexConsumer;
import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.util.Mth;
import net.minecraft.world.phys.Vec3;
import org.joml.Matrix4f;
import org.joml.Vector3f;

/**
 * DPB mod 1.0.21: la rueda es un engranaje 3D y el ojo es el ojo de ender del juego (ItemSprite).
 * DPB mod 1.0.20: EYE DASH del cofre de ender sin bloques: ojo de ender de luz (dpbvfx spin ... eye) y rueda de luz
 * (dpbvfx spin ... eyewheel) con aro, 4 cuadrados que giran (los que antes eran de obsidiana), radios y el ojo en el centro.
 * Mientras carga, orbes de todos los colores vuelan hacia la rueda y la hacen crecer hasta su tamano (grow de 0 a 1, lo manda
 * dpb.vfx.SpinTracker). Todo sale de la edad: sin estado por orbe. Lo llama ClientVfx.spinsDraw.
 * Forzar: /dpbhook chest eye (o feye)
 */
final class EyeWheel {
    private EyeWheel() {}

    private static final int[] RAINBOW = {0xFF3030, 0xFF8A1A, 0xFFE81A, 0x3CFF4A, 0x2CF0FF, 0x3366FF, 0x9A33FF, 0xFF3CE6};
    private static final int GREEN = 0x2CE0A8, PALE = 0xC8FFEC, VIOLET = 0xB04CFF, CRY = 0xD86CFF;

    private static float rnd(int a, int b) { return (Intro.hash(a, b) >>> 8 & 0xFFFF) / 65535f; }

    static void draw(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, Vec3 at, boolean wheel, float yaw, float r, int color, float grow, int seed, float t, float a) {
        Vec3 c = at.subtract(cp);
        if (c.lengthSqr() > 200 * 200) return;
        var cam = Minecraft.getInstance().gameRenderer.getMainCamera();
        Vector3f l = cam.getLeftVector(), u = cam.getUpVector();
        VertexConsumer g = bs.getBuffer(ClientVfx.spriteType("glow", false, true));
        if (!wheel) { eye(bs, g, m, c, l, u, r * 0.75f, t, a); return; }
        wheel(bs, g, m, c, l, u, yaw, r, color, Mth.clamp(grow, 0, 1), seed, t, a);
    }

    /** DPB mod 1.0.21: ojo de ender del juego (sprite 2D de 1 pixel de grosor, ItemSprite) con halo verde y 4 estrellitas
     *  que lo rodean. Ejecutor: cliente (spin eye y centro de la rueda). Forzar: /dpbhook chest eye */
    private static void eye(MultiBufferSource bs, VertexConsumer g, Matrix4f m, Vec3 c, Vector3f l, Vector3f u, float s, float t, float a) {
        Intro.Plane p = new Intro.Plane(g, m, c, l, u);
        float beat = 1 + 0.08f * Mth.sin(t * 0.6f);
        p.sprite(0, 0, s * 4.2f * beat, 0, 1, GREEN, 0.5f * a);
        p.sprite(0, 0, s * 1.6f, 0, 1, PALE, 0.35f * a);
        if (a > 0.3f) ItemSprite.billboard(bs, m, c, s * 2.2f * beat, 0.15f * Mth.sin(t * 0.2f), ItemSprite.EYE);
        for (int i = 0; i < 4; i++) {
            float an = t * 0.2f + i * Mth.HALF_PI, rr = s * 1.6f;
            star(new Intro.Plane(g, m, c.add(l.x * Mth.cos(an) * rr + u.x * Mth.sin(an) * rr, l.y * Mth.cos(an) * rr + u.y * Mth.sin(an) * rr,
                    l.z * Mth.cos(an) * rr + u.z * Mth.sin(an) * rr), l, u), s * 0.3f, i % 2 == 0 ? PALE : VIOLET, 0.8f * a);
        }
    }

    /** DPB mod 1.0.21: rueda = engranaje 3D vertical en su rumbo (dos caras dentadas con grosor, aristas entre ellas, buje y
     *  radios) que gira; grow: 0..0.15 se forma (los dientes llegan volando), 0.15..1 carga y crece con los orbes, 1 entera.
     *  Ejecutor: cliente (spin eyewheel). Forzar: /dpbhook chest eye|feye */
    private static void wheel(MultiBufferSource bs, VertexConsumer g, Matrix4f m, Vec3 c, Vector3f l, Vector3f u, float yaw, float r, int color, float grow, int seed, float t, float a) {
        Vec3 fw = new Vec3(Mth.cos(yaw), 0, Mth.sin(yaw)), up = new Vec3(0, 1, 0), ax = fw.cross(up);
        float form = Mth.clamp(grow / 0.15f, 0, 1), charge = Mth.clamp((grow - 0.15f) / 0.85f, 0, 1), R = r * (0.3f + 0.7f * charge);
        boolean charging = grow > 0.15f && grow < 0.999f;
        int rim = charging ? IntroFx.mix(RAINBOW[(int) (t / 3) % 8], color, 0.35f) : color;
        float spin = -t * (0.25f + 0.55f * charge);
        Intro.Plane p = new Intro.Plane(g, m, c, l, u);
        float beat = 0.85f + 0.15f * Mth.sin(t * (0.4f + charge));
        p.sprite(0, 0, R * 3.0f * beat * form, 0, 1, rim, 0.35f * a);
        p.sprite(0, 0, R * 1.1f * beat, 0, 1, 0xFFFFFF, 0.3f * a * (0.4f + 0.6f * charge));
        // perfil dentado: N dientes; cada diente = 4 puntos (pie, punta, punta, pie)
        int n = r > 2 ? 12 : r > 1 ? 10 : 8;
        float rin = R * 0.78f, dep = Math.max(0.6f, R * 0.75f), fly   /* 1.0.22: mas ancho (antes max(0.25, R*0.32)) */ = (1 - form) * r * 2.2f;
        Vec3[] fr = new Vec3[n * 4], bk = new Vec3[n * 4];
        for (int i = 0; i < n; i++) {
            float base = spin + i * Mth.TWO_PI / n, st = Mth.TWO_PI / n;
            float[] an = {base, base + st * 0.18f, base + st * 0.5f, base + st * 0.68f};
            float[] rr = {rin, R, R, rin};
            for (int j = 0; j < 4; j++) {
                float out = j == 1 || j == 2 ? fly : fly * 0.6f;
                Vec3 q = on(c, fw, up, an[j], rr[j] + out);
                fr[i * 4 + j] = q.add(ax.scale(dep / 2));
                bk[i * 4 + j] = q.subtract(ax.scale(dep / 2));
            }
        }
        float al = a * (0.3f + 0.7f * form);
        int hot = IntroFx.mix(rim, 0xFFFFFF, 0.45f);
        for (int k = 0; k < n * 4; k++) {
            int k1 = (k + 1) % (n * 4);
            boolean tip = k % 4 == 1;                      // arista de la punta del diente: mas brillante
            Intro.ribbon(g, m, fr[k], fr[k1], 0.42f, rim, 0.5f * al);
            Intro.ribbon(g, m, fr[k], fr[k1], 0.1f, tip ? 0xFFFFFF : hot, al);
            Intro.ribbon(g, m, bk[k], bk[k1], 0.42f, rim, 0.4f * al);
            Intro.ribbon(g, m, bk[k], bk[k1], 0.1f, hot, 0.8f * al);
            if (k % 4 == 1 || k % 4 == 2) Intro.ribbon(g, m, fr[k], bk[k], 0.12f, 0xFFFFFF, 0.8f * al);   // grosor en las puntas
            if (tip) Intro.ribbon(g, m, fr[k].add(fr[k1]).scale(0.5), bk[k].add(bk[k1]).scale(0.5), dep * 0.9f, rim, 0.35f * al);   // cara de la punta
        }
        // buje: dos aros con grosor y 6 radios en cada cara
        float hub = R * 0.28f;
        for (int i = 0; i < 24; i++) {
            float a0 = i * Mth.TWO_PI / 24, a1 = (i + 1) * Mth.TWO_PI / 24;
            for (int sd = -1; sd <= 1; sd += 2) {
                Vec3 off = ax.scale(sd * dep * 0.3);
                Intro.ribbon(g, m, on(c, fw, up, a0, hub).add(off), on(c, fw, up, a1, hub).add(off), 0.22f, rim, 0.6f * al);
                Intro.ribbon(g, m, on(c, fw, up, a0, rin * 0.9f).add(ax.scale(sd * dep / 2)), on(c, fw, up, a1, rin * 0.9f).add(ax.scale(sd * dep / 2)), 0.08f, hot, 0.5f * al);
            }
        }
        for (int k = 0; k < 6; k++) {
            float an = spin + k * Mth.TWO_PI / 6 + Mth.PI / n;
            for (int sd = -1; sd <= 1; sd += 2) {
                Vec3 off = ax.scale(sd * dep * 0.3);
                Intro.ribbon(g, m, on(c, fw, up, an, hub).add(off), on(c, fw, up, an, rin * 0.9f).add(off), 0.26f, rim, 0.5f * al);
                Intro.ribbon(g, m, on(c, fw, up, an, hub).add(off), on(c, fw, up, an, rin * 0.9f).add(off), 0.07f, 0xFFFFFF, 0.8f * al);
            }
        }
        // ojo del centro
        eye(bs, g, m, c, l, u, Math.max(0.25f, R * 0.2f), t, a * (0.5f + 0.5f * form));
        // orbes de todos los colores que entran y la hacen crecer
        if (!charging) return;
        int no = 26;
        for (int i = 0; i < no; i++) {
            int id = seed * 97 + i;
            float dur = 18 + 14 * rnd(id, 1), q = (t / dur + rnd(id, 2)) % 1f, far = r * (2.2f + 1.6f * rnd(id, 3));
            float an = rnd(id, 4) * Mth.TWO_PI + q * 1.2f, el = (rnd(id, 5) - 0.35f) * 2f, ce = Mth.cos(el);
            float d0 = far * (1 - q) * (1 - q), d1 = far * (1 - Math.max(0, q - 0.12f)) * (1 - Math.max(0, q - 0.12f));
            Vec3 dir = new Vec3(Mth.cos(an) * ce, Mth.sin(el), Mth.sin(an) * ce);
            Vec3 o = c.add(dir.scale(d0 + R * 0.3)), tail = c.add(dir.scale(d1 + R * 0.3));
            int col = RAINBOW[i % 8];
            float ao = a * Math.min(1, q * 5) * (1 - 0.3f * charge);
            Intro.ribbon(g, m, tail, o, 0.35f, col, 0.6f * ao);
            Intro.Plane op = new Intro.Plane(g, m, o, l, u);
            op.sprite(0, 0, 0.9f, 0, 1, col, 0.7f * ao);
            op.sprite(0, 0, 0.3f, 0, 1, 0xFFFFFF, ao);
            if (q > 0.9f) p.sprite(0, 0, R * 0.9f, 0, 1, col, (q - 0.9f) * 4 * a);   // destello al entrar
        }
    }

    private static Vec3 on(Vec3 c, Vec3 fw, Vec3 up, float an, float rr) {
        return c.add(fw.scale(Mth.cos(an) * rr)).add(up.scale(Mth.sin(an) * rr));
    }

    private static void star(Intro.Plane p, float r, int color, float a) {
        if (a <= 0.02f) return;
        p.sprite(0, 0, r, 0, 1, color, a);
        p.line(-r, 0, r, 0, r * 0.14f, 0xFFFFFF, a);
        p.line(0, -r, 0, r, r * 0.14f, 0xFFFFFF, a);
    }
}
