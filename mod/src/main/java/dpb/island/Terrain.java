package dpb.island;

import net.minecraft.core.BlockPos;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.util.Mth;
import net.minecraft.world.level.block.Blocks;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.level.levelgen.feature.SpikeFeature.EndSpike;

import java.util.Arrays;
import java.util.List;

/**
 * Relieve de la isla central en el reinicio. Primero se mide el suelo natural de cada columna ({@link #survey}); luego
 * {@link #plan} calcula la altura buscada y {@link #apply} la construye columna a columna (repartido en ticks por Garden):
 * <ul>
 *   <li>centro (hasta radio 16) siempre en y{@value IslandLayout#CENTER_Y};</li>
 *   <li>junto a cada pilar, suelo en y{@value Pillars#TOP_Y} para que la base de YUNG quede a ras;</li>
 *   <li>resto: el relieve natural suavizado (media de un cuadrado de 25x25), que se va mezclando con el centro.</li>
 * </ul>
 * La silueta de la isla no cambia: solo se tocan columnas que ya tienen suelo (y los huecos del centro).
 */
final class Terrain {
    private static final int R = IslandLayout.GARDEN_RADIUS;
    private static final int W = 2 * R + 1;
    private static final int BLUR = 12;
    private static final int NONE = Integer.MIN_VALUE;
    /** Dentro de este radio manda CenterSpike (portal, borde y cuenco). */
    private static final double SPIKE_ZONE = CenterSpike.RIM + 1.0;

    private final int[] natural = new int[W * W];
    private final int[] target = new int[W * W];

    Terrain() {
        Arrays.fill(natural, NONE);
        Arrays.fill(target, NONE);
    }

    private static int idx(int x, int z) {
        return (x + R) * W + (z + R);
    }

    /** Guarda el suelo natural de la columna (despues de quitar arboles y adornos). */
    void survey(ServerLevel l, int x, int z) {
        natural[idx(x, z)] = IslandLayout.groundY(l, x, z, 130);
    }

    /** Calcula la altura buscada de todas las columnas (un solo calculo, sin tocar el mundo). */
    void plan(List<EndSpike> spikes) {
        // tablas de sumas para la media de las columnas con suelo
        long[] sum = new long[(W + 1) * (W + 1)];
        int[] cnt = new int[(W + 1) * (W + 1)];
        for (int i = 0; i < W; i++) {
            for (int j = 0; j < W; j++) {
                int v = natural[i * W + j];
                int k = (i + 1) * (W + 1) + (j + 1);
                sum[k] = sum[k - 1] + sum[k - (W + 1)] - sum[k - (W + 1) - 1] + (v == NONE ? 0 : v);
                cnt[k] = cnt[k - 1] + cnt[k - (W + 1)] - cnt[k - (W + 1) - 1] + (v == NONE ? 0 : 1);
            }
        }
        for (int i = 0; i < W; i++) {
            for (int j = 0; j < W; j++) {
                int x = i - R, z = j - R;
                double r = Math.sqrt(x * x + z * z);
                if (r > R || r <= SPIKE_ZONE) continue;
                int nat = natural[i * W + j];
                if (nat == NONE && r > 40) continue;
                int i0 = Math.max(0, i - BLUR), i1 = Math.min(W, i + BLUR + 1), j0 = Math.max(0, j - BLUR), j1 = Math.min(W, j + BLUR + 1);
                int c = cnt[i1 * (W + 1) + j1] - cnt[i0 * (W + 1) + j1] - cnt[i1 * (W + 1) + j0] + cnt[i0 * (W + 1) + j0];
                long s = sum[i1 * (W + 1) + j1] - sum[i0 * (W + 1) + j1] - sum[i1 * (W + 1) + j0] + sum[i0 * (W + 1) + j0];
                double smooth = c > 0 ? (double) s / c : IslandLayout.CENTER_Y;
                double w = smoothstep(16, 100, r);
                double t = IslandLayout.CENTER_Y * (1 - w) + smooth * w;
                for (EndSpike sp : spikes) {
                    double dp = Math.sqrt(Mth.square(x - sp.getCenterX()) + Mth.square(z - sp.getCenterZ()));
                    double wp = 1 - smoothstep(IslandLayout.PILLAR_FOOTPRINT, IslandLayout.PILLAR_FOOTPRINT + 14, dp);
                    if (wp > 0) t = t * (1 - wp) + IslandLayout.PILLAR_GROUND_Y * wp;
                }
                target[i * W + j] = (int) Math.round(t);
            }
        }
    }

    /** Sube o baja la columna hasta su altura buscada. */
    void apply(ServerLevel l, int x, int z) {
        int t = target[idx(x, z)];
        if (t == NONE) return;
        int nat = natural[idx(x, z)];
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos(x, 0, z);
        BlockState stone = Blocks.END_STONE.defaultBlockState();
        if (nat == NONE) {
            // hueco en el centro: tapon de end stone
            for (int y = t - 6; y <= t; y++) l.setBlock(p.setY(y), stone, 2 | 16);
            return;
        }
        if (t > nat) {
            for (int y = nat + 1; y <= t; y++) {
                p.setY(y);
                if (IslandLayout.isSoft(l.getBlockState(p))) l.setBlock(p, stone, 2 | 16);
            }
        } else if (t < nat) {
            for (int y = nat; y > t; y--) {
                p.setY(y);
                BlockState s = l.getBlockState(p);
                if (IslandLayout.isGround(s) || IslandLayout.isSoft(s)) l.setBlock(p, Blocks.AIR.defaultBlockState(), 2 | 16);
            }
            // lo que quedaba encima (flores, pasto) ya no tiene suelo
            p.setY(nat + 1);
            if (IslandLayout.isSoft(l.getBlockState(p)) && !l.getBlockState(p).isAir()) l.setBlock(p, Blocks.AIR.defaultBlockState(), 2 | 16);
        }
    }

    private static double smoothstep(double a, double b, double v) {
        double t = Mth.clamp((v - a) / (b - a), 0, 1);
        return t * t * (3 - 2 * t);
    }
}
