package dpb.vfx.client;

import com.mojang.blaze3d.vertex.VertexConsumer;
import net.minecraft.util.Mth;
import net.minecraft.world.phys.Vec3;
import org.joml.Matrix4f;

/**
 * DPB mod 1.0.45: LLAMAS EN 3D (como la rueda del eye spin dash: geometria de verdad, no sprites de cara a la camara). Una
 * lengua es un tubo retorcido (anillos a lo largo de un camino que se mece) en 3 capas aditivas: color, caliente y nucleo
 * blanco; cada cara brilla segun mira a la camara, asi el tubo se ve redondo y con volumen desde cualquier lado.
 * La usan AttackLines (lines flare), TowerFx (torres), ClientVfx (llamaradas del anillo) y BattleFx (Dragon Blood).
 * Se dibuja en un buffer aditivo (ClientVfx.spriteType("glow", false, true)).
 */
final class Flame3D {
    private Flame3D() {}

    /** Punto del eje en s (0 = base, 1 = punta), en el mundo. */
    interface Path { Vec3 at(float s); }
    /** Radio en s. */
    interface Rad { float at(float s); }

    // DPB mod 1.0.45: tubo a lo largo de p con radio r; color de hot (base) a col (mitad) a dark (punta); se apaga en la punta
    // y aparece en la base / ejecutor: cliente (dibujo) / forzar: /dpbvfx lines flare ~ ~ ~ 7 1.2 ff5a00 16
    static void tube(VertexConsumer g, Matrix4f m, Vec3 cp, Path p, Rad r, int hot, int col, int dark, float al, int rings, int segs, float twist) {
        if (al <= 0.01f) return;
        Vec3[] c = new Vec3[rings + 1];
        float[] rr = new float[rings + 1];
        for (int i = 0; i <= rings; i++) { float s = i / (float) rings; c[i] = p.at(s).subtract(cp); rr[i] = Math.max(0, r.at(s)); }
        Vec3[] pn = null;
        float[] pa = null;
        int pc = 0;
        for (int i = 0; i <= rings; i++) {
            float s = i / (float) rings;
            Vec3 tan = c[Math.min(rings, i + 1)].subtract(c[Math.max(0, i - 1)]);
            if (tan.lengthSqr() < 1e-9) tan = new Vec3(0, 1, 0);
            tan = tan.normalize();
            Vec3 ref = Math.abs(tan.y) < 0.9 ? new Vec3(0, 1, 0) : new Vec3(1, 0, 0);
            Vec3 n = tan.cross(ref).normalize(), b = tan.cross(n);
            Vec3[] ring = new Vec3[segs + 1];
            float[] a = new float[segs + 1];
            int cc = s < 0.5f ? Duo.mix(hot, col, s * 2) : Duo.mix(col, dark, (s - 0.5f) * 2);
            float env = Math.min(1, s / 0.08f) * (1 - Intro.sm((s - 0.55f) / 0.45f));
            Vec3 toCam = c[i].scale(-1);
            double tl = toCam.length();
            if (tl > 1e-6) toCam = toCam.scale(1 / tl);
            for (int j = 0; j <= segs; j++) {
                float an = j * Mth.TWO_PI / segs + twist * s;
                Vec3 d = n.scale(Mth.cos(an)).add(b.scale(Mth.sin(an)));
                ring[j] = c[i].add(d.scale(rr[i]));
                float face = (float) Math.abs(d.dot(toCam));
                a[j] = al * env * (0.18f + 0.82f * face * face);
            }
            if (pn != null) {
                for (int j = 0; j < segs; j++) quad(g, m, pn[j], pn[j + 1], ring[j + 1], ring[j], pc, cc, pa[j], pa[j + 1], a[j + 1], a[j]);
            }
            pn = ring; pa = a; pc = cc;
        }
    }

    private static void quad(VertexConsumer g, Matrix4f m, Vec3 a, Vec3 b, Vec3 c, Vec3 d, int c0, int c1, float a0, float a1, float a2, float a3) {
        if (a0 + a1 + a2 + a3 <= 0.01f) return;
        vtx(g, m, a, c0, a0);
        vtx(g, m, b, c0, a1);
        vtx(g, m, c, c1, a2);
        vtx(g, m, d, c1, a3);
    }

    private static void vtx(VertexConsumer g, Matrix4f m, Vec3 p, int c, float a) {
        g.addVertex(m, (float) p.x, (float) p.y, (float) p.z).setUv(0.5f, 0.5f)
                .setColor(c >> 16 & 255, c >> 8 & 255, c & 255, (int) (Mth.clamp(a, 0, 1) * 255)).setLight(ClientVfx.FULL_LIGHT);
    }

    // DPB mod 1.0.45: lengua de fuego: sale de base hacia dir (len de largo, w de ancho), se mece y palpita; 3 capas (color,
    // caliente y nucleo blanco) / ejecutor: cliente / forzar: /dpbvfx lines flare ~ ~ ~ 7 1.2 ff5a00 16
    static void tongue(VertexConsumer g, Matrix4f m, Vec3 cp, Vec3 base, Vec3 dir, float len, float w, float t, int seed, int color, float al) {
        if (len < 0.05f || al <= 0.01f) return;
        Vec3 d = dir.normalize(), ref = Math.abs(d.y) < 0.9 ? new Vec3(0, 1, 0) : new Vec3(1, 0, 0);
        Vec3 e1 = d.cross(ref).normalize(), e2 = d.cross(e1);
        float ph = (seed & 1023) * 0.37f;
        Path path = s -> base.add(d.scale(len * s)).add(e1.scale(Mth.sin(t * 0.35f + s * 5 + ph) * w * 0.5f * (float) Math.pow(s, 1.3)))
                .add(e2.scale(Mth.cos(t * 0.31f + s * 4.1f + ph * 1.3f) * w * 0.5f * (float) Math.pow(s, 1.3)));
        Rad rad = s -> w * 0.5f * shape(s) * (1 + 0.18f * Mth.sin(t * 0.8f + s * 10 + ph));
        layers(g, m, cp, path, rad, color, al);
    }

    /** DPB mod 1.0.45: las 3 capas de una lengua sobre un camino cualquiera (TowerFx, BattleFx). */
    static void layers(VertexConsumer g, Matrix4f m, Vec3 cp, Path path, Rad rad, int color, float al) {
        int hot = Duo.mix(color, 0xFFF0C8, 0.55f), dark = Duo.mix(color, 0x200010, 0.35f);
        tube(g, m, cp, path, rad, color, color, dark, al * 0.5f, 10, 9, 1.2f);
        tube(g, m, cp, s -> path.at(s * 0.8f), s -> rad.at(s * 0.8f) * 0.6f, hot, color, color, al * 0.55f, 8, 8, -1.5f);
        tube(g, m, cp, s -> path.at(s * 0.5f), s -> rad.at(s * 0.5f) * 0.28f, 0xFFFFFF, hot, hot, al * 0.7f, 6, 6, 0);
    }

    /** Perfil de la lengua: base algo estrecha, ancha al 12 % y punta fina. */
    static float shape(float s) {
        return s < 0.12f ? 0.55f + 0.45f * s / 0.12f : (float) Math.pow(Math.max(0, 1 - (s - 0.12f) / 0.88f), 0.75);
    }
}
