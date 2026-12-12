package dpb.ai.dragon;

import dpb.island.Pillars;
import dpb.vfx.RoutePayload;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.util.RandomSource;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.entity.EntityType;
import net.minecraft.world.level.levelgen.Heightmap;
import net.minecraft.world.level.levelgen.feature.SpikeFeature.EndSpike;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.network.PacketDistributor;

import java.util.ArrayList;
import java.util.List;

/**
 * DPB mod 1.0.17: rutas de los 2 lasers del DEATHSTRIKE.
 * DPB mod 1.0.30: cada pasada es una de las 12 figuras del dibujo del usuario ({@link #figure}), simetrica y del mayor tamano que
 * quepa; cada laser recorre su trazo y los dos acaban a la vez. Ninguna ruta entra en el circulo de exclusion de una torre ni hace que el haz (del centro al suelo) lo cruce.
 * Desde las funciones (ds/*): /dpbhook deathstrike warn | fire | step | clear.
 */
public final class DeathRoutes {
    /** Bloques por tick: antes entre 2,6 y 3,3 en las rectas y mucho mas en la espiral. */
    public static final double SPEED = 2.2;
    /** Radio de exclusion de cada torre (las piezas ocupan 19x19 y los cristales de alrededor 7 mas). */
    static final double EXCLUDE = 13;
    private static final double MIN_R = 0, MAX_R = 92;

    private static Vec3[][] routes;      // [0] rojo, [1] negro: un punto por bloque, ya sobre el terreno
    private static double progress, speed = SPEED;
    /** 1.0.30: una pasada dura como mucho esto (las figuras largas van mas rapido). */
    private static final int MAX_TICKS = 170;
    /** 1.0.30: radio de las figuras: el mayor que quepa (todo el disco hasta ~51 queda dentro del anillo de torres). */
    private static final double FIG_MAX = 50, FIG_MIN = 18;

    private DeathRoutes() {}

    // ============================================================================================ ordenes de las funciones

    /**
     * DPB mod 1.0.30: crea las 2 rutas (una figura de {@link #figure}: cada laser hace su trazo continuo, iguales de largas o no) y
     * manda la marca del suelo completa / ejecutor: ds/pass_init (/dpbhook deathstrike warn) / forzar: /function dke:force/deathstrike
     */
    public static int warn(ServerLevel l) {
        List<double[]>[] ab = build(l, l.random);
        routes = new Vec3[][]{ground(l, ab[0]), ground(l, ab[1])};
        progress = 0;
        speed = Math.max(SPEED, Math.max(routes[0].length, routes[1].length) / (double) MAX_TICKS);
        for (int i = 0; i < 2; i++) PacketDistributor.sendToPlayersInDimension(l, RoutePayload.mark(i, routes[i]));
        return routes[0].length;
    }

    /** Coloca las cabezas (marcadores dke.ds.ha y dke.ds.hb, que hacen el dano) al principio de su ruta. */
    public static int fire(ServerLevel l) {
        if (routes == null) warn(l);
        progress = 0;
        move(l);
        return 1;
    }

    /** Un tick: avanza, mueve las cabezas, dibuja los haces y borra lo recorrido. Devuelve 0 al terminar. */
    public static int step(ServerLevel l, Vec3 top) {
        if (routes == null) return done(l);
        progress += speed;
        move(l);
        for (int i = 0; i < 2; i++) PacketDistributor.sendToPlayersInDimension(l, RoutePayload.beam(i, (float) at(i), top));
        if (progress < longest() - 1) return 1;
        return done(l);
    }

    private static int done(ServerLevel l) {
        for (String t : new String[]{"dke.ds.ha", "dke.ds.hb"}) for (Entity e : heads(l, t)) e.addTag("dke.ds.done");
        return 0;
    }

    public static int clear(ServerLevel l) {
        routes = null;
        PacketDistributor.sendToPlayersInDimension(l, RoutePayload.clear());
        return 1;
    }

    private static int longest() { return Math.max(routes[0].length, routes[1].length); }

    /** DPB mod 1.0.30: punto de la ruta i por el que va su laser: los dos acaban a la vez aunque sus trazos midan distinto. */
    private static double at(int i) { return progress / Math.max(1, longest() - 1) * (routes[i].length - 1); }

    private static void move(ServerLevel l) {
        for (int i = 0; i < 2; i++) {
            Vec3[] r = routes[i];
            Vec3 p = r[Math.min(r.length - 1, (int) at(i))];
            for (Entity e : heads(l, i == 0 ? "dke.ds.ha" : "dke.ds.hb")) e.setPos(p.x, p.y, p.z);
        }
    }

    private static List<? extends Entity> heads(ServerLevel l, String tag) {
        return l.getEntities(EntityType.MARKER, e -> e.getTags().contains(tag));
    }

    // ============================================================================================ geometria

    /**
     * DPB mod 1.0.30: figura al azar, girada al azar (de 18 en 18 grados, alineada con torres o huecos) y del mayor tamano que no
     * toque ninguna torre y quede sobre la isla / ejecutor: warn / forzar: /function dke:force/deathstrike
     */
    @SuppressWarnings("unchecked")
    private static List<double[]>[] build(ServerLevel l, RandomSource rnd) {
        int first = forced >= 0 ? forced : rnd.nextInt(FIGURES);
        forced = -1;
        for (int k = 0; k < FIGURES; k++) {
            List<double[]>[] f = figure((first + k) % FIGURES, rnd);
            int r0 = rnd.nextInt(20);
            for (double rad = FIG_MAX; rad >= FIG_MIN; rad -= 4) {
                for (int q = 0; q < 20; q += 5) {
                    double ph = ((r0 + q) % 20) * Math.PI / 10;
                    List<double[]> a = resample(place(f[0], rad, ph)), b = resample(place(f[1], rad, ph));
                    if (clear(l, a) && clear(l, b) && land(l, a) && land(l, b)) return new List[]{a, b};
                }
            }
        }
        List<double[]> a = new ArrayList<>(), b = new ArrayList<>();   // nunca deberia hacer falta: dos circulos
        arc(a, 30, 0, Math.PI * 2); arc(b, 18, Math.PI, Math.PI * 2);
        return new List[]{resample(a), resample(b)};
    }

    /** sobre la isla de principio a fin (en el vacio no hay donde dibujar la marca) */
    private static boolean land(ServerLevel l, List<double[]> p) {
        for (int k = 0; k < p.size(); k += 4) if (height(l, p.get(k)[0], p.get(k)[1]) <= l.getMinBuildHeight() + 4) return false;
        return true;
    }

    /** Escala (radio 1 -> rad) y gira una figura. */
    private static List<double[]> place(List<double[]> f, double rad, double ph) {
        List<double[]> out = new ArrayList<>(f.size());
        for (double[] p : f) out.add(rot(p[0] * rad, p[1] * rad, ph));
        return out;
    }

    static final int FIGURES = 12;
    private static int forced = -1;

    /** DPB mod 1.0.30: la proxima pasada usa la figura n (0-11) / ejecutor: /dpbhook deathstrike figure n / forzar: ese comando y /function dke:force/deathstrike */
    public static int force(int n) { forced = Math.floorMod(n, FIGURES); return 1; }

    /**
     * DPB mod 1.0.30: las 12 figuras del dibujo del usuario (capturas/pasted file.png), limpias y simetricas, en radio 1. Cada una son
     * 2 trazos continuos, uno por laser ([0] rojo, [1] negro); entre los dos forman la figura entera (los tramos que se repasan van
     * y vuelven por el mismo sitio) / ejecutor: build / forzar: /function dke:force/deathstrike
     */
    @SuppressWarnings("unchecked")
    static List<double[]>[] figure(int id, RandomSource rnd) {
        List<double[]> a = new ArrayList<>(), b = new ArrayList<>();
        double dir = rnd.nextBoolean() ? 1 : -1;
        switch (id) {
            case 0 -> { star(a, 5, 2, 1, dir); arc(b, 1, 0, -dir * 2 * Math.PI); }                       // pentagrama en un circulo
            case 1 -> { star(a, 7, 3, 1, dir); arc(b, 1, 0, -dir * 2 * Math.PI); }                       // estrella de 7 en un circulo
            case 2 -> {                                                                                  // doble espiral con su circulo
                for (int i = 0; i <= 400; i++) { double q = i / 400.0; polar(a, 0.08 + 0.92 * q, dir * q * 4 * Math.PI); }
                arc(a, 1, dir * 4 * Math.PI, dir * Math.PI);
                for (double[] p : a) b.add(new double[]{-p[0], -p[1]});
            }
            case 3 -> {                                                                                  // circulo con 3 circulos tangentes
                double r = 1 / (1 + 2 / Math.sqrt(3)), d = 2 * r / Math.sqrt(3);
                arc(a, 1, 0, dir * 2 * Math.PI);
                double[] t12 = tangent(d, 0, 1), t23 = tangent(d, 1, 2);
                circleFrom(b, d, 0, r, t12, dir * 2 * Math.PI);
                circleFrom(b, d, 1, r, t12, dir * sweep(d, 1, r, t12, t23, dir));
                circleFrom(b, d, 2, r, t23, dir * 2 * Math.PI);
                circleFrom(b, d, 1, r, t23, dir * (2 * Math.PI - sweep(d, 1, r, t12, t23, dir)));
            }
            case 4 -> {                                                                                  // rombo con circulo
                double[][] v = {{1, 0}, {0, 0.58}, {-1, 0}, {0, -0.58}, {1, 0}};
                for (double[] p : v) a.add(p);
                arc(b, 0.42, 0, dir * 2 * Math.PI);
            }
            case 5 -> {                                                                                  // cuadrado, circulo y rayos de esquina
                double c = 0.42;
                for (int i = 0; i <= 4; i++) polar(a, 1, Math.PI / 4 + dir * i * Math.PI / 2);
                for (int i = 0; i < 4; i++) {
                    double an = Math.PI / 4 + dir * i * Math.PI / 2;
                    polar(b, 1, an); polar(b, c, an);
                    arc(b, c, an, dir * Math.PI / 2);
                }
                polar(b, 1, Math.PI / 4);
            }
            case 6 -> {                                                                                  // hexagono en un circulo con radios
                arc(a, 1, 0, dir * 2 * Math.PI);
                for (int i = 0; i <= 6; i++) polar(a, 1, dir * i * Math.PI / 3);
                for (int i = 0; i < 6; i++) { b.add(new double[]{0, 0}); polar(b, 0.98, dir * i * Math.PI / 3 + Math.PI / 6); }
                b.add(new double[]{0, 0});
            }
            case 7 -> {                                                                                  // cuadrado rayado en diagonal
                double s = 0.7;
                double[][] sq = {{s, s}, {-s, s}, {-s, -s}, {s, -s}, {s, s}};
                for (double[] p : sq) a.add(p);
                int n = 7;
                for (int i = 1; i <= n; i++) {
                    double c = -2 * s + 4 * s * i / (n + 1);   // recta x + z = c dentro del cuadrado
                    double e = Math.min(s, c + s);
                    double[] p = {e, c - e}, q = {c - e, e};   // los dos extremos (la recta es simetrica respecto a x = z)
                    if ((i & 1) == 0) { b.add(p); b.add(q); } else { b.add(q); b.add(p); }
                }
            }
            case 8 -> {                                                                                  // estrella de 8 puntas y estrella {8/3}
                for (int i = 0; i <= 16; i++) polar(a, (i & 1) == 0 ? 1 : 0.5, dir * i * Math.PI / 8);
                star(b, 8, 3, 0.5, dir);
            }
            case 9 -> {                                                                                  // rombos uno dentro de otro
                double[] rs = {1, 0.75, 0.5, 0.25};
                for (int k = 0; k < 4; k++) {
                    List<double[]> o = (k & 1) == 0 ? a : b;
                    double base = (k & 1) == 0 ? 0 : Math.PI;
                    for (int i = 0; i <= 4; i++) polar(o, rs[k], base + dir * i * Math.PI / 2);
                }
            }
            case 10 -> {                                                                                 // triangulo con radios y circulo interior
                for (int i = 0; i <= 3; i++) polar(a, 1, Math.PI / 2 + dir * i * 2 * Math.PI / 3);
                for (int i = 0; i < 3; i++) {
                    double an = Math.PI / 2 + dir * i * 2 * Math.PI / 3;
                    polar(b, 0.98, an); polar(b, 0.3, an);
                    arc(b, 0.3, an, dir * 2 * Math.PI / 3);
                }
                polar(b, 0.98, Math.PI / 2);
            }
            default -> {                                                                                 // cruz con puntas de flecha (simetricas)
                for (int k = 0; k < 2; k++) {
                    List<double[]> o = k == 0 ? a : b;
                    double an = k * Math.PI / 2;
                    arrow(o, an + Math.PI); arrow(o, an);
                }
            }
        }
        return new List[]{a, b};
    }

    /** Estrella {n/m} de radio r en un solo trazo (n y m sin divisores comunes). */
    private static void star(List<double[]> out, int n, int m, double r, double dir) {
        for (int i = 0; i <= n; i++) polar(out, r, dir * i * m * 2 * Math.PI / n);
    }

    /** Brazo de la cruz: del centro a la punta en el angulo an, punta de flecha de dos lados y vuelta al centro. */
    private static void arrow(List<double[]> out, double an) {
        double[] tip = {Math.cos(an), Math.sin(an)};
        out.add(new double[]{0, 0}); out.add(tip);
        for (int s = -1; s <= 1; s += 2) {
            double back = an + Math.PI + s * 0.6;
            out.add(new double[]{tip[0] + Math.cos(back) * 0.3, tip[1] + Math.sin(back) * 0.3});
            out.add(tip);
        }
        out.add(new double[]{0, 0});
    }

    /** Punto donde se tocan los circulos interiores i y j (centros a distancia d, angulos 90 + 120k). */
    private static double[] tangent(double d, int i, int j) {
        double ai = Math.PI / 2 + i * 2 * Math.PI / 3, aj = Math.PI / 2 + j * 2 * Math.PI / 3;
        return new double[]{(Math.cos(ai) + Math.cos(aj)) * d / 2, (Math.sin(ai) + Math.sin(aj)) * d / 2};
    }

    /** Recorre el circulo interior i (radio r) desde el punto "from" un angulo sw. */
    private static void circleFrom(List<double[]> out, double d, int i, double r, double[] from, double sw) {
        double ai = Math.PI / 2 + i * 2 * Math.PI / 3, cx = Math.cos(ai) * d, cz = Math.sin(ai) * d;
        double a0 = Math.atan2(from[1] - cz, from[0] - cx);
        int n = 120;
        for (int k = 0; k <= n; k++) out.add(new double[]{cx + Math.cos(a0 + sw * k / n) * r, cz + Math.sin(a0 + sw * k / n) * r});
    }

    /** Angulo (positivo) que hay que girar en el circulo i, en el sentido dir, para ir del punto p al punto q. */
    private static double sweep(double d, int i, double r, double[] p, double[] q, double dir) {
        double ai = Math.PI / 2 + i * 2 * Math.PI / 3, cx = Math.cos(ai) * d, cz = Math.sin(ai) * d;
        double s = (Math.atan2(q[1] - cz, q[0] - cx) - Math.atan2(p[1] - cz, p[0] - cx)) * dir;
        while (s <= 0) s += 2 * Math.PI;
        return s;
    }

    private static void polar(List<double[]> out, double r, double a) { out.add(new double[]{Math.cos(a) * r, Math.sin(a) * r}); }

    private static void arc(List<double[]> out, double r, double from, double sweep) {
        int n = (int) Math.ceil(Math.abs(sweep) * r);
        for (int i = 0; i <= n; i++) polar(out, r, from + sweep * i / n);
    }

    private static double[] rot(double x, double z, double a) {
        return new double[]{x * Math.cos(a) - z * Math.sin(a), x * Math.sin(a) + z * Math.cos(a)};
    }

    /** Un punto por bloque de recorrido. */
    private static List<double[]> resample(List<double[]> in) {
        List<double[]> out = new ArrayList<>();
        out.add(in.get(0));
        double left = 1;
        for (int i = 0; i + 1 < in.size(); i++) {
            double[] a = in.get(i), b = in.get(i + 1);
            double len = Math.hypot(b[0] - a[0], b[1] - a[1]), at = left;
            for (; at <= len; at += 1) out.add(new double[]{a[0] + (b[0] - a[0]) * at / len, a[1] + (b[1] - a[1]) * at / len});
            left = at - len;
        }
        return out;
    }

    /** true si ni la ruta ni el haz que baja desde el centro entran en el circulo de exclusion de ninguna torre. */
    private static boolean clear(ServerLevel l, List<double[]> route) {
        for (double[] p : route) {
            double r2 = p[0] * p[0] + p[1] * p[1];
            if (r2 < MIN_R * MIN_R || r2 > MAX_R * MAX_R) return false;
            if (r2 < 1e-6) continue;   // 1.0.30: el centro (las figuras con radios pasan por el)
            for (EndSpike s : Pillars.spikes(l)) {
                double tx = s.getCenterX() + 0.5, tz = s.getCenterZ() + 0.5;
                double k = Math.max(0, Math.min(1, (tx * p[0] + tz * p[1]) / r2));
                double dx = tx - p[0] * k, dz = tz - p[1] * k;
                if (dx * dx + dz * dz < EXCLUDE * EXCLUDE) return false;
            }
        }
        return true;
    }

    private static int height(ServerLevel l, double x, double z) {
        return l.getHeight(Heightmap.Types.MOTION_BLOCKING_NO_LEAVES, (int) Math.floor(x + 0.5), (int) Math.floor(z + 0.5));
    }

    private static Vec3[] ground(ServerLevel l, List<double[]> r) {
        Vec3[] out = new Vec3[r.size()];
        double y = 64;
        for (int i = 0; i < out.length; i++) {
            double[] p = r.get(i);
            int h = height(l, p[0], p[1]);
            if (h > l.getMinBuildHeight() + 4) y = h;   // sobre un hueco se sigue a la altura anterior: la linea no se corta
            out[i] = new Vec3(p[0] + 0.5, y, p[1] + 0.5);
        }
        return out;
    }
}
