package dpb.island;

import net.minecraft.core.BlockPos;
import net.minecraft.core.Direction;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.world.level.block.Blocks;
import net.minecraft.world.level.block.RotatedPillarBlock;
import net.minecraft.world.level.block.SlabBlock;
import net.minecraft.world.level.block.WallBlock;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.level.block.state.properties.SlabType;
import net.minecraft.world.phys.Vec3;

/**
 * Llegada al End: plataforma de ladrillo de end en x=170 con el suelo en y{@value #FLOOR_Y} (se aparece en y90) y una
 * escalera de 5 de ancho hacia la isla que baja 1 bloque cada 2 (bloque entero y losa alternos: la bajada es de medio
 * bloque en medio bloque) hasta tocar el suelo. EndPortalBlockMixin lleva aqui a quien entra por el portal.
 */
public final class ArrivalPlatform {
    public static final int X = 170;
    /** Bloque del suelo de la plataforma: los pies quedan en y90. */
    public static final int FLOOR_Y = 89;
    /** Cambiar al rehacer el diseno: los mundos con una llegada vieja la reconstruyen al entrar. */
    static final int VERSION = 2;
    private static final int HALF = 4;
    /** La escalera y la limpieza no pasan de aqui: el pilar del este (x 64, radio 10) queda fuera. */
    private static final int MIN_X = 80;

    private ArrivalPlatform() {}

    /** Punto donde aparece el jugador (construye si hace falta). */
    public static Vec3 spawn(ServerLevel end) {
        if (IslandData.get(end).arrival != VERSION) build(end);
        return new Vec3(X + 0.5, FLOOR_Y + 1, 0.5);
    }

    /** x donde la escalera llega a la isla (los estanques y los adornos no se acercan). */
    static int stairEndX() {
        return lastStairEndX;
    }

    private static int lastStairEndX = 100;

    public static void build(ServerLevel end) {
        for (int cx = (MIN_X >> 4) - 1; cx <= (X + HALF) >> 4; cx++) end.getChunk(cx, 0);
        end.getChunk(X >> 4, -1);
        clearOld(end);
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        BlockState floor = Blocks.END_STONE_BRICKS.defaultBlockState();
        BlockState under = Blocks.PURPUR_BLOCK.defaultBlockState();
        BlockState rail = Blocks.END_STONE_BRICK_WALL.defaultBlockState();
        BlockState post = Blocks.PURPUR_PILLAR.defaultBlockState().setValue(RotatedPillarBlock.AXIS, Direction.Axis.Y);
        BlockState slab = Blocks.END_STONE_BRICK_SLAB.defaultBlockState().setValue(SlabBlock.TYPE, SlabType.BOTTOM);

        // ---- plataforma
        for (int dx = -HALF; dx <= HALF; dx++) {
            for (int dz = -HALF; dz <= HALF; dz++) {
                end.setBlock(p.set(X + dx, FLOOR_Y, dz), floor, 2);
                end.setBlock(p.set(X + dx, FLOOR_Y - 1, dz), under, 2);
                for (int h = 1; h <= 4; h++) end.setBlock(p.set(X + dx, FLOOR_Y + h, dz), Blocks.AIR.defaultBlockState(), 2);
                boolean border = Math.abs(dx) == HALF || Math.abs(dz) == HALF;
                if (border && !(dx == -HALF && Math.abs(dz) <= 1)) end.setBlock(p.set(X + dx, FLOOR_Y + 1, dz), rail, 2);
            }
        }
        for (int[] c : new int[][]{{HALF, HALF}, {HALF, -HALF}, {-HALF, HALF}, {-HALF, -HALF}}) {
            end.setBlock(p.set(X + c[0], FLOOR_Y + 1, c[1]), post, 2);
            end.setBlock(p.set(X + c[0], FLOOR_Y + 2, c[1]), post, 2);
            end.setBlock(p.set(X + c[0], FLOOR_Y + 3, c[1]), Blocks.END_ROD.defaultBlockState(), 2);
        }

        // ---- escalera: superficie a (FLOOR_Y + 1) - i/2 en el paso i; para al llegar al suelo de la isla
        int endX = MIN_X;
        for (int i = 0; ; i++) {
            int x = X - HALF - 1 - i;
            int halfSteps = 2 * (FLOOR_Y + 1) - i; // superficie en medios bloques
            int ground = IslandLayout.groundY(end, x, 0, FLOOR_Y + 1);
            if (x < MIN_X || (ground != Integer.MIN_VALUE && halfSteps <= 2 * (ground + 1))) { endX = x; break; }
            boolean half = (halfSteps & 1) == 1;
            int y = half ? halfSteps / 2 : halfSteps / 2 - 1; // losa en y (sup. y+0.5) o bloque en y (sup. y+1)
            boolean lamp = i % 8 == 4;
            for (int dz = -2; dz <= 2; dz++) {
                end.setBlock(p.set(x, y, dz), half ? slab : floor, 2);
                if (!half) end.setBlock(p.set(x, y - 1, dz), under, 2);
                for (int h = 1; h <= 4; h++) {
                    BlockState s = end.getBlockState(p.set(x, y + h, dz));
                    if (!s.isAir() && (IslandLayout.isSoft(s) || IslandLayout.isGround(s))) end.setBlock(p, Blocks.AIR.defaultBlockState(), 2);
                }
                if (Math.abs(dz) == 2) {
                    int ry = y + 1;
                    if (lamp) {
                        end.setBlock(p.set(x, ry, dz), post, 2);
                        end.setBlock(p.set(x, ry + 1, dz), Blocks.END_ROD.defaultBlockState(), 2);
                    } else {
                        end.setBlock(p.set(x, ry, dz), rail.setValue(WallBlock.UP, true), 2);
                    }
                }
            }
        }
        lastStairEndX = endX;
        IslandData d = IslandData.get(end);
        d.arrival = VERSION;
        d.stairEndX = endX;
        d.setDirty();
    }

    /** Quita llegadas anteriores (plataformas y puentes de versiones viejas) sin tocar el end stone de la isla. */
    private static void clearOld(ServerLevel end) {
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        for (int x = MIN_X; x <= X + HALF + 1; x++) {
            for (int z = -HALF - 1; z <= HALF + 1; z++) {
                if (x < X - HALF - 1 && Math.abs(z) > 3) continue;
                for (int y = 30; y <= FLOOR_Y + 5; y++) {
                    BlockState s = end.getBlockState(p.set(x, y, z));
                    if (s.is(Blocks.END_STONE_BRICKS) || s.is(Blocks.END_STONE_BRICK_SLAB) || s.is(Blocks.END_STONE_BRICK_WALL)
                            || s.is(Blocks.END_STONE_BRICK_STAIRS) || s.is(Blocks.PURPUR_BLOCK) || s.is(Blocks.PURPUR_PILLAR)
                            || s.is(Blocks.END_ROD) || s.is(Blocks.OBSIDIAN)) {
                        end.setBlock(p, Blocks.AIR.defaultBlockState(), 2 | 16);
                    }
                }
            }
        }
    }

    /** Bloques de la plataforma y la escalera. */
    static boolean isStair(BlockState s) {
        return s.is(Blocks.END_STONE_BRICKS) || s.is(Blocks.END_STONE_BRICK_SLAB) || s.is(Blocks.END_STONE_BRICK_WALL)
                || s.is(Blocks.PURPUR_BLOCK) || s.is(Blocks.PURPUR_PILLAR) || s.is(Blocks.END_ROD);
    }

    /** Al cargar el mundo: recuerda donde acaba la escalera guardada. */
    static void load(IslandData d) {
        lastStairEndX = d.stairEndX;
    }
}
