package com.yungnickyoung.minecraft.betterendisland.world.util;

import com.google.common.collect.ImmutableList;
import com.yungnickyoung.minecraft.betterendisland.BetterEndIslandCommon;
import com.yungnickyoung.minecraft.betterendisland.world.SpikeCacheLoader;
import com.yungnickyoung.minecraft.betterendisland.world.feature.BetterSpikeFeature;
import it.unimi.dsi.fastutil.ints.IntArrayList;
import net.minecraft.Util;
import net.minecraft.core.BlockPos;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.util.Mth;
import net.minecraft.util.RandomSource;
import net.minecraft.world.entity.boss.enderdragon.EndCrystal;
import net.minecraft.tags.BlockTags;
import net.minecraft.world.level.block.Blocks;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.level.dimension.DimensionType;
import net.minecraft.world.level.levelgen.feature.SpikeFeature;
import net.minecraft.world.level.levelgen.feature.configurations.SpikeConfiguration;
import net.minecraft.world.phys.AABB;

import java.util.List;
import java.util.stream.IntStream;

public class EndSpikeUtils {
    /**
     * Deletes any pre-existing BEI spikes and regenerates them.
     */
    public static void resetSpikes(ServerLevel serverLevel, List<SpikeFeature.EndSpike> spikes) {
        // Dragon Prime Battle edition: remove pillars left at the original BEI radius (54) in older worlds
        if (!BetterEndIslandCommon.betterEnd) {
            for (int i = 0; i < spikes.size(); i++) removeLegacyPillar(serverLevel, i, spikes.get(i));
        }

        spikes.forEach(spike -> {
            int resetRadius = 11;
            int verticalRadius = BetterEndIslandCommon.betterEnd ? 40 : 30;

            // Delete existing spike
            for (BlockPos blockPos : BlockPos.betweenClosed(
                    new BlockPos(spike.getCenterX() - resetRadius, spike.getHeight() - verticalRadius, spike.getCenterZ() - resetRadius),
                    new BlockPos(spike.getCenterX() + resetRadius, spike.getHeight() + verticalRadius, spike.getCenterZ() + resetRadius))) {
                if (!keepIsland(serverLevel.getBlockState(blockPos))) {
                    serverLevel.removeBlock(blockPos, false);
                }
            }

            // Place new spike
            SpikeConfiguration spikeConfig = new SpikeConfiguration(true, ImmutableList.of(spike), null);
            BetterSpikeFeature.placeSpike(serverLevel, RandomSource.create(), spikeConfig, spike, true);
        });
    }

    /**
     * Dragon Prime Battle edition: removes BEI pillars at the original radius (54). Only blocks that are not
     * end stone are removed, the same way resetSpikes clears a pillar before placing it again.
     */
    /**
     * Dragon Prime Battle edition: blocks of the datapack's garden island (grass, dirt, flowers, glowstone,
     * ponds, trees) that the pillar/tower clearing must keep, like end stone.
     */
    public static boolean keepIsland(BlockState state) {
        return state.is(Blocks.END_STONE) || state.is(Blocks.GRASS_BLOCK) || state.is(Blocks.DIRT)
                || state.is(Blocks.GLOWSTONE) || state.is(Blocks.LIGHT_BLUE_WOOL) || state.is(Blocks.WATER)
                || state.is(Blocks.SHORT_GRASS) || state.is(Blocks.LILY_PAD) || state.is(Blocks.PINK_PETALS)
                || state.is(BlockTags.SMALL_FLOWERS) || state.is(BlockTags.LOGS) || state.is(BlockTags.LEAVES);
    }

    public static void removeLegacyPillar(ServerLevel serverLevel, int i, SpikeFeature.EndSpike spike) {
        int resetRadius = 11;
        int verticalRadius = 30;
        {
            int x = Mth.floor(SpikeCacheLoader.LEGACY_RADIUS * Math.cos(2.0D * (-Math.PI + (Math.PI / 10D) * (double) i)));
            int z = Mth.floor(SpikeCacheLoader.LEGACY_RADIUS * Math.sin(2.0D * (-Math.PI + (Math.PI / 10D) * (double) i)));
            AABB box = new AABB(x - resetRadius, serverLevel.getMinBuildHeight(), z - resetRadius, x + resetRadius, serverLevel.getMaxBuildHeight(), z + resetRadius);
            serverLevel.getEntitiesOfClass(EndCrystal.class, box).forEach(EndCrystal::discard);
            for (BlockPos blockPos : BlockPos.betweenClosed(
                    new BlockPos(x - resetRadius, spike.getHeight() - verticalRadius - 67, z - resetRadius),
                    new BlockPos(x + resetRadius, spike.getHeight() + verticalRadius, z + resetRadius))) {
                BlockState state = serverLevel.getBlockState(blockPos);
                if (!state.isAir() && !keepIsland(state)) {
                    serverLevel.setBlock(blockPos, Blocks.AIR.defaultBlockState(), 2);
                }
            }
        }
    }

    /**
     * Removes the vanilla end pillars and attempts to fill in any holes in the terrain.
     */
    public static void removeVanillaPillars(ServerLevel serverLevel) {
        // Number of obsidian blocks removed.
        // We will only attempt to fill in holes in the terrain if the number of obsidian blocks removed surpasses a threshold.
        // That way we only fill in holes in the terrain if the vanilla pillars were removed.
        // We do this because filling in the holes is a last resort operation that can leave weird artifacts in the terrain.
        int obsidianRemoved = 0;

        // Copy vanilla logic to ensure we get the vanilla pillar logic, not something overwritten via mixin by a mod
        RandomSource randomSource = RandomSource.create(serverLevel.getSeed());
        long seed = randomSource.nextLong() & 65535L;
        IntArrayList indexes = Util.toShuffledList(IntStream.range(0, 10), RandomSource.create(seed));
        for (int i = 0; i < 10; ++i) {
            int x = Mth.floor(42.0D * Math.cos(2.0D * (-Math.PI + (Math.PI / 10D) * (double)i)));
            int z = Mth.floor(42.0D * Math.sin(2.0D * (-Math.PI + (Math.PI / 10D) * (double)i)));
            int index = indexes.get(i);
            int radius = 2 + index / 3;
            int height = 76 + index * 3;
            boolean isGuarded = index == 1 || index == 2;
            AABB topBoundingBox = new AABB(x - radius, DimensionType.MIN_Y, z - radius, x + radius, DimensionType.MAX_Y, z + radius);

            // Discard crystal on pillar if it exists
            serverLevel.getEntitiesOfClass(EndCrystal.class, topBoundingBox).forEach(EndCrystal::discard);

            // Remove obsidian & bedrock
            for (BlockPos pos : BlockPos.betweenClosed(new BlockPos(x - radius, serverLevel.getMinBuildHeight(), z - radius), new BlockPos(x + radius, height + 20, z + radius))) {
                if (pos.distToLowCornerSqr(x, pos.getY(), z) <= (double)(radius * radius + 1)) {
                    BlockState blockState = serverLevel.getBlockState(pos);
                    if (blockState.is(Blocks.OBSIDIAN) || blockState.is(Blocks.BEDROCK)) {
                        serverLevel.setBlockAndUpdate(pos, Blocks.AIR.defaultBlockState());
                        if (blockState.is(Blocks.OBSIDIAN)) {
                            obsidianRemoved++;
                        }
                    }
                }
            }

            // Only fill in holes in terrain if we removed enough obsidian to warrant it
            if (obsidianRemoved > 10) {
                // Determine surface levels for pillar for filling in space in the island once we remove the spike
                int offset = radius + 1;
                int topY = -1;
                int surfaceY;
                if ((surfaceY = WorldgenUtils.getSurfacePosAt(serverLevel, x - offset, z - offset)) > topY) topY = surfaceY;
                if ((surfaceY =  WorldgenUtils.getSurfacePosAt(serverLevel, x - offset, z + offset)) > topY) topY = surfaceY;
                if ((surfaceY =  WorldgenUtils.getSurfacePosAt(serverLevel, x + offset, z - offset)) > topY) topY = surfaceY;
                if ((surfaceY =  WorldgenUtils.getSurfacePosAt(serverLevel, x + offset, z + offset)) > topY) topY = surfaceY;
                int bottomY = 255;
                if ((surfaceY = WorldgenUtils.getLowestBlockPosAt(serverLevel, x - offset, z - offset)) < bottomY) bottomY = surfaceY;
                if ((surfaceY = WorldgenUtils.getLowestBlockPosAt(serverLevel, x - offset, z + offset)) < bottomY) bottomY = surfaceY;
                if ((surfaceY = WorldgenUtils.getLowestBlockPosAt(serverLevel, x + offset, z - offset)) < bottomY) bottomY = surfaceY;
                if ((surfaceY = WorldgenUtils.getLowestBlockPosAt(serverLevel, x + offset, z + offset)) < bottomY) bottomY = surfaceY;

                if (topY != -1 && bottomY != 255) {
                    for (BlockPos pos : BlockPos.betweenClosed(new BlockPos(x - radius, bottomY, z - radius), new BlockPos(x + radius, topY, z + radius))) {
                        if (pos.distToLowCornerSqr(x, pos.getY(), z) <= (double) (radius * radius + 1)) {
                            BlockState blockState = serverLevel.getBlockState(pos);
                            if (blockState.is(Blocks.AIR)) {
                                if (pos.getY() <= topY && pos.getY() >= bottomY) {
                                    serverLevel.setBlockAndUpdate(pos, Blocks.END_STONE.defaultBlockState());
                                }
                            }
                        }
                    }
                }
            }

            // Remove iron fences
            if (isGuarded) {
                BlockPos.MutableBlockPos mutable = new BlockPos.MutableBlockPos();
                for (int fenceX = -2; fenceX <= 2; ++fenceX) {
                    for (int fenceZ = -2; fenceZ <= 2; ++fenceZ) {
                        for (int fenceY = 0; fenceY <= 3; ++fenceY) {
                            if (Mth.abs(fenceX) == 2 || Mth.abs(fenceZ) == 2 || fenceY == 3) {
                                mutable.set(x + fenceX, height + fenceY, z + fenceZ);
                                serverLevel.setBlockAndUpdate(mutable, Blocks.AIR.defaultBlockState());
                            }
                        }
                    }
                }
            }
        }
    }
}
