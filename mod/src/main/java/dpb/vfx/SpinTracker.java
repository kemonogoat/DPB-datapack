package dpb.vfx;

import net.minecraft.server.level.ServerLevel;
import net.minecraft.world.entity.Entity;
import net.neoforged.neoforge.network.PacketDistributor;

import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;

/**
 * Aros de /dpbvfx spin. Los marcadores del datapack (centro de los discos, ruedas del eye dash) no llegan al cliente, asi
 * que el servidor manda cada tick la posicion y el giro de cada entidad seguida mientras le quede vida.
 */
public final class SpinTracker {
    private record Track(Entity e, int mode, float r, int color) {}
    private static final Map<Integer, Track> TRACKS = new HashMap<>();
    private static final Map<Integer, Integer> LEFT = new HashMap<>();

    private SpinTracker() {}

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
                    new VfxPayload(VfxPayload.SPIN, e.getId(), e.getX(), e.getY(), e.getZ(), t.mode, e.getYRot(), 0, t.color, t.r, 4, 0, 0));
        }
    }
}
