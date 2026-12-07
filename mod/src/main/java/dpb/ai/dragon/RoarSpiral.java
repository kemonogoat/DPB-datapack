package dpb.ai.dragon;

/**
 * Pilares de luz de The Final Roar (la invocacion de Prime al reves): pura matematica para que el servidor (dano) y el
 * cliente (dibujo) vean exactamente los mismos pilares sin mandar uno a uno. Todo nace en el anillo {@link #R0} (borde del
 * pilar de elevacion) y se aleja hasta {@link #RMAX}.
 * 1.0.2g: menos pilares por patron pero varios patrones que se cruzan (interferencia fuerte y aleatoria):
 * <ol>
 *   <li>espiral lenta (3 brazos);</li>
 *   <li>espiral rapida al reves (3 brazos) con desfase al azar en cada oleada;</li>
 *   <li>anillos de pilares que se expanden en momentos al azar y con velocidad al azar;</li>
 *   <li>radios rectos (2-4) que salen disparados con un giro pequeno al azar.</li>
 * </ol>
 * El azar sale de un hash del numero de oleada: igual en servidor y cliente.
 */
public final class RoarSpiral {
    public static final double R0 = 12, RMAX = 140, HIT = 1.1;

    private RoarSpiral() {}

    private static double rnd(int i, int g, int k) {
        long h = i * 0x9E3779B97F4A7C15L + g * 0xC2B2AE3D27D4EB4FL + k * 0x165667B19E3779F9L;
        h ^= h >>> 31; h *= 0xBF58476D1CE4E5B9L; h ^= h >>> 29;
        return (h >>> 11) * 0x1.0p-53;
    }

    /** Recorre los pilares vivos en el tick t (desde el inicio): fn(x, z, edad, id) relativos al centro. */
    public static void forEach(double t, Visitor fn) {
        if (t < 0) return;
        // 1: espiral lenta
        wave(t, 8, 0.42, (i, age, r, fn2) -> {
            for (int k = 0; k < 3; k++) fn2.at(r, i * 0.33 + k * Math.PI * 2 / 3 + 0.011 * age, k);
        }, 0, fn);
        // 2: espiral rapida al reves, desfase al azar
        wave(t, 11, 0.75, (i, age, r, fn2) -> {
            double off = rnd(i, 2, 0) * Math.PI * 2;
            for (int k = 0; k < 3; k++) fn2.at(r, off + k * Math.PI * 2 / 3 - 0.024 * age, k);
        }, 1, fn);
        // 3: anillos que se expanden (oleada cada 55 ticks, 60 % de las veces, velocidad al azar)
        int per3 = 55;
        int last = (int) Math.floor(t / per3);
        for (int i = Math.max(0, last - 8); i <= last; i++) {
            if (rnd(i, 3, 0) > 0.6) continue;
            double sp = 0.45 + rnd(i, 3, 1) * 0.5, age = t - i * per3 - rnd(i, 3, 2) * 30;
            if (age < 0) continue;
            double r = R0 + sp * age;
            if (r > RMAX) continue;
            int n = 12 + (int) (rnd(i, 3, 3) * 8);
            double off = rnd(i, 3, 4) * Math.PI * 2;
            for (int k = 0; k < n; k++) {
                double a = off + k * Math.PI * 2 / n;
                fn.at(Math.cos(a) * r, Math.sin(a) * r, age, 300000 + i * 64 + k);
            }
        }
        // 4: radios rectos que salen disparados (oleada cada 40 ticks)
        int per4 = 40;
        last = (int) Math.floor(t / per4);
        for (int i = Math.max(0, last - 6); i <= last; i++) {
            double age = t - i * per4, r = R0 + 0.65 * age;
            if (r > RMAX) continue;
            int n = 2 + (int) (rnd(i, 4, 0) * 3);
            double off = rnd(i, 4, 1) * Math.PI * 2, tw = (rnd(i, 4, 2) - 0.5) * 0.03;
            for (int k = 0; k < n; k++) {
                double a = off + k * Math.PI * 2 / n + tw * age;
                fn.at(Math.cos(a) * r, Math.sin(a) * r, age, 400000 + i * 8 + k);
            }
        }
    }

    private interface Arm { void at(double r, double a, int k); }
    private interface Shape { void put(int i, double age, double r, Arm arm); }

    /** Oleadas cada "period" ticks que salen a "speed" bloques/tick. */
    private static void wave(double t, int period, double speed, Shape shape, int group, Visitor fn) {
        int maxAge = (int) Math.ceil((RMAX - R0) / speed);
        int last = (int) Math.floor(t / period), first = Math.max(0, (int) Math.ceil((t - maxAge) / period));
        for (int i = first; i <= last; i++) {
            double age = t - i * period;
            if (age < 0) continue;
            double r = R0 + speed * age;
            final int wi = i;
            shape.put(i, age, r, (rr, a, k) -> fn.at(Math.cos(a) * rr, Math.sin(a) * rr, age, group * 100000 + wi * 8 + k));
        }
    }

    @FunctionalInterface
    public interface Visitor {
        void at(double x, double z, double age, int id);
    }
}
