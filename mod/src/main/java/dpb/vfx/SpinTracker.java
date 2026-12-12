package dpb.vfx;

import net.minecraft.server.level.ServerLevel;
import net.minecraft.world.entity.Entity;
import net.neoforged.neoforge.network.PacketDistributor;

import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;

/**
 * Aros de /dpbvfx spin. Los marcadores de las funciones (centro de los discos, ruedas del eye dash) no llegan al cliente, asi
 * que el servidor manda cada tick la posicion y el giro de cada entidad seguida mientras le quede vida.
 */
public final class SpinTracker {
    private record Track(Entity e, int mode, float r, int color) {}
    private static final Map<Integer, Track> TRACKS = new HashMap<>();
    private static final Map<Integer, Integer> LEFT = new HashMap<>();

    private SpinTracker() {}

    /** DPB mod 1.0.20: 4 = ojo del eye dash, 5 = rueda del eye dash (aro, cuadrados y ojo; z2 = tamano de 0 a 1). */
    public static final int EYE = 4, EYEWHEEL = 5;

    /** DPB mod 1.0.20: tamano de la rueda segun su estado (dke.edh 1 formandose, 2 cargando 96 ticks; luego entera): crece
     *  mientras le llegan los orbes de colores. Ejecutor: servidor (tick). Forzar: /function dke:force/eye_dash */
    private static double grow(Entity e) {
        int st = dpb.core.Scores.get(e, "dke.edh", 4), t = dpb.core.Scores.get(e, "dke.edht", 0);
        if (st == 1) return 0.15 * Math.min(1, t / 22.0);
        if (st == 2) return 0.15 + 0.85 * Math.min(1, t / 80.0);
        return 1;
    }

    static void put(Entity e, int mode, float r, int color, int life) {
        TRACKS.put(e.getId(), new Track(e, mode, r, color));
        LEFT.put(e.getId(), life);
    }

    public static void tick() {
        if (TRACKS.isEmpty()) return;
        for (Iterator<Map.Entry<Integer, Track>> it = TRACKS.entrySet().iterator(); it.hasNext(); ) {
            var en = it.next();
            Track t = en.getValue();
            int left = LEFT.merge(en.getKey(), -1, Integer::sum);
            if (left < 0 || t.e.isRemoved()) { LEFT.remove(en.getKey()); it.remove(); continue; }
            Entity e = t.e;
            PacketDistributor.sendToPlayersNear((ServerLevel) e.level(), null, e.getX(), e.getY(), e.getZ(), 160,
                    new VfxPayload(VfxPayload.SPIN, e.getId(), e.getX(), e.getY(), e.getZ(), t.mode, e.getYRot(), t.mode == EYEWHEEL ? grow(e) : 1, t.color, t.r, 4, 0, 0));
        }
    }
}
