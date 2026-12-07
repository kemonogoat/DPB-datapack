package dpb.island;

import com.google.common.collect.Lists;
import dpb.core.Dpb;
import it.unimi.dsi.fastutil.ints.IntArrayList;
import net.minecraft.Util;
import net.minecraft.core.BlockPos;
import net.minecraft.core.Vec3i;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.util.Mth;
import net.minecraft.util.RandomSource;
import net.minecraft.world.entity.EntityType;
import net.minecraft.world.entity.boss.enderdragon.EndCrystal;
import net.minecraft.world.level.LevelReader;
import net.minecraft.world.level.ServerLevelAccessor;
import net.minecraft.world.level.WorldGenLevel;
import net.minecraft.world.level.block.Blocks;
import net.minecraft.world.level.block.Rotation;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.level.levelgen.feature.SpikeFeature.EndSpike;
import net.minecraft.world.level.levelgen.structure.templatesystem.LiquidSettings;
import net.minecraft.world.level.levelgen.structure.templatesystem.StructurePlaceSettings;
import net.minecraft.world.level.levelgen.structure.templatesystem.StructureProcessor;
import net.minecraft.world.level.levelgen.structure.templatesystem.StructureProcessorType;
import net.minecraft.world.level.levelgen.structure.templatesystem.StructureTemplate;
import net.minecraft.world.phys.AABB;

import java.util.Arrays;
import java.util.List;
import java.util.concurrent.ConcurrentHashMap;
import java.util.stream.IntStream;

/**
 * Los 10 pilares del End: las estructuras de YUNG's Better End Island (YUNGNICKYOUNG, LGPLv3; ficheros sin cambios en
 * data/dpb/structure/yung) colocadas con la misma logica que su BetterSpikeFeature, pero en el anillo de radio
 * {@link IslandLayout#PILLAR_RING}. Igual que en YUNG:
 * <ul>
 *   <li>isla tranquila (generacion y reinicio): pilar entero {@code pillar_initial_N}, sin cristal;</li>
 *   <li>pelea (invocacion): pilar roto {@code pillar_broken_N} o con jaula {@code pillar_guarded_N} (20 %), con cristal;</li>
 *   <li>la parte de abajo {@code pillar_bottom_N} atraviesa la isla; el giro de cada pilar es fijo por semilla.</li>
 * </ul>
 * SpikeFeatureMixin hace que vanilla (y BetterEnd) usen estos pilares en todo el juego.
 */
public final class Pillars {
    /** Altura de la pieza de arriba (YUNG sin BetterEnd: 60). La de abajo va 67 bloques mas abajo. */
    public static final int TOP_Y = 60;
    private static final int BOTTOM_OFFSET = 67;
    private static final ConcurrentHashMap<Long, List<EndSpike>> CACHE = new ConcurrentHashMap<>();

    private Pillars() {}

    // ============================================================================================ posiciones

    /** Misma tirada que vanilla/YUNG (alturas 76..103, grosor, jaulas) en el anillo de radio 64. */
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

    public static long keyFor(long worldSeed) {
        return RandomSource.create(worldSeed).nextLong() & 65535L;
    }

    public static List<EndSpike> spikes(ServerLevel end) {
        return spikesFor(keyFor(end.getSeed()));
    }

    /** Variante de YUNG 1..9 segun la altura del pilar. */
    static int variant(EndSpike s) {
        return Math.min(9, (s.getHeight() - 73) / 3);
    }

    /** Altura del cristal sobre {@link #TOP_Y} para cada variante (EndSpikeMixin de YUNG). */
    static int crystalOffset(int variant) {
        return switch (variant) {
            case 8, 7, 6 -> 32;
            case 5, 4 -> 27;
            case 3 -> 26;
            case 2, 1 -> 22;
            default -> 38;
        };
    }

    public static int crystalY(EndSpike s) {
        return TOP_Y + crystalOffset(variant(s));
    }

    // ============================================================================================ colocar

    /**
     * Coloca un pilar. {@code calm} = pilar entero sin cristal; si no, roto/con jaula y con cristal (con
     * {@code beamTarget} y {@code invulnerable} como pida el combate).
     */
    public static void place(ServerLevelAccessor level, RandomSource random, EndSpike s, boolean calm, BlockPos beamTarget, boolean invulnerable) {
        int v = variant(s);
        String type = calm ? "initial" : (random.nextFloat() < 0.2f ? "guarded" : "broken");
        long seed = level instanceof WorldGenLevel w ? w.getSeed() : level.getLevel().getSeed();
        Rotation rot = Rotation.getRandom(RandomSource.create(seed ^ s.getCenterX() ^ s.getCenterZ()));
        BlockPos top = new BlockPos(s.getCenterX(), TOP_Y, s.getCenterZ());
        if (!template(level, random, top, rot, "pillar_" + type + "_" + v)) return;
        template(level, random, top.below(BOTTOM_OFFSET), rot, "pillar_bottom_" + v);
        if (!calm) {
            EndCrystal c = EntityType.END_CRYSTAL.create(level.getLevel());
            if (c == null) return;
            int cy = crystalY(s);
            c.setBeamTarget(beamTarget);
            c.setInvulnerable(invulnerable);
            c.moveTo(s.getCenterX() + 0.5, cy, s.getCenterZ() + 0.5, random.nextFloat() * 360f, 0f);
            level.addFreshEntity(c);
            level.setBlock(new BlockPos(s.getCenterX(), cy - 1, s.getCenterZ()), Blocks.BEDROCK.defaultBlockState(), 3);
        }
    }

    private static boolean template(ServerLevelAccessor level, RandomSource random, BlockPos center, Rotation rot, String name) {
        ResourceLocation id = ResourceLocation.fromNamespaceAndPath(Dpb.MODID, "yung/" + name);
        StructureTemplate t = level.getLevel().getStructureManager().get(id).orElse(null);
        if (t == null) {
            Dpb.LOG.error("[DPB] falta la estructura {}", id);
            return false;
        }
        Vec3i size = t.getSize();
        BlockPos corner = center.offset(-size.getX() / 2, 0, -size.getZ() / 2);
        StructurePlaceSettings set = new StructurePlaceSettings()
                .addProcessor(YungBlocks.INSTANCE)
                .setRotation(rot)
                .setRotationPivot(new BlockPos(9, 0, 9))
                .setLiquidSettings(LiquidSettings.IGNORE_WATERLOGGING);
        t.placeInWorld(level, corner, center, set, random, 2);
        return true;
    }

    /** Pone los 10 pilares (tras {@link #clearAll}). */
    public static void placeAll(ServerLevel end, boolean calm) {
        RandomSource r = end.getRandom();
        for (EndSpike s : spikes(end)) {
            end.getChunk(new BlockPos(s.getCenterX(), 0, s.getCenterZ()));
            place(end, r, s, calm, null, false);
        }
    }

    /**
     * Bloques marcadores de las estructuras de YUNG (sus BlockReplaceProcessor): naranja = obsidiana o llorosa (30 %),
     * magenta = escombro (10 % llorosa, 10 % obsidiana, resto aire), morado = obsidiana. Quita los anillos de ladrillo
     * de end stone. Mantiene el huevo del dragon.
     */
    private static final class YungBlocks extends StructureProcessor {
        static final YungBlocks INSTANCE = new YungBlocks();

        @Override
        public StructureTemplate.StructureBlockInfo processBlock(LevelReader level, BlockPos a, BlockPos b,
                StructureTemplate.StructureBlockInfo local, StructureTemplate.StructureBlockInfo info, StructurePlaceSettings settings) {
            BlockState s = info.state();
            BlockState out = null;
            if (s.is(Blocks.ORANGE_TERRACOTTA)) {
                out = settings.getRandom(info.pos()).nextFloat() < 0.3f ? Blocks.CRYING_OBSIDIAN.defaultBlockState() : Blocks.OBSIDIAN.defaultBlockState();
            } else if (s.is(Blocks.MAGENTA_TERRACOTTA)) {
                float f = settings.getRandom(info.pos()).nextFloat();
                out = f < 0.1f ? Blocks.CRYING_OBSIDIAN.defaultBlockState() : f < 0.2f ? Blocks.OBSIDIAN.defaultBlockState() : Blocks.AIR.defaultBlockState();
            } else if (s.is(Blocks.PURPLE_CONCRETE)) {
                out = Blocks.OBSIDIAN.defaultBlockState();
            } else if (s.is(Blocks.END_STONE_BRICKS) || s.is(Blocks.END_STONE_BRICK_WALL) || s.is(Blocks.END_STONE_BRICK_SLAB)) {
                // sin los anillos de ladrillo de YUNG alrededor de la torre (estorbaban a los ataques de las torres):
                // por encima del suelo aire; bajo el suelo se queda lo que ya habia (end stone de la isla)
                out = info.pos().getY() > IslandLayout.PILLAR_GROUND_Y ? Blocks.AIR.defaultBlockState() : level.getBlockState(info.pos());
            } else if (level.getBlockState(info.pos()).is(Blocks.DRAGON_EGG)) {
                out = Blocks.DRAGON_EGG.defaultBlockState();
            }
            return out == null ? info : new StructureTemplate.StructureBlockInfo(info.pos(), out, info.nbt());
        }

        @Override
        protected StructureProcessorType<?> getType() {
            return StructureProcessorType.NOP; // no se guarda en disco: solo hace falta para colocar
        }
    }

    // ============================================================================================ limpiar

    /** Material de pilares (los de YUNG, vanilla y versiones anteriores de DPB). */
    static boolean isPillarJunk(BlockState s) {
        return s.is(Blocks.OBSIDIAN) || s.is(Blocks.CRYING_OBSIDIAN) || s.is(Blocks.IRON_BARS) || s.is(Blocks.BEDROCK)
                || s.is(Blocks.FIRE) || s.is(Blocks.END_STONE_BRICKS) || s.is(Blocks.END_STONE_BRICK_STAIRS)
                || s.is(Blocks.END_STONE_BRICK_SLAB) || s.is(Blocks.END_STONE_BRICK_WALL) || s.is(Blocks.PURPUR_BLOCK)
                || s.is(Blocks.PURPUR_PILLAR) || s.is(Blocks.PURPUR_STAIRS) || s.is(Blocks.PURPUR_SLAB) || s.is(Blocks.END_ROD)
                || s.is(Blocks.CHAIN) || s.is(Blocks.MAGMA_BLOCK);
    }

    /**
     * Quita los pilares del anillo actual (y, con {@code oldRings}, los de vanilla a radio 42 y BEI DPB a 54) y sus cristales:
     * por encima del suelo queda aire y dentro de la isla vuelve el end stone.
     */
    public static void clearAll(ServerLevel end, boolean oldRings) {
        int[] rings = oldRings ? new int[]{42, 54, IslandLayout.PILLAR_RING} : new int[]{IslandLayout.PILLAR_RING};
        for (int ring : rings) {
            for (int i = 0; i < IslandLayout.PILLARS; i++) {
                double a = 2.0 * (-Math.PI + (Math.PI / 10) * i);
                clearAround(end, Mth.floor(ring * Math.cos(a)), Mth.floor(ring * Math.sin(a)), ring == IslandLayout.PILLAR_RING ? 10 : 9);
            }
        }
        for (EndCrystal c : end.getEntitiesOfClass(EndCrystal.class, new AABB(-100, -64, -100, 100, 320, 100))) c.discard();
    }

    private static void clearAround(ServerLevel end, int cx, int cz, int rad) {
        end.getChunk(new BlockPos(cx, 0, cz));
        int[] gs = new int[12];
        int n = 0;
        for (int k = 0; k < 12; k++) {
            double a = k * Math.PI / 6;
            int g = IslandLayout.groundY(end, cx + Mth.floor((rad + 2) * Math.cos(a)), cz + Mth.floor((rad + 2) * Math.sin(a)), 140);
            if (g != Integer.MIN_VALUE) gs[n++] = g;
        }
        Arrays.sort(gs, 0, n);
        int gref = n == 0 ? Integer.MIN_VALUE : gs[n / 2];
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        int minY = Math.max(end.getMinBuildHeight(), TOP_Y - BOTTOM_OFFSET - 2);
        for (int dx = -rad; dx <= rad; dx++) {
            for (int dz = -rad; dz <= rad; dz++) {
                if (dx * dx + dz * dz > rad * rad + 1) continue;
                for (int y = minY; y < 200; y++) {
                    p.set(cx + dx, y, cz + dz);
                    BlockState s = end.getBlockState(p);
                    if (!isPillarJunk(s) && !TowerBloom.isBloom(s)) continue;
                    end.setBlock(p, y <= gref && y > gref - 30 ? Blocks.END_STONE.defaultBlockState() : Blocks.AIR.defaultBlockState(), 2 | 16);
                }
            }
        }
    }
}
