package com.yungnickyoung.minecraft.betterendisland.world.feature;

import net.minecraft.core.BlockPos;
import net.minecraft.core.Direction;
import net.minecraft.util.RandomSource;
import net.minecraft.world.entity.boss.enderdragon.EndCrystal;
import net.minecraft.world.level.Level;
import net.minecraft.world.level.ServerLevelAccessor;
import net.minecraft.world.level.block.Blocks;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.level.levelgen.feature.Feature;
import net.minecraft.world.level.levelgen.feature.FeaturePlaceContext;
import net.minecraft.world.level.levelgen.feature.configurations.NoneFeatureConfiguration;

/**
 * Dragon Prime Battle edition (modified from YUNG's Better End Island by YUNGNICKYOUNG, LGPLv3).
 * The central tower is replaced by a bedrock spike buried in the ground (tip at portal Y + 21, the
 * same height as the top of the original tower) surrounded by a ring-shaped exit portal at ground level
 * with a bedrock rim. The four summoning crystals stand on the rim (7 blocks N/E/S/W of the center).
 * The origin passed in is portalLocation.below(5), as with the original tower.
 */
public class BetterEndPodiumFeature extends Feature<NoneFeatureConfiguration> {
    /** Height of the spike tip above the portal location (original tower top = origin + 26 = portal + 21). */
    public static final int SPIKE_TIP_OFFSET = 21;
    /** How deep the spike goes below the portal level. */
    private static final int SPIKE_DEPTH = 10;
    /** Spike radius at ground level. */
    private static final double SPIKE_RADIUS = 4.0D;
    /** Ring: portal blocks for SPIKE_RADIUS < d <= PORTAL_OUTER, bedrock rim for PORTAL_OUTER < d <= RIM_OUTER. */
    private static final double PORTAL_OUTER = 6.0D;
    private static final double RIM_OUTER = 7.5D;
    /** Distance of the summoning crystals from the center (on the rim). */
    public static final int CRYSTAL_DISTANCE = 7;
    /** Old tower footprint (29x27x29 template placed at origin) cleared on full placement. */
    private static final int CLEAR_RADIUS = 14;
    private static final int CLEAR_HEIGHT = 27;

    private final boolean isInitialSpawn;
    private final boolean isBottomOnly;
    private final boolean isActive;

    public BetterEndPodiumFeature(boolean isInitialSpawn, boolean isBottomOnly, boolean isActive) {
        super(NoneFeatureConfiguration.CODEC);
        this.isInitialSpawn = isInitialSpawn;
        this.isBottomOnly = isBottomOnly;
        this.isActive = isActive;
    }

    public static int spikeTipY(BlockPos portalPos) {
        return portalPos.getY() + SPIKE_TIP_OFFSET;
    }

    public boolean place(FeaturePlaceContext<NoneFeatureConfiguration> ctx) {
        ServerLevelAccessor level = ctx.level();
        BlockPos portal = ctx.origin().above(5);

        if (this.isBottomOnly) {
            placeRing(level, portal);
            return true;
        }

        clearOldTower(level, ctx.origin());
        placeSpike(level, portal);
        placeRing(level, portal);

        // Place summoning crystals on the rim on initial spawn
        if (false && this.isInitialSpawn) { // Dragon Prime Battle edition: no summoning crystals (ender pearls of the datapack)
            for (Direction direction : Direction.Plane.HORIZONTAL) {
                BlockPos crystalPos = portal.above(1).relative(direction, CRYSTAL_DISTANCE);
                EndCrystal crystal = new EndCrystal((Level) level, crystalPos.getX() + 0.5D, crystalPos.getY(), crystalPos.getZ() + 0.5D);
                crystal.setShowBottom(false);
                crystal.setInvulnerable(true); // Prevent player destroying crystals, which would result in a soft lock
                level.addFreshEntity(crystal);
            }
        }
        return true;
    }

    /** Removes the original tower (and anything else in its footprint): air above the portal level, end stone below. Keeps end stone and the dragon egg. */
    private static void clearOldTower(ServerLevelAccessor level, BlockPos origin) {
        int portalY = origin.getY() + 5;
        for (BlockPos pos : BlockPos.betweenClosed(origin.offset(-CLEAR_RADIUS, 0, -CLEAR_RADIUS), origin.offset(CLEAR_RADIUS, CLEAR_HEIGHT, CLEAR_RADIUS))) {
            BlockState state = level.getBlockState(pos);
            if (state.is(Blocks.DRAGON_EGG) || com.yungnickyoung.minecraft.betterendisland.world.util.EndSpikeUtils.keepIsland(state)) continue;
            if (pos.getY() < portalY) {
                level.setBlock(pos, Blocks.END_STONE.defaultBlockState(), 2);
            } else if (!state.isAir()) {
                level.setBlock(pos, Blocks.AIR.defaultBlockState(), 2);
            }
        }
    }

    /** Bedrock cone: radius SPIKE_RADIUS from SPIKE_DEPTH below the portal level up to it, then tapering to a single block at the tip. */
    private static void placeSpike(ServerLevelAccessor level, BlockPos portal) {
        int tipY = spikeTipY(portal);
        int r = (int) Math.ceil(SPIKE_RADIUS);
        for (int y = portal.getY() - SPIKE_DEPTH; y <= tipY; y++) {
            double radius = y <= portal.getY() ? SPIKE_RADIUS : SPIKE_RADIUS * (tipY - y) / (double) SPIKE_TIP_OFFSET;
            for (int dx = -r; dx <= r; dx++) {
                for (int dz = -r; dz <= r; dz++) {
                    if (dx * dx + dz * dz <= radius * radius) {
                        level.setBlock(new BlockPos(portal.getX() + dx, y, portal.getZ() + dz), Blocks.BEDROCK.defaultBlockState(), 2);
                    }
                }
            }
        }
    }

    /** Ring portal at the portal level (active = end portal, inactive = air), bedrock floor below it and bedrock rim around it. */
    private void placeRing(ServerLevelAccessor level, BlockPos portal) {
        int r = (int) Math.ceil(RIM_OUTER);
        for (int dx = -r; dx <= r; dx++) {
            for (int dz = -r; dz <= r; dz++) {
                double d2 = dx * dx + dz * dz;
                if (d2 <= SPIKE_RADIUS * SPIKE_RADIUS || d2 > RIM_OUTER * RIM_OUTER) continue;
                BlockPos pos = portal.offset(dx, 0, dz);
                level.setBlock(pos.below(), Blocks.BEDROCK.defaultBlockState(), 2);
                if (d2 <= PORTAL_OUTER * PORTAL_OUTER) {
                    level.setBlock(pos, this.isActive ? Blocks.END_PORTAL.defaultBlockState() : Blocks.AIR.defaultBlockState(), 2);
                } else {
                    level.setBlock(pos, Blocks.BEDROCK.defaultBlockState(), 2);
                }
                // Keep the ring open above
                for (int y = 1; y <= 3; y++) {
                    BlockState above = level.getBlockState(pos.above(y));
                    if (!above.isAir() && !above.is(Blocks.DRAGON_EGG)) level.setBlock(pos.above(y), Blocks.AIR.defaultBlockState(), 2);
                }
            }
        }
    }
}
