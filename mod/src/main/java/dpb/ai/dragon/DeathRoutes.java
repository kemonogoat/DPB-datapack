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
 * DPB mod 1.0.17: rutas de los 2 lasers del DEATHSTRIKE. Cada pasada es un patron simetrico al azar (circulos, rosas, estrellas,
 * espirografos, espirales, zigzag radial o dos figuras enlazadas) que dibuja un laser mientras el otro hace su reflejo o su media
 * vuelta. Ninguna ruta entra en el circulo de exclusion de una torre ni hace que el haz (del centro al suelo) lo cruce.
 * Desde las funciones (ds/*): /dpbhook deathstrike warn | fire | step | clear.
 */
public final class DeathRoutes {
    /** Bloques por tick: antes entre 2,6 y 3,3 en las rectas y mucho mas en la espiral. */
    public static final double SPEED = 2.2;
    /** Radio de exclusion de cada torre (las piezas ocupan 19x19 y los cristales de alrededor 7 mas). */
    static final double EXCLUDE = 13;
    private static final double MIN_R = 9, MAX_R = 92, MIN_LEN = 170, MAX_LEN = 300;

    private static Vec3[][] routes;      // [0] rojo, [1] negro: un punto por bloque, ya sobre el terreno
    private static double progress;

    private DeathRoutes() {}

    // ============================================================================================ ordenes de las funciones

    /** Crea las 2 rutas y manda la marca del suelo completa. */
    public static int warn(ServerLevel l) {
        List<double[]> a = build(l, l.random);
        boolean mirror = l.random.nextBoolean();
        double ax = l.random.nextInt(10) * Math.PI / 10;   // ejes de simetria del anillo de torres
        double c2 = Math.cos(2 * ax), s2 = Math.sin(2 * ax);
        List<double[]> b = new ArrayList<>(a.size());
        for (double[] p : a) b.add(mirror ? new double[]{p[0] * c2 + p[1] * s2, p[0] * s2 - p[1] * c2} : new double[]{-p[0], -p[1]});
        if (!clear(l, b)) { b.clear(); for (double[] p : a) b.add(new double[]{-p[0], -p[1]}); }
        routes = new Vec3[][]{ground(l, a), ground(l, b)};
        progress = 0;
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
        progress += SPEED;
        move(l);
        for (int i = 0; i < 2; i++) PacketDistributor.sendToPlayersInDimension(l, RoutePayload.beam(i, (float) progress, top));
        if (progress < routes[0].length - 1) return 1;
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

    private static void move(ServerLevel l) {
        for (int i = 0; i < 2; i++) {
            Vec3[] r = routes[i];
            Vec3 p = r[Math.min(r.length - 1, (int) progress)];
            for (Entity e : heads(l, i == 0 ? "dke.ds.ha" : "dke.ds.hb")) e.setPos(p.x, p.y, p.z);
        }
    }

    private static List<? extends Entity> heads(ServerLevel l, String tag) {
        return l.getEntities(EntityType.MARKER, e -> e.getTags().contains(tag));
    }

    // ============================================================================================ geometria

    private static List<double[]> build(ServerLevel l, RandomSource rnd) {
        for (int i = 0; i < 400; i++) {
            List<double[]> p = resample(pattern(rnd));
            if (p.size() < MIN_LEN || p.size() > MAX_LEN || !clear(l, p)) continue;
            // sobre la isla de principio a fin (en el vacio no hay donde dibujar la marca)
            boolean land = true;
            for (int k = 0; k < p.size() && land; k += 4) land = height(l, p.get(k)[0], p.get(k)[1]) > l.getMinBuildHeight() + 4;
            if (land) return p;
        }
        List<double[]> p = new ArrayList<>();   // nunca deberia hacer falta: dos circulos enlazados por dentro de las torres
        arc(p, 44, 0, Math.PI * 1.5); arc(p, 24, Math.PI * 1.5, -Math.PI);
        return resample(p);
    }

    /** Figura al azar como polilinea alrededor del centro. */
    static List<double[]> pattern(RandomSource rnd) {
        List<double[]> p = new ArrayList<>();
        double phase = rnd.nextInt(20) * Math.PI / 10, dir = rnd.nextBoolean() ? 1 : -1;   // alineada con torres o con huecos
        switch (rnd.nextInt(8)) {
            case 0 -> {   // rosa de k petalos
                int k = 2 + rnd.nextInt(5);
                double in = 12 + rnd.nextInt(14), out = in + 14 + rnd.nextInt(34);
                for (int i = 0; i <= 720; i++) polar(p, (in + out) / 2 + (out - in) / 2 * Math.cos(k * i * Math.PI / 360), phase + dir * i * Math.PI / 360);
            }
            case 1 -> {   // estrella {n/m}: solo rectas
                int[] nm = {52, 72, 73, 83, 92, 94};   // n y m sin divisores comunes: un solo trazo
                int c = nm[rnd.nextInt(nm.length)], n = c / 10, m = c % 10;
                double r = 30 + rnd.nextInt(20);
                for (int i = 0; i <= n; i++) polar(p, r, phase + dir * i * m * 2 * Math.PI / n);
            }
            case 2 -> {   // dos circulos enlazados por una recta radial
                double r1 = 14 + rnd.nextInt(12), r2 = 36 + rnd.nextInt(14);
                arc(p, r1, phase, dir * 2 * Math.PI);
                arc(p, r2, phase, dir * Math.PI * (0.5 + 0.25 * rnd.nextInt(3)));
            }
            case 3 -> {   // espiral
                double turns = 1.5 + rnd.nextInt(3) * 0.5, r0 = 12, r1 = 40 + rnd.nextInt(10);
                boolean inward = rnd.nextBoolean();
                for (int i = 0; i <= 300; i++) {
                    double q = i / 300.0;
                    polar(p, inward ? r1 + (r0 - r1) * q : r0 + (r1 - r0) * q, phase + dir * q * turns * 2 * Math.PI);
                }
            }
            case 4 -> {   // zigzag radial de 2n puntas
                int n = 4 + rnd.nextInt(5);
                double in = 14 + rnd.nextInt(12), out = 38 + rnd.nextInt(36);
                for (int i = 0; i <= 2 * n; i++) polar(p, (i & 1) == 0 ? in : out, phase + dir * i * Math.PI / n);
            }
            case 5 -> {   // espirografo
                int k = 3 + rnd.nextInt(4);
                double a = 24 + rnd.nextInt(12), b = 8 + rnd.nextInt(12);
                for (int i = 0; i <= 720; i++) {
                    double t = i * Math.PI / 360;
                    double x = a * Math.cos(t) + b * Math.cos((k + 1) * t), z = a * Math.sin(t) + b * Math.sin((k + 1) * t);
                    p.add(rot(x, dir * z, phase));
                }
            }
            case 6 -> {   // poligono y, por dentro, su circulo
                int n = 3 + rnd.nextInt(4);
                double r = 42 + rnd.nextInt(8), in = Math.max(12, r * Math.cos(Math.PI / n) * 0.75);
                for (int i = 0; i <= n; i++) polar(p, r, phase + dir * i * 2 * Math.PI / n);
                arc(p, in, phase, dir * 2 * Math.PI);
            }
            default -> {  // almenas: arcos que saltan entre dos radios
                int n = 3 + rnd.nextInt(3);
                double in = 18 + rnd.nextInt(8), out = 36 + rnd.nextInt(14), step = Math.PI / n;
                for (int i = 0; i < 2 * n; i++) arc(p, (i & 1) == 0 ? in : out, phase + dir * i * step, dir * step);
            }
        }
        return p;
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
