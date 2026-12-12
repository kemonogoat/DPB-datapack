package dpb.island;

import net.minecraft.core.BlockPos;
import net.minecraft.core.particles.ParticleTypes;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.world.level.block.state.BlockState;

import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;

/**
 * DPB mod 1.0.6: bloques temporales de los ataques (magma de las ruedas de EYE DASH, lava de los discos/shurikens de
 * FURIOUS DISK). Antes las funciones guardaban el bloque con clone en y=2 y un marcador lo devolvia; si el marcador moria
 * (fin del ataque, reset) el magma se quedaba para siempre. Aqui el mod recuerda el bloque original y lo devuelve a su
 * tiempo (15 s) o al momento con {@link #restoreAll} (reset de la isla, /dpb reset, force/end_reset, fin de la pelea).
 * Uso desde las funciones: /dpbhook tempblock <pos> <bloque> <ticks>, /dpbhook tempblock clear.
 */
public final class TempBlocks {
    private TempBlocks() {}

    private static final class T { BlockState orig, put; int left; }
    private static final Map<Long, T> MAP = new LinkedHashMap<>();

    /** Pone b en pos durante ticks; si ya hay uno temporal ahi solo renueva el tiempo. */
    public static boolean put(ServerLevel l, BlockPos pos, BlockState b, int ticks) {
        long k = pos.asLong();
        T t = MAP.get(k);
        if (t != null) { t.left = Math.max(t.left, ticks); return false; }
        if (MAP.size() > 4000) return false;
        t = new T();
        t.orig = l.getBlockState(pos);
        t.put = b;
        t.left = ticks;
        MAP.put(k, t);
        l.setBlock(pos, b, 2);
        return true;
    }

    public static void tick(ServerLevel l) {
        if (MAP.isEmpty()) return;
        for (Iterator<Map.Entry<Long, T>> it = MAP.entrySet().iterator(); it.hasNext(); ) {
            Map.Entry<Long, T> e = it.next();
            T t = e.getValue();
            if (--t.left > 0) continue;
            BlockPos p = BlockPos.of(e.getKey());
            restore(l, p, t);
            l.sendParticles(ParticleTypes.SMOKE, p.getX() + 0.5, p.getY() + 1.0, p.getZ() + 0.5, 4, 0.3, 0.1, 0.3, 0.01);
            it.remove();
        }
    }

    /** Devuelve ya todos los bloques originales. */
    public static void restoreAll(ServerLevel l) {
        for (Map.Entry<Long, T> e : MAP.entrySet()) restore(l, BlockPos.of(e.getKey()), e.getValue());
        MAP.clear();
    }

    private static void restore(ServerLevel l, BlockPos p, T t) {
        // solo si sigue el bloque que pusimos (si el terreno cambio entretanto, no se pisa)
        if (l.getBlockState(p).is(t.put.getBlock())) l.setBlock(p, t.orig, 2);
    }
}
