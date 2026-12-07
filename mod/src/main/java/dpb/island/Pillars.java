package dpb.island;

import com.google.common.collect.Lists;
import it.unimi.dsi.fastutil.ints.IntArrayList;
import net.minecraft.Util;
import net.minecraft.core.BlockPos;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.util.Mth;
import net.minecraft.util.RandomSource;
import net.minecraft.world.entity.boss.enderdragon.EndCrystal;
import net.minecraft.world.level.ServerLevelAccessor;
import net.minecraft.world.level.block.Blocks;
import net.minecraft.world.level.block.RotatedPillarBlock;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.level.levelgen.feature.Feature;
import net.minecraft.world.level.levelgen.feature.SpikeFeature.EndSpike;
import net.minecraft.world.level.levelgen.feature.configurations.SpikeConfiguration;
import net.minecraft.world.phys.AABB;

import java.util.Arrays;
import java.util.List;
import java.util.concurrent.ConcurrentHashMap;
import java.util.stream.IntStream;

/**
 * Los 10 pilares de obsidiana a radio {@link IslandLayout#PILLAR_RING}. Sustituyen a los de vanilla en TODO el juego
 * (generacion del mundo, cristales del combate, reaparicion): SpikeFeatureMixin devuelve {@link #spikesFor(long)}.
 * Alturas, grosores y jaulas de hierro siguen la regla de vanilla (misma variedad por semilla), solo cambia el radio.
 */
public final class Pillars {
    private static final ConcurrentHashMap<Long, List<EndSpike>> CACHE = new ConcurrentHashMap<>();

    private Pillars() {}

    /** Misma tirada que SpikeFeature.SpikeCacheLoader, a radio 64. {@code key} = (semilla del mundo mezclada) & 65535. */
    public static List<EndSpike> spikesFor(long key) {
        return CACHE.computeIfAbsent(key, k -> {
            IntArrayList order = Util.toShuffledList(IntStream.range(0, IslandLayout.PILLARS), RandomSource.create(k));
            List<EndSpike> list = Lists.newArrayList();
            for (int i = 0; i < IslandLayout.PILLARS; i++) {
                double a = 2.0 * (-Math.PI + (Math.PI / 10) * i);
                int x = Mth.floor(IslandLayout.PILLAR_RING * Math.cos(a));
                int z = Mth.floor(IslandLayout.PILLAR_RING * Math.sin(a));
                int l = order.getInt(i);
                list.add(new EndSpike(x, z, 2 + l / 3, 76 + l * 3, l == 1 || l == 2));
            }
            return List.copyOf(list);
        });
    }

    /** Clave de cache igual que la de vanilla para este mundo. */
    public static long keyFor(long worldSeed) {
        return RandomSource.create(worldSeed).nextLong() & 65535L;
    }

    public static List<EndSpike> spikes(ServerLevel end) {
        return spikesFor(keyFor(end.getSeed()));
    }

    // ------------------------------------------------------------------------------------------------ construir

    /** Pone de nuevo los 10 pilares (con su decoracion); con {@code crystals} = false quita el cristal y el fuego de la punta. */
    public static void rebuildAll(ServerLevel end, boolean crystals) {
        RandomSource r = end.getRandom();
        for (EndSpike s : spikes(end)) {
            BlockPos origin = new BlockPos(s.getCenterX(), 45, s.getCenterZ());
            end.getChunk(origin); // carga el chunk del pilar
            Feature.END_SPIKE.place(new SpikeConfiguration(false, List.of(s), null), end, end.getChunkSource().getGenerator(), r, origin);
            if (!crystals) {
                for (EndCrystal c : end.getEntitiesOfClass(EndCrystal.class, s.getTopBoundingBox())) c.discard();
                BlockPos top = new BlockPos(s.getCenterX(), s.getHeight() + 1, s.getCenterZ());
                if (end.getBlockState(top).is(Blocks.FIRE)) end.removeBlock(top, false);
            }
        }
    }

    /**
     * Decoracion de un pilar recien puesto (generacion del mundo y reconstruccion): zocalo de ladrillo de end que sigue el
     * suelo columna a columna, 4 postes de purpur con varas del End y vetas de obsidiana llorosa. Lo llama SpikeFeatureMixin.
     */
    public static void decorate(ServerLevelAccessor level, EndSpike s, RandomSource r) {
        int cx = s.getCenterX(), cz = s.getCenterZ(), rad = s.getRadius(), top = s.getHeight();
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        int reach = rad + 4;
        for (int dx = -reach; dx <= reach; dx++) {
            for (int dz = -reach; dz <= reach; dz++) {
                double d = Math.sqrt(dx * dx + dz * dz);
                if (d <= rad + 0.5 || d > rad + 2.5) continue;
                int g = IslandLayout.groundY(level, cx + dx, cz + dz, top);
                if (g == Integer.MIN_VALUE || g < top - 80) continue;
                p.set(cx + dx, g, cz + dz);
                level.setBlock(p, Blocks.END_STONE_BRICKS.defaultBlockState(), 2);
                if (d <= rad + 1.5) {
                    // zocalo: un bloque mas alto pegado al pilar
                    p.setY(g + 1);
                    if (IslandLayout.isSoft(level.getBlockState(p))) level.setBlock(p, Blocks.END_STONE_BRICKS.defaultBlockState(), 2);
                }
                p.setY(g + 1);
                if (d > rad + 1.5 && IslandLayout.isSoft(level.getBlockState(p)) && r.nextInt(5) == 0) {
                    level.setBlock(p, Blocks.END_STONE_BRICK_SLAB.defaultBlockState(), 2);
                }
            }
        }
        // 4 postes de purpur con una vara del End (giro al azar por pilar)
        double phase = r.nextDouble() * Math.PI / 2;
        for (int k = 0; k < 4; k++) {
            double a = phase + k * Math.PI / 2;
            int x = cx + Mth.floor((rad + 3.5) * Math.cos(a) + 0.5), z = cz + Mth.floor((rad + 3.5) * Math.sin(a) + 0.5);
            int g = IslandLayout.groundY(level, x, z, top);
            if (g == Integer.MIN_VALUE || g < top - 80) continue;
            boolean free = true;
            for (int y = 1; y <= 4; y++) if (!IslandLayout.isSoft(level.getBlockState(p.set(x, g + y, z)))) free = false;
            if (!free) continue;
            BlockState pillar = Blocks.PURPUR_PILLAR.defaultBlockState().setValue(RotatedPillarBlock.AXIS, net.minecraft.core.Direction.Axis.Y);
            for (int y = 1; y <= 3; y++) level.setBlock(p.set(x, g + y, z), pillar, 2);
            level.setBlock(p.set(x, g + 4, z), Blocks.END_ROD.defaultBlockState(), 2);
        }
        // vetas de obsidiana llorosa en la cara del pilar
        for (int y = top - 70; y < top - 1; y++) {
            for (int dx = -rad; dx <= rad; dx++) {
                for (int dz = -rad; dz <= rad; dz++) {
                    if (r.nextInt(28) != 0) continue;
                    double d2 = dx * dx + dz * dz;
                    if (d2 > rad * rad + 1 || d2 < (rad - 1) * (rad - 1)) continue;
                    p.set(cx + dx, y, cz + dz);
                    if (level.getBlockState(p).is(Blocks.OBSIDIAN)) level.setBlock(p, Blocks.CRYING_OBSIDIAN.defaultBlockState(), 2);
                }
            }
        }
    }

    // ------------------------------------------------------------------------------------------------ limpiar

    /** Material de pilares viejos (vanilla, YUNG's Better End Island, BEI DPB y los nuestros). */
    static boolean isPillarJunk(BlockState s) {
        return s.is(Blocks.OBSIDIAN) || s.is(Blocks.CRYING_OBSIDIAN) || s.is(Blocks.IRON_BARS) || s.is(Blocks.BEDROCK)
                || s.is(Blocks.FIRE) || s.is(Blocks.END_STONE_BRICKS) || s.is(Blocks.END_STONE_BRICK_STAIRS)
                || s.is(Blocks.END_STONE_BRICK_SLAB) || s.is(Blocks.END_STONE_BRICK_WALL) || s.is(Blocks.PURPUR_BLOCK)
                || s.is(Blocks.PURPUR_PILLAR) || s.is(Blocks.PURPUR_STAIRS) || s.is(Blocks.PURPUR_SLAB) || s.is(Blocks.END_ROD)
                || s.is(Blocks.CHAIN) || s.is(Blocks.MAGMA_BLOCK);
    }

    /**
     * Quita los pilares en las posiciones de vanilla (radio 42), BEI DPB (54) y las nuestras (64): por encima del suelo
     * queda aire y por dentro de la isla vuelve el end stone (asi no quedan agujeros ni columnas colgando).
     */
    public static void clearAll(ServerLevel end) {
        for (int ring : new int[]{42, 54, IslandLayout.PILLAR_RING}) {
            for (int i = 0; i < IslandLayout.PILLARS; i++) {
                double a = 2.0 * (-Math.PI + (Math.PI / 10) * i);
                clearAround(end, Mth.floor(ring * Math.cos(a)), Mth.floor(ring * Math.sin(a)), 9);
            }
        }
        for (EndCrystal c : end.getEntitiesOfClass(EndCrystal.class, new AABB(-100, 0, -100, 100, 256, 100))) c.discard();
    }

    private static void clearAround(ServerLevel end, int cx, int cz, int rad) {
        end.getChunk(new BlockPos(cx, 0, cz));
        // suelo de referencia: mediana del suelo en un circulo justo por fuera
        int[] gs = new int[12];
        int n = 0;
        for (int k = 0; k < 12; k++) {
            double a = k * Math.PI / 6;
            int g = IslandLayout.groundY(end, cx + Mth.floor((rad + 2) * Math.cos(a)), cz + Mth.floor((rad + 2) * Math.sin(a)), 140);
            if (g != Integer.MIN_VALUE) gs[n++] = g;
        }
        if (n == 0) return;
        Arrays.sort(gs, 0, n);
        int gref = gs[n / 2];
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos(), q = new BlockPos.MutableBlockPos();
        int minY = end.getMinBuildHeight();
        for (int dx = -rad; dx <= rad; dx++) {
            for (int dz = -rad; dz <= rad; dz++) {
                if (dx * dx + dz * dz > rad * rad) continue;
                for (int y = minY; y < 200; y++) {
                    p.set(cx + dx, y, cz + dz);
                    BlockState s = end.getBlockState(p);
                    if (!isPillarJunk(s)) continue;
                    boolean inside = y <= gref && IslandLayout.isGround(end.getBlockState(q.set(cx + rad + 2, y, cz)));
                    end.setBlock(p, inside ? Blocks.END_STONE.defaultBlockState() : Blocks.AIR.defaultBlockState(), 2 | 16);
                }
            }
        }
    }
}
