package dpb.island;

import net.minecraft.core.BlockPos;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.world.level.block.Blocks;
import net.minecraft.world.level.block.state.BlockState;

/**
 * El portal de salida (sustituye al podio de vanilla, lo llama EndDragonFightMixin.spawnExitPortal):
 * pincho de bedrock en el centro con la punta a {@link IslandLayout#SPIKE_HEIGHT} bloques sobre el portal (y80 con el
 * portal en y64, donde queda el huevo), anillo de portal entre radio 3,5 y 6 y borde de bedrock hasta 7,5.
 * El datapack cuenta con esta forma: el ojo de inicio y la invocacion se colocan con "over motion_blocking" en el centro.
 */
public final class CenterSpike {
    public static final double SPIKE_BASE = 3.0;
    public static final double RING_IN = 3.5;
    public static final double RING_OUT = 6.0;
    public static final double RIM = 7.5;

    private CenterSpike() {}

    public static void place(ServerLevel level, BlockPos portal, boolean active) {
        int px = portal.getX(), py = portal.getY(), pz = portal.getZ();
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        BlockState bedrock = Blocks.BEDROCK.defaultBlockState();
        int r = (int) Math.ceil(RIM) + 1;
        for (int dx = -r; dx <= r; dx++) {
            for (int dz = -r; dz <= r; dz++) {
                double d = Math.sqrt(dx * dx + dz * dz);
                if (d > RIM + 1.0) continue;
                int x = px + dx, z = pz + dz;
                // por encima: aire (menos el pincho)
                for (int y = py + 1; y <= py + IslandLayout.SPIKE_HEIGHT + 24; y++) {
                    p.set(x, y, z);
                    BlockState want = d <= spikeRadius(y - py) ? bedrock : null;
                    if (want != null) level.setBlock(p, want, 2);
                    else if (d <= RIM && !level.getBlockState(p).isAir() && !level.getBlockState(p).is(Blocks.DRAGON_EGG)) level.setBlock(p, Blocks.AIR.defaultBlockState(), 2);
                }
                if (d > RIM) continue;
                // nivel del portal
                p.set(x, py, z);
                if (d <= RING_IN) level.setBlock(p, bedrock, 2);
                else if (d <= RING_OUT) level.setBlock(p, active ? Blocks.END_PORTAL.defaultBlockState() : Blocks.AIR.defaultBlockState(), 2);
                else level.setBlock(p, bedrock, 2);
                // cuenco de bedrock y cimiento de end stone que llega hasta la isla (sin huecos debajo)
                level.setBlock(p.set(x, py - 1, z), bedrock, 2);
                for (int y = py - 2; y >= py - 6; y--) {
                    p.set(x, y, z);
                    if (IslandLayout.isSoft(level.getBlockState(p))) level.setBlock(p, Blocks.END_STONE.defaultBlockState(), 2);
                }
            }
        }
    }

    /** Radio del pincho a una altura h sobre el portal: ancho abajo y fino arriba (punta de 1 bloque). */
    static double spikeRadius(int h) {
        if (h < 0 || h > IslandLayout.SPIKE_HEIGHT) return -1;
        double t = h / (double) IslandLayout.SPIKE_HEIGHT;
        return 0.5 + (SPIKE_BASE - 0.5) * Math.pow(1.0 - t, 1.3);
    }

    /**
     * Nivel del portal para una isla sin portal guardado: mediana del suelo natural en un circulo de radio 10
     * (no mira el centro, donde puede haber un podio o una torre de otro mod).
     */
    public static int findPortalY(ServerLevel level) {
        int[] gs = new int[8];
        int n = 0;
        for (int k = 0; k < 8; k++) {
            double a = k * Math.PI / 4;
            int g = IslandLayout.groundY(level, (int) Math.round(10 * Math.cos(a)), (int) Math.round(10 * Math.sin(a)), 120);
            if (g != Integer.MIN_VALUE) gs[n++] = g;
        }
        if (n == 0) return 64;
        java.util.Arrays.sort(gs, 0, n);
        return gs[n / 2];
    }
}
