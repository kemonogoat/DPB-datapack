package dpb.vfx.client;

import com.mojang.blaze3d.vertex.VertexConsumer;
import net.minecraft.util.Mth;
import net.minecraft.world.phys.Vec3;
import org.joml.Matrix4f;
import org.joml.Vector3f;

/**
 * DPB mod 1.0.12: lo que sube con las alas en la invocacion (t320-341): el huevo, las 2 llaves de Chaos Prison (naranja y
 * celeste) girando a sus lados y un cofre de ender debajo. Las llaves y el cofre aparecen con un destello antes del gran
 * aletazo, suben dejando estela y desaparecen en la explosion que rompe el techo. Efecto de cine 3D (split): copia roja a un
 * lado, celeste al otro y blanco donde coinciden. El huevo del servidor se vuelve aire en t327 (si/p2) y lo dibuja esta
 * clase, porque las alas suben 100 bloques mas que la entidad.
 * Sin renderizador de bloques ni items (Sodium/Iris): cajas propias con las texturas de Minecraft, ordenadas de lejos a
 * cerca. Forzar: /function dke:force/summon_intro
 */
final class IntroRelics {
    private IntroRelics() {}

    /** Tick de las alas en que aparecen llaves y cofre / en que empieza la subida. */
    static final float POP = 90, UP = 97;
    static final int RED = 0xFF1430, CYAN3 = 0x00E6FF;
    private static final int ORANGE = 0xFF8A24, SKY = 0x3DB8FF, TEAL = 0x2CE0A8, PURPLE = 0xB040FF;
    private static final String EGG = "minecraft:textures/block/dragon_egg.png", CHEST = "minecraft:textures/entity/chest/ender.png";
    private static final String[] KEY = {"minecraft:textures/item/trial_key.png", "minecraft:textures/item/ominous_trial_key.png"};

    /** Altura que ha subido ya la entidad en cada tick de la subida (si/up_mv), para dejar la estela en su sitio. */
    private static final float[] MOVED = {0, 0.4f, 1, 1.9f, 3.2f, 5, 7.4f, 10.4f, 14, 18.2f, 23, 28.4f, 34.4f, 41, 48.2f};

    private static float sm(float x) { return Intro.sm(x); }

    /** Separacion de las copias roja y celeste, en bloques: crece al subir y da un tiron fuerte justo antes de la explosion. */
    static Vec3 split(Vector3f left, double dist, float w) {
        float k = 0.003f * sm((w - UP + 2) / 3f) + 0.011f * sm((w - UP) / 10f) + 0.014f * sm((w - 108) / 2.5f);
        return new Vec3(left).scale(Math.min(dist, 260) * k);
    }

    /** Caja en pixeles con las uv de cada cara {abajo, arriba, norte, sur, oeste, este} = {u izquierda, v arriba, u derecha, v abajo} vistas desde fuera. */
    private record Box(float[] b, float[][] uv) {}

    private static final Box[] EGG_BOX = {
            egg(3, 0, 13, 1, 3, 13), egg(2, 1, 14, 3, 2, 14), egg(1, 3, 15, 8, 1, 15), egg(2, 8, 14, 11, 2, 14),
            egg(3, 11, 13, 13, 3, 13), egg(5, 13, 11, 14, 4, 12), egg(5, 14, 11, 15, 5, 11), egg(6, 15, 10, 16, 6, 10)};
    private static final Box[] CHEST_BOX = {chest(1, 0, 1, 14, 10, 14, 0, 19), chest(1, 9, 1, 14, 5, 14, 0, 0)};
    private static final Box LOCK = chest(7, 7, 15, 2, 4, 1, 0, 0);

    /** Capa del huevo (models/block/dragon_egg.json). */
    private static Box egg(float a, float y0, float b, float y1, float u0, float u1) {
        float[] s = {u0 / 16, y0 / 16, u1 / 16, y1 / 16}, t = {u0 / 16, u0 / 16, u1 / 16, u1 / 16};
        return new Box(new float[]{a, y0, a, b, y1, b}, new float[][]{t, t, s, s, s, s});
    }

    /** Caja de modelo de entidad con su despliegue de textura de 64x64 (u, v). */
    private static Box chest(float x, float y, float z, float dx, float dy, float dz, float u, float v) {
        float a = u / 64, b = (u + dz) / 64, c = (u + dz + dx) / 64, d = (u + dz + 2 * dx) / 64, e = (u + 2 * dz + dx) / 64, f = (u + 2 * dz + 2 * dx) / 64;
        float v0 = v / 64, v1 = (v + dz) / 64, v2 = (v + dz + dy) / 64;
        return new Box(new float[]{x, y, z, x + dx, y + dy, z + dz}, new float[][]{{b, v0, c, v1}, {c, v1, d, v0}, {c, v2, b, v1}, {f, v2, e, v1}, {b, v2, a, v1}, {e, v2, c, v1}});
    }

    private static final float[] SHADE = {0.72f, 1, 0.86f, 0.86f, 0.78f, 0.78f};
    /** Esquinas de cada cara (indices de b: x, y, z): arriba-izquierda, arriba-derecha, abajo-derecha, abajo-izquierda. */
    private static final int[][][] FACE = {
            {{0, 1, 5}, {3, 1, 5}, {3, 1, 2}, {0, 1, 2}}, {{0, 4, 2}, {3, 4, 2}, {3, 4, 5}, {0, 4, 5}},
            {{3, 4, 2}, {0, 4, 2}, {0, 1, 2}, {3, 1, 2}}, {{0, 4, 5}, {3, 4, 5}, {3, 1, 5}, {0, 1, 5}},
            {{0, 4, 2}, {0, 4, 5}, {0, 1, 5}, {0, 1, 2}}, {{3, 4, 5}, {3, 4, 2}, {3, 1, 2}, {3, 1, 5}}};
    private static final int[][] NORMAL = {{0, -1, 0}, {0, 1, 0}, {0, 0, -1}, {0, 0, 1}, {-1, 0, 0}, {1, 0, 0}};

    /** Ejes {x, y, z} de un objeto en el plano de las alas (z hacia quien mira), girado yaw e inclinado pitch para que se vea la tapa. */
    private static Vector3f[] basis(Vec3 c, Vector3f[] ax, float yaw, float pitch) {
        Vector3f x = new Vector3f(ax[0]).negate(), y = new Vector3f(ax[1]), z = new Vector3f(x).cross(y);
        if (dot(c, z) > 0) { x.negate(); z.negate(); }     // el plano de las alas puede estar visto por detras
        float cp = Mth.cos(pitch), sp = Mth.sin(pitch), cs = Mth.cos(yaw), sn = Mth.sin(yaw);
        Vector3f y2 = new Vector3f(y).mul(cp).add(new Vector3f(z).mul(sp)), z2 = new Vector3f(z).mul(cp).sub(new Vector3f(y).mul(sp));
        return new Vector3f[]{new Vector3f(x).mul(cs).sub(new Vector3f(z2).mul(sn)), y2, new Vector3f(x).mul(sn).add(new Vector3f(z2).mul(cs))};
    }

    private static float dot(Vec3 c, Vector3f a) { return (float) (c.x * a.x + c.y * a.y + c.z * a.z); }

    /** Una caja con ejes e, centrada en c (relativo a la camara); solo las caras que miran a la camara. color < 0: con su textura; si no, silueta lisa. */
    private static void box(VertexConsumer g, Matrix4f m, Vec3 c, Box bx, float cy, Vector3f[] e, float size, int color, float a) {
        float k = size / 16f;
        float[] eye = {-dot(c, e[0]) / k + 8, -dot(c, e[1]) / k + cy, -dot(c, e[2]) / k + 8};   // camara en pixeles del modelo
        int al = (int) (Mth.clamp(a, 0, 1) * 255);
        for (int f = 0; f < 6; f++) {
            int[] n = NORMAL[f], q0 = FACE[f][0];
            float see = 0;
            for (int i = 0; i < 3; i++) see += n[i] * (eye[i] - bx.b[q0[i]]);
            if (see <= 0) continue;
            float[] uv = bx.uv[f];
            int t = (int) (SHADE[f] * 255);
            for (int i = 0; i < 4; i++) {
                int[] q = FACE[f][i];
                float lx = (bx.b[q[0]] - 8) * k, ly = (bx.b[q[1]] - cy) * k, lz = (bx.b[q[2]] - 8) * k;
                VertexConsumer v = g.addVertex(m, (float) c.x + e[0].x * lx + e[1].x * ly + e[2].x * lz, (float) c.y + e[0].y * lx + e[1].y * ly + e[2].y * lz, (float) c.z + e[0].z * lx + e[1].z * ly + e[2].z * lz);
                if (color < 0) v.setUv(i == 0 || i == 3 ? uv[0] : uv[2], i < 2 ? uv[1] : uv[3]).setColor(t, t, t, al).setLight(ClientVfx.FULL_LIGHT);
                else v.setUv(0.5f, 0.5f).setColor(color >> 16 & 255, color >> 8 & 255, color & 255, al).setLight(ClientVfx.FULL_LIGHT);
            }
        }
    }

    /** Cajas apiladas en el eje y, de la mas lejana a la camara a la mas cercana (no se escribe profundidad). */
    private static void stack(VertexConsumer g, Matrix4f m, Vec3 c, Box[] bs, float cy, Vector3f[] e, float size, int color, float a) {
        float eye = cy - dot(c, e[1]) * 16f / size;        // altura de la camara en pixeles del modelo
        int n = bs.length, mid = 0;
        while (mid < n - 1 && bs[mid].b[4] < eye) mid++;
        for (int i = 0; i < mid; i++) box(g, m, c, bs[i], cy, e, size, color, a);
        for (int i = n - 1; i >= mid; i--) box(g, m, c, bs[i], cy, e, size, color, a);
    }

    private static void chest(VertexConsumer g, Matrix4f m, Vec3 c, Vector3f[] e, float size, int color, float a) {
        boolean front = -dot(c, e[2]) > size * 0.44;       // la camara esta del lado del cierre
        if (!front) box(g, m, c, LOCK, 7, e, size, color, a);
        stack(g, m, c, CHEST_BOX, 7, e, size, color, a);
        if (front) box(g, m, c, LOCK, 7, e, size, color, a);
    }

    /** Llave i de cara a la camara, derecha, con un balanceo pequeno. */
    private static void key(VertexConsumer g, Matrix4f m, Vec3 c, Vector3f l, Vector3f u, int i, float size, float roll, int color, float a) {
        float cs = Mth.cos(roll), sn = Mth.sin(roll);
        Vector3f x = new Vector3f(l).mul(cs).add(new Vector3f(u).mul(sn)), y = new Vector3f(u).mul(cs).sub(new Vector3f(l).mul(sn));
        Intro.Plane p = new Intro.Plane(g, m, c, x, y);
        int al = (int) (Mth.clamp(a, 0, 1) * 255);
        boolean solid = color >= 0;                        // la mascara lleva margen: 224 de 256
        float h = size * 0.5f * (solid ? 256 / 224f : 1), u0 = solid ? i * 0.5f : 0, u1 = solid ? u0 + 0.5f : 1;
        int col = solid ? color : 0xFFFFFF;
        p.v(h, h, u0, 0, col, al); p.v(-h, h, u1, 0, col, al); p.v(-h, -h, u1, 1, col, al); p.v(h, -h, u0, 1, col, al);
    }

    /** Subida de la entidad mas la extra del mod en el tick w de las alas. */
    private static float risen(float w) {
        float t = Mth.clamp(w - UP, 0, MOVED.length - 1);
        int i = Math.min(MOVED.length - 2, (int) t);
        return Mth.lerp(t - i, MOVED[i], MOVED[i + 1]) + Intro.extraRise(w);
    }

    /** Sitio de cada cosa respecto al huevo: 0 y 1 llaves (dan vueltas a su alrededor), 2 cofre. */
    private static Vec3 spot(int i, float w, Vector3f l, Vector3f u) {
        float in = sm((w - POP) / 5f), far = 1 + 0.9f * sm((w - UP) / 12f);
        if (i == 2) return new Vec3(u).scale(-4.6 * in * far);
        float t = w - POP, an = 0.05f * t + 0.012f * t * t + i * Mth.PI, r = 5.4f * in * far;
        return new Vec3(l).scale(Mth.cos(an) * r).add(new Vec3(u).scale(Mth.sin(an) * r * 0.55));
    }

    /** at = entidad del huevo; l, u = izquierda y arriba de la camara. Se llama despues de las alas. */
    static void draw(IntroFx.Sink s, Matrix4f m, Vec3 at, Vec3 cp, Vector3f l, Vector3f u, float w, float time) {
        if (w < POP) return;
        Vec3 c = at.add(0, Intro.extraRise(w), 0).subtract(cp);
        double d = c.length();
        if (d < 1) return;
        Vec3 sp = split(l, d, w);
        boolean up = w >= UP - 1;                          // un tick antes: sin hueco si el paquete del aire se adelanta
        float big = 1 + 1.3f * sm((w - UP) / 12f), in = sm((w - POP) / 4f), pop = in * (1 + 0.35f * Mth.sin(in * Mth.PI));
        Vector3f[] ax = IntroFx.wingAxes(c, w);            // mismo plano que las alas: desde abajo el cofre no tapa el huevo
        Vec3[] o = {c.add(spot(0, w, ax[0], ax[1])), c.add(spot(1, w, ax[0], ax[1])), c.add(spot(2, w, ax[0], ax[1]))};
        int[] hue = {ORANGE, SKY, TEAL};
        float ks = 3.8f * pop * big, cs = 3.4f * pop * big, es = 2.5f * big, tilt = sm((w - UP) / 4f);
        Vector3f[] ce = basis(c, ax, 0.75f * Mth.sin(time * 0.16f), 0.4f), ee = basis(c, ax, 0.5f * tilt, 0.3f * tilt);

        VertexConsumer g = s.get("glow", false);
        // estelas de la subida: cada una de su color, con hilo blanco dentro
        if (up) for (int i = 0; i < 4; i++) {
            Vec3 prev = null;
            float now = risen(w);
            for (int j = 0; j <= 12; j++) {
                float b = w - j * 0.6f;
                Vec3 q = (i == 3 ? Vec3.ZERO : spot(i, b, ax[0], ax[1])).add(c).add(0, risen(b) - now, 0);
                if (prev != null) {
                    float a = (1 - j / 12f) * sm((w - UP) / 3f);
                    Intro.ribbon(g, m, prev, q, (i == 3 ? 4.4f : 2.8f) * big * (1 - j / 16f), i == 3 ? PURPLE : hue[i], a * 0.6f);
                    Intro.ribbon(g, m, prev, q, 0.5f * big, 0xFFFFFF, a * 0.8f);
                }
                prev = q;
            }
        }
        // halos, y destello al aparecer
        float fl = 1 - sm((w - POP) / 7f);
        for (int i = 0; i < 3; i++) {
            Intro.Plane p = new Intro.Plane(g, m, o[i], l, u);
            p.sprite(0, 0, 7 * big * in, 0, 1, hue[i], 0.45f);
            if (fl > 0) {
                p.sprite(0, 0, 13 * fl, 0, 1, hue[i], fl);
                p.sprite(0, 0, 6 * fl, 0, 1, 0xFFFFFF, fl);
                for (int k = 0; k < 8; k++) {
                    float a = k * Mth.PI / 4 + i, r0 = 1 + 4 * (1 - fl), r1 = r0 + 4 * fl;
                    p.line(Mth.cos(a) * r0, Mth.sin(a) * r0, Mth.cos(a) * r1, Mth.sin(a) * r1, 0.35f, k % 2 == 0 ? 0xFFFFFF : hue[i], fl);
                }
            }
        }
        if (up) new Intro.Plane(g, m, c, l, u).sprite(0, 0, 8 * big, 0, 1, PURPLE, 0.6f);

        // copias roja y celeste, y entre las dos una blanca un poco mas grande que el objeto (tapan: sobre las alas la luz se lavaria)
        float a3 = sm((w - UP + 3) / 4f);
        if (a3 > 0) for (int k = 0; k < 3; k++) {
            int col = k == 0 ? RED : k == 1 ? CYAN3 : 0xFFFFFF;
            Vec3 of = sp.scale(k == 0 ? 1 : k == 1 ? -1 : 0);
            float mul = k == 2 ? 1.12f : 1.06f;
            VertexConsumer q = s.get("glow", true);
            chest(q, m, o[2].add(of), ce, cs * mul, col, a3);
            if (up) stack(q, m, c.add(of), EGG_BOX, 8, ee, es * mul, col, a3);
            q = s.get("intro_key_mask", true);
            for (int i = 0; i < 2; i++) key(q, m, o[i].add(of), l, u, i, ks * mul, roll(i, time), col, a3);
        }
        // originales en el centro
        chest(s.get(CHEST, true), m, o[2], ce, cs, -1, 1);
        if (up) stack(s.get(EGG, true), m, c, EGG_BOX, 8, ee, es, -1, 1);
        for (int i = 0; i < 2; i++) key(s.get(KEY[i], true), m, o[i], l, u, i, ks, roll(i, time), -1, 1);
    }

    private static float roll(int i, float time) { return 0.22f * Mth.sin(time * 0.35f + i * 2.4f); }
}
