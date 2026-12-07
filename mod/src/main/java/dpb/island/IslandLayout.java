package dpb.island;

import net.minecraft.core.BlockPos;
import net.minecraft.tags.BlockTags;
import net.minecraft.world.level.LevelReader;
import net.minecraft.world.level.block.Blocks;
import net.minecraft.world.level.block.state.BlockState;

/**
 * Medidas de la isla central y utilidades de terreno compartidas por los pilares, el pincho y el jardin.
 * Todas las alturas se buscan columna a columna (nada de rellenos a una altura fija): asi lo construido sigue el relieve.
 */
public final class IslandLayout {
    /** Radio del anillo de pilares (vanilla 42, BEI DPB 54/64). */
    public static final int PILLAR_RING = 64;
    /** Numero de pilares (igual que vanilla: el combate y los cristales cuentan con 10). */
    public static final int PILLARS = 10;
    /** Radio del jardin: el pasto llega hasta aqui. */
    public static final int GARDEN_RADIUS = 139;
    /** El jardin empieza fuera del anillo del portal central. */
    public static final double GARDEN_INNER = 9.0;
    /** Altura de la punta del pincho central sobre el nivel del portal (BEI DPB: portal y64 -> punta y80). */
    public static final int SPIKE_HEIGHT = 16;
    /** Radio que ocupa un pilar de YUNG (estructuras de 19x19). */
    public static final int PILLAR_FOOTPRINT = 10;
    /** Nivel del portal central y del suelo del centro de la isla. */
    public static final int CENTER_Y = 64;
    /** Suelo junto a cada pilar: la primera banda de ladrillo de YUNG (y60) queda a ras del pasto. */
    public static final int PILLAR_GROUND_Y = Pillars.TOP_Y;

    private IslandLayout() {}

    /** Bloques naturales del suelo de la isla (end stone y lo que pone el jardin encima). */
    public static boolean isGround(BlockState s) {
        return s.is(Blocks.END_STONE) || s.is(Blocks.GRASS_BLOCK) || s.is(Blocks.DIRT) || s.is(Blocks.COARSE_DIRT)
                || s.is(Blocks.PODZOL) || s.is(Blocks.GLOWSTONE) || s.is(Blocks.MOSS_BLOCK) || Palette.get().isGardenGround(s);
    }

    /** Bloques que se atraviesan al buscar el suelo (aire, plantas, nieve, hojas sueltas). */
    public static boolean isSoft(BlockState s) {
        return s.isAir() || s.canBeReplaced() || s.is(BlockTags.FLOWERS) || s.is(BlockTags.LEAVES) || s.is(Blocks.LILY_PAD)
                || s.is(Blocks.FIRE);
    }

    /**
     * Y del bloque de suelo natural mas alto de la columna (ignora pilares, troncos y construcciones),
     * o {@link Integer#MIN_VALUE} si la columna no tiene isla. Busca de {@code fromY} hacia abajo.
     */
    public static int groundY(LevelReader level, int x, int z, int fromY) {
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos(x, fromY, z);
        int min = level.getMinBuildHeight();
        for (int y = fromY; y > min; y--) {
            p.setY(y);
            if (isGround(level.getBlockState(p))) return y;
        }
        return Integer.MIN_VALUE;
    }

    /** Suelo visible: primer bloque solido bajo el cielo (el que tapa el sol), sin contar plantas ni hojas. */
    public static int topSolidY(LevelReader level, int x, int z, int fromY) {
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos(x, fromY, z);
        int min = level.getMinBuildHeight();
        for (int y = fromY; y > min; y--) {
            p.setY(y);
            if (!isSoft(level.getBlockState(p))) return y;
        }
        return Integer.MIN_VALUE;
    }

    public static double dist(double x, double z) {
        return Math.sqrt(x * x + z * z);
    }
}
