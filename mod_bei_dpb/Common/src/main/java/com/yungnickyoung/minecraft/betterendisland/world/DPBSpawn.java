package com.yungnickyoung.minecraft.betterendisland.world;

import net.minecraft.core.BlockPos;
import net.minecraft.core.Direction;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.world.level.ServerLevelAccessor;
import net.minecraft.world.level.block.Blocks;
import net.minecraft.world.level.block.EndRodBlock;
import net.minecraft.world.level.block.StairBlock;
import net.minecraft.world.level.block.state.BlockState;

/**
 * DPB edition: End arrival point moved outside the main island and above the crystals (y 110),
 * plus a bridge that goes down by stairs to the island surface.
 * The BEI spawn platform template (enlarged to 11x26x11 in dpb5) is still used, only its position changes.
 */
public class DPBSpawn {
    /** Arrival point (vanilla is 100, 50, 0, on top of the island). The player faces west, towards the island. */
    public static final BlockPos SPAWN = new BlockPos(180, 110, 0);
    /** Platform floor level (vanilla places the floor 1 block below the platform position). */
    private static final int FLOOR_Y = SPAWN.getY() - 2;
    /** Level of the flat end of the bridge on the island. */
    private static final int ISLAND_Y = 54;
    private static final int BRIDGE_START_X = SPAWN.getX() - 4;
    /** First stair (x); stairs go 1 down per block west until ISLAND_Y + 1. */
    private static final int STAIRS_START_X = BRIDGE_START_X - 5;
    private static final int BRIDGE_END_X = 116;
    private static final int WALL_END_X = 128;

    private static int floorAt(int x) {
        if (x > STAIRS_START_X) return FLOOR_Y;
        int y = FLOOR_Y - (STAIRS_START_X - x);
        return Math.max(y, ISLAND_Y);
    }

    private static boolean isStair(int x) {
        return x <= STAIRS_START_X && floorAt(x) > ISLAND_Y;
    }

    /** Builds the bridge once (skipped if its middle stair is already there). Removes the dpb1-dpb4 bridge and platform. */
    public static void buildBridge(ServerLevelAccessor accessor) {
        ServerLevel level = accessor.getLevel();
        if (level.getBlockState(new BlockPos(150, floorAt(150), 0)).is(Blocks.END_STONE_BRICK_STAIRS)) return;
        removeOldBridge(level);
        BlockState floor = Blocks.END_STONE_BRICKS.defaultBlockState();
        BlockState stair = Blocks.END_STONE_BRICK_STAIRS.defaultBlockState().setValue(StairBlock.FACING, Direction.EAST);
        BlockState wall = Blocks.END_STONE_BRICK_WALL.defaultBlockState();
        BlockState rod = Blocks.END_ROD.defaultBlockState().setValue(EndRodBlock.FACING, Direction.UP);
        for (int x = BRIDGE_START_X; x >= BRIDGE_END_X; x--) {
            int fy = floorAt(x);
            boolean st = isStair(x);
            for (int z = -2; z <= 2; z++) {
                level.setBlock(new BlockPos(x, fy, z), st ? stair : floor, 2);
                if (st) level.setBlock(new BlockPos(x, fy - 1, z), floor, 2);
                // support down to the island where the bridge reaches it
                if (!st && x <= WALL_END_X + 6) {
                    for (int y = fy - 1; y >= fy - 6; y--) {
                        BlockPos below = new BlockPos(x, y, z);
                        if (!level.getBlockState(below).isAir()) break;
                        level.setBlock(below, Blocks.END_STONE.defaultBlockState(), 2);
                    }
                }
                boolean side = Math.abs(z) == 2;
                for (int y = fy + 1; y <= fy + 4; y++) {
                    BlockPos up = new BlockPos(x, y, z);
                    if (y == fy + 1 && side && x >= WALL_END_X) {
                        level.setBlock(up, wall, 3);
                    } else if (y == fy + 2 && side && x >= WALL_END_X && (BRIDGE_START_X - x) % 6 == 0) {
                        level.setBlock(up, rod, 2);
                    } else {
                        level.setBlock(up, Blocks.AIR.defaultBlockState(), 2);
                    }
                }
            }
        }
    }

    /** dpb1-dpb4: flat bridge at y 54 from x 177 and the 7x22x7 platform at (180, 41..62, 0). Supports on the island are kept. */
    private static void removeOldBridge(ServerLevel level) {
        if (!level.getBlockState(new BlockPos(150, 54, 0)).is(Blocks.END_STONE_BRICKS)) return;
        for (BlockPos pos : BlockPos.betweenClosed(new BlockPos(118, 54, -2), new BlockPos(177, 57, 2))) {
            if (isBridgeBlock(level.getBlockState(pos))) level.setBlock(pos, Blocks.AIR.defaultBlockState(), 2);
        }
        for (BlockPos pos : BlockPos.betweenClosed(new BlockPos(177, 41, -3), new BlockPos(183, 62, 3))) {
            BlockState s = level.getBlockState(pos);
            if (isBridgeBlock(s) || s.is(Blocks.OBSIDIAN)) level.setBlock(pos, Blocks.AIR.defaultBlockState(), 2);
        }
    }

    private static boolean isBridgeBlock(BlockState s) {
        return s.is(Blocks.END_STONE_BRICKS) || s.is(Blocks.END_STONE_BRICK_WALL) || s.is(Blocks.END_STONE_BRICK_STAIRS) || s.is(Blocks.END_ROD);
    }

    /** True if this platform position is the DPB arrival platform. */
    public static boolean isSpawnPlatform(BlockPos platformPos) {
        return platformPos.getX() == SPAWN.getX() && platformPos.getZ() == SPAWN.getZ();
    }
}
