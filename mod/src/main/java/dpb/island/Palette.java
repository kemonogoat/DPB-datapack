package dpb.island;

import net.minecraft.core.registries.BuiltInRegistries;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.util.RandomSource;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.level.block.Blocks;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.level.block.state.properties.BlockStateProperties;
import net.minecraft.world.level.levelgen.synth.SimplexNoise;
import net.minecraft.world.level.levelgen.LegacyRandomSource;

import java.util.HashSet;
import java.util.Set;

/**
 * Bloques del jardin. Con BetterEnd instalado se usa una mezcla de sus praderas (cada zona con su musgo, plantas,
 * arbol pequeno y camino); sin BetterEnd, cada zona usa su equivalente de vanilla. Se resuelve una sola vez, cuando el
 * registro de bloques ya esta cerrado (primer uso en el servidor).
 */
public final class Palette {
    /** Una pradera: suelo, camino, plantas (mas comunes primero), madera y hojas de su arbol pequeno. */
    public record Zone(String name, BlockState ground, BlockState path, BlockState[] plants, BlockState log, BlockState leaves) {
        public BlockState plant(RandomSource r) {
            // las primeras plantas salen mas a menudo
            int i = Math.min(plants.length - 1, (int) (plants.length * r.nextFloat() * r.nextFloat()));
            return plants[i];
        }
    }

    private static Palette instance;

    public final boolean betterEnd;
    public final Zone[] zones;
    /** Cristal de colores que asoma del suelo (aurora de BetterEnd o amatista). */
    public final BlockState crystal;
    public final BlockState crystalSmall;
    /** Farolas y bancos. */
    public final BlockState lampPost, lampLight, benchStair, benchSide, stoneBrick, stoneSlab, stoneWall;
    /** 1.0.2: piedras del End para las grietas (sin nada del Overworld): rota (ladrillo agrietado) y oscura. */
    public final BlockState scarCracked, scarDark;
    private final Set<Block> grounds = new HashSet<>();
    private final SimplexNoise zoneNoise = new SimplexNoise(new LegacyRandomSource(0xD9B1L));

    private Palette() {
        betterEnd = BuiltInRegistries.BLOCK.containsKey(ResourceLocation.fromNamespaceAndPath("betterend", "end_moss"));
        if (betterEnd) {
            zones = new Zone[]{
                    new Zone("pradera brillante", be("end_moss"), be("end_moss_path"),
                            new BlockState[]{be("umbrella_moss"), be("creeping_moss"), be("salteago"), be("vaiolush_fern"), be("fracturn"), be("blooming_cooksonia")},
                            be("lacugrove_log"), be("lacugrove_leaves")),
                    new Zone("islas de flores", be("pink_moss"), be("pink_moss_path"),
                            new BlockState[]{be("bushy_grass"), be("bushy_grass"), be("lamellarium"), be("aeridium"), be("lutebus"), be("globulagus")},
                            be("tenanea_log"), be("tenanea_leaves")),
                    new Zone("bosque de linternas", be("rutiscus"), be("rutiscus_path"),
                            new BlockState[]{be("needlegrass"), be("orango"), be("bolux_mushroom"), be("clawfern")},
                            be("lucernia_log"), be("lucernia_leaves")),
                    new Zone("cristal", be("crystal_moss"), be("crystal_moss_path"),
                            new BlockState[]{be("crystal_grass"), be("crystal_grass"), be("inflexia")},
                            be("helix_tree_log"), be("helix_tree_leaves")),
                    new Zone("coro", be("chorus_nylium"), be("chorus_nylium_path"),
                            new BlockState[]{be("chorus_grass"), be("chorus_grass"), be("chorus_grass")},
                            be("pythadendron_log"), be("pythadendron_leaves"))};
            crystal = be("aurora_crystal");
            crystalSmall = be("smaragdant_crystal_shard");
            lampPost = be("lucernia_fence");
            lampLight = be("thallasium_bulb_lantern_cyan");
            benchStair = be("pythadendron_stairs");
            benchSide = be("pythadendron_slab");
            stoneBrick = be("flavolite_bricks");
            stoneSlab = be("flavolite_bricks_slab");
            stoneWall = be("flavolite_bricks_wall");
            scarCracked = be("end_stone_brick_cracked");
            scarDark = be("umbralith");
        } else {
            zones = new Zone[]{
                    new Zone("pradera", Blocks.GRASS_BLOCK.defaultBlockState(), Blocks.DIRT_PATH.defaultBlockState(),
                            new BlockState[]{Blocks.SHORT_GRASS.defaultBlockState(), Blocks.FERN.defaultBlockState(), Blocks.CORNFLOWER.defaultBlockState(), Blocks.AZURE_BLUET.defaultBlockState()},
                            Blocks.BIRCH_LOG.defaultBlockState(), Blocks.BIRCH_LEAVES.defaultBlockState()),
                    new Zone("flores", Blocks.GRASS_BLOCK.defaultBlockState(), Blocks.DIRT_PATH.defaultBlockState(),
                            new BlockState[]{Blocks.PINK_PETALS.defaultBlockState(), Blocks.SHORT_GRASS.defaultBlockState(), Blocks.ALLIUM.defaultBlockState(), Blocks.PINK_TULIP.defaultBlockState()},
                            Blocks.CHERRY_LOG.defaultBlockState(), Blocks.CHERRY_LEAVES.defaultBlockState()),
                    new Zone("musgo", Blocks.MOSS_BLOCK.defaultBlockState(), Blocks.DIRT_PATH.defaultBlockState(),
                            new BlockState[]{Blocks.MOSS_CARPET.defaultBlockState(), Blocks.SHORT_GRASS.defaultBlockState(), Blocks.AZALEA.defaultBlockState()},
                            Blocks.OAK_LOG.defaultBlockState(), Blocks.FLOWERING_AZALEA_LEAVES.defaultBlockState()),
                    new Zone("cristal", Blocks.GRASS_BLOCK.defaultBlockState(), Blocks.DIRT_PATH.defaultBlockState(),
                            new BlockState[]{Blocks.SHORT_GRASS.defaultBlockState(), Blocks.BLUE_ORCHID.defaultBlockState(), Blocks.LILY_OF_THE_VALLEY.defaultBlockState()},
                            Blocks.BIRCH_LOG.defaultBlockState(), Blocks.AZALEA_LEAVES.defaultBlockState()),
                    new Zone("micelio", Blocks.PODZOL.defaultBlockState(), Blocks.DIRT_PATH.defaultBlockState(),
                            new BlockState[]{Blocks.FERN.defaultBlockState(), Blocks.RED_MUSHROOM.defaultBlockState(), Blocks.BROWN_MUSHROOM.defaultBlockState()},
                            Blocks.SPRUCE_LOG.defaultBlockState(), Blocks.SPRUCE_LEAVES.defaultBlockState())};
            crystal = Blocks.AMETHYST_BLOCK.defaultBlockState();
            crystalSmall = Blocks.AMETHYST_CLUSTER.defaultBlockState();
            lampPost = Blocks.DARK_OAK_FENCE.defaultBlockState();
            lampLight = Blocks.LANTERN.defaultBlockState();
            benchStair = Blocks.OAK_STAIRS.defaultBlockState();
            benchSide = Blocks.OAK_SLAB.defaultBlockState();
            stoneBrick = Blocks.STONE_BRICKS.defaultBlockState();
            stoneSlab = Blocks.STONE_BRICK_SLAB.defaultBlockState();
            stoneWall = Blocks.STONE_BRICK_WALL.defaultBlockState();
            scarCracked = Blocks.END_STONE_BRICKS.defaultBlockState();
            scarDark = Blocks.OBSIDIAN.defaultBlockState();
        }
        for (Zone z : zones) {
            grounds.add(z.ground().getBlock());
            grounds.add(z.path().getBlock());
        }
        for (Block b : new Block[]{Blocks.GRASS_BLOCK, Blocks.DIRT, Blocks.COARSE_DIRT, Blocks.PODZOL, Blocks.MOSS_BLOCK, Blocks.DIRT_PATH,
                Blocks.ROOTED_DIRT, Blocks.GRAVEL, Blocks.GLOWSTONE, Blocks.COBBLESTONE, Blocks.MOSSY_COBBLESTONE}) grounds.add(b);
    }

    public static Palette get() {
        if (instance == null) instance = new Palette();
        return instance;
    }

    private static BlockState be(String id) {
        Block b = BuiltInRegistries.BLOCK.get(ResourceLocation.fromNamespaceAndPath("betterend", id));
        BlockState s = (b == Blocks.AIR ? Blocks.SHORT_GRASS : b).defaultBlockState();
        // hojas: que no se sequen al no tener tronco cerca
        if (s.hasProperty(BlockStateProperties.PERSISTENT)) s = s.setValue(BlockStateProperties.PERSISTENT, true);
        return s;
    }

    /** Suelo del jardin (no end stone): lo que BARREN devuelve a end stone. */
    public boolean isGardenGround(BlockState s) {
        return grounds.contains(s.getBlock());
    }

    /**
     * Zona de la columna: 5 sectores alrededor del centro deformados por ruido, con un borde difuminado (puntos de una
     * y otra zona mezclados) para que las praderas se fundan entre si.
     */
    public Zone zoneAt(int x, int z, RandomSource r) {
        double a = Math.atan2(z, x) / (Math.PI * 2) + 0.5;
        double warp = zoneNoise.getValue(x * 0.018, z * 0.018) * 0.12 + zoneNoise.getValue(x * 0.06 + 40, z * 0.06) * 0.03;
        double s = ((a + warp) % 1.0 + 1.0) % 1.0 * zones.length;
        int i = (int) s;
        double f = s - i;
        // difuminado: en el ultimo 25 % de cada sector, cada vez mas columnas de la zona siguiente
        if (f > 0.75 && r.nextDouble() < (f - 0.75) * 4 * 0.5) i++;
        return zones[i % zones.length];
    }
}
