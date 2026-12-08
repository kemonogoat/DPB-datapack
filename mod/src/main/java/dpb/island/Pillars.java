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
        Rotation rot = calm ? Rotation.getRandom(RandomSource.create(seed ^ s.getCenterX() ^ s.getCenterZ())) : outward(s);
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

    /**
     * 1.0.2g: giro de los pilares rotos/con jaula: en todas las piezas de YUNG la punta rota se inclina hacia +X;
     * se elige el giro que la deja mirando hacia fuera del centro (como si la explosion viniera de dentro).
     */
    private static Rotation outward(EndSpike s) {
        Rotation best = Rotation.NONE;
        double bestDot = -1e9;
        for (Rotation r : Rotation.values()) {
            BlockPos t = StructureTemplate.transform(new BlockPos(1, 0, 0), net.minecraft.world.level.block.Mirror.NONE, r, BlockPos.ZERO);
            double dot = t.getX() * s.getCenterX() + t.getZ() * s.getCenterZ();
            if (dot > bestDot) { bestDot = dot; best = r; }
        }
        return best;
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

    // ============================================================================================ 1.0.2g: torres destrozadas

    private static final java.util.ArrayDeque<EndSpike> WRECK = new java.util.ArrayDeque<>();

    /** Pone en cola las 10 torres para destrozarlas (una por tick, {@link #wreckTick}). */
    public static void wreckAll(ServerLevel end) {
        WRECK.clear();
        WRECK.addAll(spikes(end));
    }

    /** Llamado cada tick (Garden.tick): destroza la siguiente torre de la cola. */
    public static void wreckTick(ServerLevel end) {
        EndSpike s = WRECK.poll();
        if (s != null) wreck(end, s);
    }

    /**
     * Torre destrozada tras la muerte del dragon: la punta cortada a distinta altura, 6-10 mordiscos grandes por los lados,
     * 4-7 pedazos arrancados que quedan flotando alrededor (hacia fuera y arriba) y casi la mitad de la obsidiana pasa a
     * obsidiana llorosa. Solo toca material de torre por encima del suelo.
     */
    private static void wreck(ServerLevel l, EndSpike s) {
        int cx = s.getCenterX(), cz = s.getCenterZ(), gy = IslandLayout.PILLAR_GROUND_Y, R = 10;
        l.getChunk(new BlockPos(cx, 0, cz));
        RandomSource r = RandomSource.create(l.getSeed() ^ (cx * 31L + cz) ^ l.getGameTime());
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        BlockState air = Blocks.AIR.defaultBlockState();
        int top = gy;
        for (int dx = -R; dx <= R; dx++) for (int dz = -R; dz <= R; dz++)
            for (int y = 200; y > top; y--) if (isPillarJunk(l.getBlockState(p.set(cx + dx, y, cz + dz)))) { top = y; break; }
        if (top <= gy + 4) return;
        int h = top - gy;
        double ol = Math.max(1, Math.sqrt(cx * cx + cz * cz)), ox = cx / ol, oz = cz / ol;
        // 1) punta cortada
        int cut = top - (int) (h * (0.15 + r.nextFloat() * 0.25));
        for (int dx = -R; dx <= R; dx++) for (int dz = -R; dz <= R; dz++)
            for (int y = cut; y <= top + 2; y++) if (isPillarJunk(l.getBlockState(p.set(cx + dx, y, cz + dz)))) l.setBlock(p, air, 2 | 16);
        top = cut - 1;
        h = top - gy;
        // 2) pedazos que se arrancan y quedan flotando (antes de los mordiscos, para que haya material)
        int chunks = 4 + r.nextInt(4);
        for (int k = 0; k < chunks; k++) {
            double a = r.nextDouble() * Math.PI * 2;
            int sy = gy + 6 + r.nextInt(Math.max(1, h - 6));
            int sx = cx + (int) Math.round(Math.cos(a) * 3.5), sz = cz + (int) Math.round(Math.sin(a) * 3.5);
            float rad = 1.5f + r.nextFloat() * 1.3f;
            double dirx = Math.cos(a) * 0.6 + ox * 0.4, dirz = Math.sin(a) * 0.6 + oz * 0.4;
            int mx = (int) Math.round(dirx * (4 + r.nextInt(6))), my = 3 + r.nextInt(10), mz = (int) Math.round(dirz * (4 + r.nextInt(6)));
            java.util.List<BlockPos> from = new java.util.ArrayList<>();
            java.util.List<BlockState> st = new java.util.ArrayList<>();
            int ri = (int) Math.ceil(rad);
            for (int dx = -ri; dx <= ri; dx++) for (int dy = -ri; dy <= ri; dy++) for (int dz = -ri; dz <= ri; dz++) {
                if (dx * dx + dy * dy + dz * dz > rad * rad) continue;
                BlockPos bp = new BlockPos(sx + dx, sy + dy, sz + dz);
                BlockState b = l.getBlockState(bp);
                if (bp.getY() <= gy || !isPillarJunk(b) || b.is(Blocks.BEDROCK)) continue;
                from.add(bp); st.add(b);
            }
            for (BlockPos bp : from) l.setBlock(bp, air, 2 | 16);
            for (int i = 0; i < from.size(); i++) {
                BlockPos to = from.get(i).offset(mx, my, mz);
                if (l.getBlockState(to).isAir()) l.setBlock(to, r.nextFloat() < 0.5f ? Blocks.CRYING_OBSIDIAN.defaultBlockState() : st.get(i), 2 | 16);
            }
        }
        // 3) mordiscos por los lados
        int bites = 6 + r.nextInt(5);
        for (int k = 0; k < bites; k++) {
            double a = r.nextDouble() * Math.PI * 2;
            int sy = gy + 3 + r.nextInt(Math.max(1, h - 2));
            double rad = 2 + r.nextDouble() * 2;
            int sx = cx + (int) Math.round(Math.cos(a) * 4), sz = cz + (int) Math.round(Math.sin(a) * 4);
            int ri = (int) Math.ceil(rad);
            for (int dx = -ri; dx <= ri; dx++) for (int dy = -ri; dy <= ri; dy++) for (int dz = -ri; dz <= ri; dz++) {
                if (dx * dx + dy * dy * 0.6 + dz * dz > rad * rad) continue;
                p.set(sx + dx, sy + dy, sz + dz);
                if (p.getY() <= gy + 1) continue;
                BlockState b = l.getBlockState(p);
                if (isPillarJunk(b) && !b.is(Blocks.BEDROCK)) l.setBlock(p, air, 2 | 16);
            }
        }
        // 4) obsidiana llorosa por todas partes (y algun hueco suelto)
        for (int dx = -R; dx <= R; dx++) for (int dz = -R; dz <= R; dz++)
            for (int y = gy + 1; y <= top; y++) {
                BlockState b = l.getBlockState(p.set(cx + dx, y, cz + dz));
                if (!b.is(Blocks.OBSIDIAN)) continue;
                float f = r.nextFloat();
                if (f < 0.45f) l.setBlock(p, Blocks.CRYING_OBSIDIAN.defaultBlockState(), 2 | 16);
                else if (f < 0.52f && y > gy + 3) l.setBlock(p, air, 2 | 16);
            }
        l.sendParticles(net.minecraft.core.particles.ParticleTypes.EXPLOSION_EMITTER, cx + .5, gy + h * 0.6, cz + .5, 2, 2, h * 0.3, 2, 0);
        l.sendParticles(net.minecraft.core.particles.ParticleTypes.REVERSE_PORTAL, cx + .5, gy + h * 0.5, cz + .5, 120, 3, h * 0.3, 3, 0.3);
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
                clearAround(end, Mth.floor(ring * Math.cos(a)), Mth.floor(ring * Math.sin(a)), ring == IslandLayout.PILLAR_RING ? 20 : 9);   // 1.0.8: 20 (antes 10): los pedazos que el destrozo deja flotando hasta ~16 bloques tambien se van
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
