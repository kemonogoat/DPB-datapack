package dpb.island;

import net.minecraft.core.BlockPos;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.world.level.block.Blocks;
import net.minecraft.world.level.block.RotatedPillarBlock;
import net.minecraft.world.level.block.WallBlock;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.phys.Vec3;

/**
 * Llegada al End (antes DPBSpawn del mod BEI DPB): plataforma de ladrillo de end en x=170 y puente recto hasta el borde
 * este de la isla, a la altura del suelo de ese borde. EndPortalBlockMixin lleva ahi a quien entra por el portal.
 */
public final class ArrivalPlatform {
    public static final int X = 170;
    private static final int HALF = 4;

    private ArrivalPlatform() {}

    /** Borde este de la isla en z=0: {x, y del suelo}. */
    private static int[] edge(ServerLevel end) {
        int lastX = 100, lastY = 60;
        for (int x = 60; x <= 160; x++) {
            int g = IslandLayout.groundY(end, x, 0, 120);
            if (g == Integer.MIN_VALUE || g < 30) break;
            lastX = x;
            lastY = g;
        }
        return new int[]{lastX, lastY};
    }

    /** Punto donde aparece el jugador (construye si hace falta). */
    public static Vec3 spawn(ServerLevel end) {
        IslandData d = IslandData.get(end);
        if (d.arrivalY == Integer.MIN_VALUE) build(end);
        return new Vec3(X + 0.5, d.arrivalY + 1, 0.5);
    }

    public static void build(ServerLevel end) {
        end.getChunk(new BlockPos(X, 0, 0));
        int[] e = edge(end);
        int y = e[1];
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        BlockState floor = Blocks.END_STONE_BRICKS.defaultBlockState();
        BlockState rail = Blocks.END_STONE_BRICK_WALL.defaultBlockState();
        // plataforma
        for (int dx = -HALF; dx <= HALF; dx++) {
            for (int dz = -HALF; dz <= HALF; dz++) {
                end.setBlock(p.set(X + dx, y, dz), floor, 2);
                end.setBlock(p.set(X + dx, y - 1, dz), Blocks.PURPUR_BLOCK.defaultBlockState(), 2);
                for (int h = 1; h <= 4; h++) end.setBlock(p.set(X + dx, y + h, dz), Blocks.AIR.defaultBlockState(), 2);
                boolean border = Math.abs(dx) == HALF || Math.abs(dz) == HALF;
                if (border && !(dx == -HALF && Math.abs(dz) <= 1)) end.setBlock(p.set(X + dx, y + 1, dz), rail, 2);
            }
        }
        for (int[] c : new int[][]{{HALF, HALF}, {HALF, -HALF}, {-HALF, HALF}, {-HALF, -HALF}}) {
            BlockState pil = Blocks.PURPUR_PILLAR.defaultBlockState().setValue(RotatedPillarBlock.AXIS, net.minecraft.core.Direction.Axis.Y);
            end.setBlock(p.set(X + c[0], y + 1, c[1]), pil, 2);
            end.setBlock(p.set(X + c[0], y + 2, c[1]), pil, 2);
            end.setBlock(p.set(X + c[0], y + 3, c[1]), Blocks.END_ROD.defaultBlockState(), 2);
        }
        // puente de 3 de ancho con barandilla, desde el borde de la isla hasta la plataforma
        for (int x = e[0] - 2; x < X - HALF; x++) {
            for (int dz = -2; dz <= 2; dz++) {
                for (int h = 1; h <= 3; h++) {
                    BlockState s = end.getBlockState(p.set(x, y + h, dz));
                    if (!s.isAir() && !IslandLayout.isGround(s)) continue;
                    end.setBlock(p, Blocks.AIR.defaultBlockState(), 2);
                }
                if (Math.abs(dz) <= 1) end.setBlock(p.set(x, y, dz), floor, 2);
                else {
                    end.setBlock(p.set(x, y, dz), floor, 2);
                    boolean lamp = (x - e[0]) % 8 == 0;
                    end.setBlock(p.set(x, y + 1, dz), lamp ? Blocks.PURPUR_PILLAR.defaultBlockState() : rail.setValue(WallBlock.UP, true), 2);
                    if (lamp) end.setBlock(p.set(x, y + 2, dz), Blocks.END_ROD.defaultBlockState(), 2);
                }
            }
        }
        IslandData d = IslandData.get(end);
        d.arrivalY = y;
        d.setDirty();
    }
}
