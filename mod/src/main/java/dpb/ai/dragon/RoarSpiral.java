package dpb.ai.dragon;

/**
 * Espiral de pilares de luz de The Final Roar (la invocacion de Prime al reves): cada {@link #PERIOD} ticks nacen
 * {@link #ARMS} pilares a {@link #R0} bloques del centro (lejos del dragon) y se alejan girando. Es pura matematica para que
 * el servidor (dano) y el cliente (dibujo) vean exactamente los mismos pilares sin mandar uno a uno.
 */
public final class RoarSpiral {
    public static final int PERIOD = 5, ARMS = 4;
    public static final double R0 = 12, SPEED = 0.42, TWIST = 0.011, STEP = 0.33, RMAX = 140, HIT = 1.1;
    public static final int MAX_AGE = (int) Math.ceil((RMAX - R0) / SPEED);

    private RoarSpiral() {}

    /** Recorre los pilares vivos en el tick t (desde el inicio): fn(x, z, edad) relativos al centro. */
    public static void forEach(double t, Visitor fn) {
        int last = (int) Math.floor(t / PERIOD), first = Math.max(0, (int) Math.ceil((t - MAX_AGE) / PERIOD));
        for (int i = first; i <= last; i++) {
            double age = t - i * PERIOD;
            if (age < 0) continue;
            double r = R0 + SPEED * age;
            for (int k = 0; k < ARMS; k++) {
                double a = i * STEP + k * (Math.PI * 2 / ARMS) + TWIST * age;
                fn.at(Math.cos(a) * r, Math.sin(a) * r, age, i * ARMS + k);
            }
        }
    }

    @FunctionalInterface
    public interface Visitor {
        void at(double x, double z, double age, int id);
    }
}
