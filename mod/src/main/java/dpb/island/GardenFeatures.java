package dpb.island;

import it.unimi.dsi.fastutil.longs.Long2IntOpenHashMap;
import it.unimi.dsi.fastutil.longs.LongArrayList;
import net.minecraft.core.BlockPos;
import net.minecraft.core.Direction;
import net.minecraft.core.Holder;
import net.minecraft.core.registries.BuiltInRegistries;
import net.minecraft.core.registries.Registries;
import net.minecraft.data.worldgen.features.TreeFeatures;
import net.minecraft.resources.ResourceKey;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.tags.BlockTags;
import net.minecraft.util.Mth;
import net.minecraft.util.RandomSource;
import net.minecraft.world.entity.EntityType;
import net.minecraft.world.entity.Mob;
import net.minecraft.world.entity.MobSpawnType;
import net.minecraft.world.entity.animal.FrogVariant;
import net.minecraft.world.entity.animal.Sheep;
import net.minecraft.world.entity.animal.frog.Frog;
import net.minecraft.world.item.DyeColor;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.level.block.Blocks;
import net.minecraft.world.level.block.CrossCollisionBlock;
import net.minecraft.world.level.block.LanternBlock;
import net.minecraft.world.level.block.PinkPetalsBlock;
import net.minecraft.world.level.block.StairBlock;
import net.minecraft.world.level.block.WallBlock;
import net.minecraft.world.level.block.WallSignBlock;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.level.block.state.properties.WallSide;
import net.minecraft.world.level.levelgen.feature.ConfiguredFeature;
import net.minecraft.world.level.levelgen.feature.SpikeFeature.EndSpike;

import java.util.List;

/**
 * Elementos del jardin que se ponen al terminar el pasto: estanques, rio, farolas y bancos, arboles, raices y animales.
 * Todo mide el suelo columna a columna: el agua nunca sube, las orillas se adaptan al terreno y nada se construye
 * a una altura fija (esto es lo que dejaba escalones y cuadrados planos en la version de comandos).
 */
final class GardenFeatures {
    static final String TAG_ANIMAL = "dke.isl.an";
    private static final int FLAGS = Block.UPDATE_CLIENTS;

    private GardenFeatures() {}

    // ============================================================================================ utilidades

    private static void set(ServerLevel l, BlockPos p, BlockState s) {
        l.setBlock(p, s, FLAGS);
    }

    private static boolean nearPillar(List<EndSpike> spikes, double x, double z, double margin) {
        for (EndSpike s : spikes) {
            double dx = x - s.getCenterX(), dz = z - s.getCenterZ();
            double r = IslandLayout.PILLAR_FOOTPRINT + margin;
            if (dx * dx + dz * dz < r * r) return true;
        }
        return false;
    }

    /** Escalera de llegada (de la plataforma al borde este de la isla). */
    private static boolean nearArrival(double x, double z) {
        return x > ArrivalPlatform.stairEndX() - 6 && Math.abs(z) < 7;
    }

    private static boolean nearPond(IslandData d, double x, double z, double r) {
        for (BlockPos p : d.ponds) if (Mth.square(p.getX() - x) + Mth.square(p.getZ() - z) < r * r) return true;
        return false;
    }

    // ============================================================================================ estanques

    /** Elige 2 sitios llanos dentro del anillo de pilares (el mas llano de 40 intentos cada uno). */
    static void pickPonds(ServerLevel l, IslandData d, RandomSource r) {
        d.ponds.clear();
        List<EndSpike> spikes = Pillars.spikes(l);
        for (int n = 0; n < 2; n++) {
            BlockPos best = null;
            int bestScore = Integer.MAX_VALUE;
            for (int t = 0; t < 40; t++) {
                double a = r.nextDouble() * Math.PI * 2, rad = 18 + r.nextDouble() * 38;
                int x = Mth.floor(Math.cos(a) * rad), z = Mth.floor(Math.sin(a) * rad);
                if (nearPillar(spikes, x, z, 9) || nearPond(d, x, z, 22) || nearArrival(x, z)) continue;
                int lo = Integer.MAX_VALUE, hi = Integer.MIN_VALUE;
                boolean ok = true;
                for (int dx = -5; dx <= 5 && ok; dx++) {
                    for (int dz = -4; dz <= 4; dz++) {
                        int g = IslandLayout.groundY(l, x + dx, z + dz, 130);
                        if (g == Integer.MIN_VALUE) { ok = false; break; }
                        lo = Math.min(lo, g);
                        hi = Math.max(hi, g);
                    }
                }
                if (!ok) continue;
                int score = hi - lo;
                if (score < bestScore) {
                    bestScore = score;
                    best = new BlockPos(x, lo, z);
                }
            }
            if (best != null) d.ponds.add(best);
        }
        d.setDirty();
    }

    /** Estanque eliptico con 2 de fondo en el medio, orilla de pasto al nivel del agua y nenufares. */
    static void buildPond(ServerLevel l, BlockPos c, RandomSource r, LongArrayList water, boolean decorate) {
        double rx = 4.5, rz = 3.5;
        int w = c.getY();
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        for (int dx = -7; dx <= 7; dx++) {
            for (int dz = -6; dz <= 6; dz++) {
                double e = (dx * dx) / (rx * rx) + (dz * dz) / (rz * rz);
                int x = c.getX() + dx, z = c.getZ() + dz;
                if (e <= 1.0) {
                    int top = IslandLayout.topSolidY(l, x, z, w + 12);
                    for (int y = w + 1; y <= Math.max(top, w + 1) + 1; y++) set(l, p.set(x, y, z), Blocks.AIR.defaultBlockState());
                    int depth = e < 0.45 ? 2 : 1;
                    for (int k = 0; k < depth; k++) {
                        set(l, p.set(x, w - k, z), Blocks.WATER.defaultBlockState());
                        water.add(p.asLong());
                    }
                    p.set(x, w - depth, z);
                    if (IslandLayout.isSoft(l.getBlockState(p)) || l.getBlockState(p).is(Blocks.END_STONE)) set(l, p, Blocks.DIRT.defaultBlockState());
                } else if (e <= 1.9) {
                    shapeBank(l, x, z, w, p);
                }
            }
        }
        if (!decorate) return;
        for (int i = 0; i < 4; i++) {
            int dx = r.nextInt(7) - 3, dz = r.nextInt(5) - 2;
            p.set(c.getX() + dx, w + 1, c.getZ() + dz);
            if (l.getBlockState(p.below()).is(Blocks.WATER) && l.getBlockState(p).isAir()) set(l, p, Blocks.LILY_PAD.defaultBlockState());
        }
    }

    /** Orilla: el suelo queda al nivel del agua (o 1 por encima); rellena con tierra si estaba mas bajo. */
    private static void shapeBank(ServerLevel l, int x, int z, int w, BlockPos.MutableBlockPos p) {
        int g = IslandLayout.topSolidY(l, x, z, w + 12);
        if (g == Integer.MIN_VALUE) return;
        int b = g >= w + 1 ? w + 1 : w;
        for (int y = b + 1; y <= g; y++) set(l, p.set(x, y, z), Blocks.AIR.defaultBlockState());
        for (int y = g + 1; y < b; y++) set(l, p.set(x, y, z), Blocks.DIRT.defaultBlockState());
        set(l, p.set(x, b, z), Blocks.GRASS_BLOCK.defaultBlockState());
        if (b == w + 1 && IslandLayout.isSoft(l.getBlockState(p.set(x, w, z)))) set(l, p, Blocks.DIRT.defaultBlockState());
    }

    static void frogs(ServerLevel l, BlockPos c) {
        ResourceKey<FrogVariant>[] vs = new ResourceKey[]{FrogVariant.TEMPERATE, FrogVariant.WARM, FrogVariant.COLD, FrogVariant.TEMPERATE};
        int[][] off = {{6, 1}, {-6, -1}, {1, 5}, {-1, -5}};
        for (int i = 0; i < 4; i++) {
            Frog f = EntityType.FROG.create(l);
            if (f == null) continue;
            int x = c.getX() + off[i][0], z = c.getZ() + off[i][1];
            int y = IslandLayout.topSolidY(l, x, z, c.getY() + 8) + 1;
            f.setVariant(BuiltInRegistries.FROG_VARIANT.getHolderOrThrow(vs[i]));
            spawn(l, f, x + 0.5, y, z + 0.5);
        }
    }

    // ============================================================================================ rio

    /** Busca una semilla de rio valida (largo, sin cruzar pilares, estanques, centro ni llegada). */
    static long pickRiver(ServerLevel l, IslandData d, RandomSource r) {
        for (int t = 0; t < 30; t++) {
            long seed = r.nextLong() | 1L;
            if (river(l, d, seed, null) >= 120) return seed;
        }
        return 0;
    }

    /**
     * Rio desde cerca del centro hasta el borde de la isla, con meandros. El agua solo baja (cascadas de 1 bloque) y el
     * cauce se excava como mucho 3 bloques; si el terreno subiera mas, el rio acaba en ese punto.
     * Con {@code water} = null solo mide (devuelve pasos validos, o -1 si choca con algo).
     */
    static int river(ServerLevel l, IslandData d, long seed, LongArrayList water) {
        RandomSource r = RandomSource.create(seed);
        double theta = r.nextDouble() * Math.PI * 2, phi = r.nextDouble() * Math.PI * 2;
        List<EndSpike> spikes = Pillars.spikes(l);
        double x = Math.cos(theta) * 14, z = Math.sin(theta) * 14;
        int w = Integer.MAX_VALUE;
        Long2IntOpenHashMap cols = water == null ? null : new Long2IntOpenHashMap();
        int steps = 0;
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        for (int t = 0; t < 600; t++) {
            double h = theta + 0.45 * Math.sin(t * 0.045 + phi) + 0.2 * Math.sin(t * 0.11 + 2 * phi);
            double fx = Math.cos(h), fz = Math.sin(h);
            x += fx * 0.5;
            z += fz * 0.5;
            if (nearPillar(spikes, x, z, 5) || nearPond(d, x, z, 9) || nearArrival(x, z)) return water == null ? -1 : steps;
            int s = IslandLayout.groundY(l, Mth.floor(x), Mth.floor(z), 130);
            if (s == Integer.MIN_VALUE || s < 20) break; // borde de la isla
            if (w == Integer.MAX_VALUE) w = s;
            w = Math.min(w, s);
            if (s - w > 3) break;
            steps++;
            if (water == null) continue;
            // cauce de 3 de ancho (5 muestras) y orillas
            for (double o : new double[]{-1, -0.5, 0, 0.5, 1}) {
                int cx = Mth.floor(x - fz * o), cz = Mth.floor(z + fx * o);
                long key = BlockPos.asLong(cx, 0, cz);
                if (cols.containsKey(key) && cols.get(key) <= w) continue;
                cols.put(key, w);
                int top = IslandLayout.topSolidY(l, cx, cz, w + 10);
                for (int y = w + 1; y <= Math.max(top, w) + 1; y++) {
                    BlockState bs = l.getBlockState(p.set(cx, y, cz));
                    if (!bs.isAir() && !bs.is(BlockTags.LOGS)) set(l, p, Blocks.AIR.defaultBlockState());
                }
                set(l, p.set(cx, w, cz), Blocks.WATER.defaultBlockState());
                water.add(p.asLong());
                if (IslandLayout.isSoft(l.getBlockState(p.set(cx, w - 1, cz)))) set(l, p, Blocks.DIRT.defaultBlockState());
            }
            for (double o : new double[]{-2.1, -1.6, 1.6, 2.1}) {
                int bx = Mth.floor(x - fz * o), bz = Mth.floor(z + fx * o);
                if (cols.containsKey(BlockPos.asLong(bx, 0, bz))) continue;
                int g = IslandLayout.topSolidY(l, bx, bz, w + 10);
                if (g == Integer.MIN_VALUE) continue;
                if (g < w) {
                    for (int y = g + 1; y < w; y++) set(l, p.set(bx, y, bz), Blocks.DIRT.defaultBlockState());
                    set(l, p.set(bx, w, bz), Blocks.GRASS_BLOCK.defaultBlockState());
                }
            }
        }
        if (water != null) seal(l, cols, p);
        return steps;
    }

    /** Cierra los huecos laterales al nivel del agua para que no se derrame (menos hacia otra parte del rio). */
    private static void seal(ServerLevel l, Long2IntOpenHashMap cols, BlockPos.MutableBlockPos p) {
        for (Long2IntOpenHashMap.Entry e : cols.long2IntEntrySet()) {
            int x = BlockPos.getX(e.getLongKey()), z = BlockPos.getZ(e.getLongKey()), w = e.getIntValue();
            for (Direction dir : Direction.Plane.HORIZONTAL) {
                int nx = x + dir.getStepX(), nz = z + dir.getStepZ();
                if (cols.containsKey(BlockPos.asLong(nx, 0, nz))) continue;
                BlockState s = l.getBlockState(p.set(nx, w, nz));
                if (IslandLayout.isSoft(s) && !s.is(Blocks.WATER)) {
                    // si debajo no hay isla, es el borde: se deja caer la cascada
                    if (IslandLayout.groundY(l, nx, nz, w) == Integer.MIN_VALUE) continue;
                    set(l, p, Blocks.GRASS_BLOCK.defaultBlockState());
                }
            }
        }
    }

    // ============================================================================================ farolas y bancos

    static void pickDecor(ServerLevel l, IslandData d, RandomSource r, LongArrayList water) {
        d.decor.clear();
        List<EndSpike> spikes = Pillars.spikes(l);
        int lamps = 0, benches = 0;
        for (int t = 0; t < 180 && (lamps < 12 || benches < 12); t++) {
            double a = r.nextDouble() * Math.PI * 2, rad = 14 + r.nextDouble() * 42;
            int x = Mth.floor(Math.cos(a) * rad), z = Mth.floor(Math.sin(a) * rad);
            if (nearPillar(spikes, x, z, 5) || nearPond(d, x, z, 9) || nearWater(water, x, z, 3)) continue;
            int g = IslandLayout.topSolidY(l, x, z, 130);
            if (g == Integer.MIN_VALUE || !l.getBlockState(new BlockPos(x, g, z)).is(Blocks.GRASS_BLOCK)) continue;
            BlockPos pos = new BlockPos(x, g + 1, z);
            if (tooClose(d, pos)) continue;
            if (lamps < 12 && (benches >= 12 || r.nextBoolean())) {
                if (!lampFits(l, pos)) continue;
                d.decor.add(new IslandData.Decor(IslandData.Decor.LAMP, pos));
                lamps++;
            } else {
                int kind = IslandData.Decor.BENCH_N + r.nextInt(4);
                if (!benchFits(l, pos, kind)) continue;
                d.decor.add(new IslandData.Decor(kind, pos));
                benches++;
            }
        }
        d.setDirty();
    }

    private static boolean nearWater(LongArrayList water, int x, int z, int r) {
        for (int i = 0; i < water.size(); i++) {
            long k = water.getLong(i);
            if (Math.abs(BlockPos.getX(k) - x) <= r && Math.abs(BlockPos.getZ(k) - z) <= r) return true;
        }
        return false;
    }

    private static boolean tooClose(IslandData d, BlockPos p) {
        for (IslandData.Decor o : d.decor) if (o.pos().distSqr(p) < 25) return true;
        return false;
    }

    private static boolean open(ServerLevel l, BlockPos p) {
        BlockState s = l.getBlockState(p);
        return s.isAir() || s.is(Blocks.SHORT_GRASS) || s.is(BlockTags.SMALL_FLOWERS) || s.is(Blocks.PINK_PETALS);
    }

    private static boolean lampFits(ServerLevel l, BlockPos p) {
        for (int y = 0; y <= 5; y++) if (!open(l, p.above(y))) return false;
        return open(l, p.offset(1, 3, 0)) && open(l, p.offset(-1, 3, 0));
    }

    private static Direction benchAxis(int kind) {
        return kind == IslandData.Decor.BENCH_N || kind == IslandData.Decor.BENCH_S ? Direction.EAST : Direction.SOUTH;
    }

    private static boolean benchFits(ServerLevel l, BlockPos p, int kind) {
        Direction along = benchAxis(kind);
        for (int i = -1; i <= 2; i++) {
            BlockPos q = p.relative(along, i);
            if (!open(l, q) || !l.getBlockState(q.below()).is(Blocks.GRASS_BLOCK)) return false;
        }
        return true;
    }

    static void buildDecor(ServerLevel l, IslandData.Decor d) {
        BlockPos p = d.pos();
        if (!l.getBlockState(p.below()).is(Blocks.GRASS_BLOCK)) return; // el suelo cambio: no se pone
        if (d.kind() == IslandData.Decor.LAMP) {
            set(l, p, Blocks.POLISHED_BLACKSTONE_WALL.defaultBlockState().setValue(WallBlock.UP, true));
            for (int y = 1; y <= 3; y++) set(l, p.above(y), Blocks.DARK_OAK_FENCE.defaultBlockState());
            set(l, p.above(4), Blocks.DARK_OAK_FENCE.defaultBlockState().setValue(CrossCollisionBlock.EAST, true).setValue(CrossCollisionBlock.WEST, true));
            set(l, p.offset(1, 4, 0), Blocks.DARK_OAK_FENCE.defaultBlockState().setValue(CrossCollisionBlock.WEST, true));
            set(l, p.offset(-1, 4, 0), Blocks.DARK_OAK_FENCE.defaultBlockState().setValue(CrossCollisionBlock.EAST, true));
            set(l, p.offset(1, 3, 0), Blocks.LANTERN.defaultBlockState().setValue(LanternBlock.HANGING, true));
            set(l, p.offset(-1, 3, 0), Blocks.LANTERN.defaultBlockState().setValue(LanternBlock.HANGING, true));
            set(l, p.above(5), Blocks.LANTERN.defaultBlockState());
            return;
        }
        Direction along = benchAxis(d.kind());
        Direction facing = switch (d.kind()) {
            case IslandData.Decor.BENCH_N -> Direction.NORTH;
            case IslandData.Decor.BENCH_S -> Direction.SOUTH;
            case IslandData.Decor.BENCH_E -> Direction.EAST;
            default -> Direction.WEST;
        };
        set(l, p, Blocks.OAK_STAIRS.defaultBlockState().setValue(StairBlock.FACING, facing));
        set(l, p.relative(along), Blocks.OAK_STAIRS.defaultBlockState().setValue(StairBlock.FACING, facing));
        set(l, p.relative(along, -1), Blocks.OAK_WALL_SIGN.defaultBlockState().setValue(WallSignBlock.FACING, along.getOpposite()));
        set(l, p.relative(along, 2), Blocks.OAK_WALL_SIGN.defaultBlockState().setValue(WallSignBlock.FACING, along));
    }

    static boolean isDecorBlock(BlockState s) {
        return s.is(Blocks.POLISHED_BLACKSTONE_WALL) || s.is(Blocks.DARK_OAK_FENCE) || s.is(Blocks.LANTERN)
                || s.is(Blocks.OAK_STAIRS) || s.is(Blocks.OAK_WALL_SIGN);
    }

    static void clearDecor(ServerLevel l, IslandData.Decor d) {
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        BlockPos c = d.pos();
        for (int dx = -2; dx <= 2; dx++)
            for (int dz = -2; dz <= 2; dz++)
                for (int dy = 0; dy <= 6; dy++)
                    if (isDecorBlock(l.getBlockState(p.set(c.getX() + dx, c.getY() + dy, c.getZ() + dz)))) set(l, p, Blocks.AIR.defaultBlockState());
    }

    // ============================================================================================ arboles y raices

    @SuppressWarnings("unchecked")
    private static final ResourceKey<ConfiguredFeature<?, ?>>[] TREES = new ResourceKey[]{
            TreeFeatures.OAK, TreeFeatures.FANCY_OAK, TreeFeatures.SPRUCE, TreeFeatures.MEGA_SPRUCE, TreeFeatures.CHERRY, TreeFeatures.CHERRY};

    /** {@code count} arboles entre radio 78 y 122 (pasto, sin agua al lado). {@code only} fija el tipo (cerezos). */
    static int trees(ServerLevel l, RandomSource r, int count, ResourceKey<ConfiguredFeature<?, ?>> only) {
        var reg = l.registryAccess().registryOrThrow(Registries.CONFIGURED_FEATURE);
        int placed = 0;
        for (int t = 0; t < count * 3 && placed < count; t++) {
            double a = r.nextDouble() * Math.PI * 2, rad = 78 + r.nextDouble() * 44;
            int x = Mth.floor(Math.cos(a) * rad), z = Mth.floor(Math.sin(a) * rad);
            if (nearArrival(x, z)) continue;
            int g = IslandLayout.topSolidY(l, x, z, 130);
            if (g == Integer.MIN_VALUE || !l.getBlockState(new BlockPos(x, g, z)).is(Blocks.GRASS_BLOCK)) continue;
            ResourceKey<ConfiguredFeature<?, ?>> key = only != null ? only : TREES[r.nextInt(TREES.length)];
            Holder<ConfiguredFeature<?, ?>> h = reg.getHolder(key).orElse(null);
            if (h != null && h.value().place(l, l.getChunkSource().getGenerator(), r, new BlockPos(x, g + 1, z))) placed++;
        }
        return placed;
    }

    /** Raices colgando bajo el borde de la isla (radio 95-135): troncos de roble/roble oscuro y raiz colgante al final. */
    static void roots(ServerLevel l, RandomSource r) {
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        for (int i = 0; i < 60; i++) {
            double a = r.nextDouble() * Math.PI * 2, rad = 95 + r.nextDouble() * 40;
            int x = Mth.floor(Math.cos(a) * rad), z = Mth.floor(Math.sin(a) * rad);
            int y = 1;
            while (y < 77 && l.getBlockState(p.set(x, y, z)).isAir()) y++;
            if (y >= 77 || !l.getBlockState(p).is(Blocks.END_STONE)) continue;
            BlockState log = r.nextBoolean() ? Blocks.OAK_LOG.defaultBlockState() : Blocks.DARK_OAK_LOG.defaultBlockState();
            int len = 10 + r.nextInt(13), thick = 5 + r.nextInt(4);
            int cx = x, cy = y - 1, cz = z;
            for (int k = 0; k < len; k++) {
                if (!l.getBlockState(p.set(cx, cy, cz)).isAir()) break;
                set(l, p, log);
                if (k < thick) {
                    for (int[] o : new int[][]{{1, 0}, {0, 1}, {1, 1}})
                        if (l.getBlockState(p.set(cx + o[0], cy, cz + o[1])).isAir()) set(l, p, log);
                }
                int dir = r.nextInt(16);
                if (dir == 0) cx++;
                else if (dir == 1) cx--;
                else if (dir == 2) cz++;
                else if (dir == 3) cz--;
                else cy--;
            }
            if (l.getBlockState(p.set(cx, cy, cz)).isAir()) set(l, p, Blocks.HANGING_ROOTS.defaultBlockState());
        }
    }

    // ============================================================================================ animales

    /** 5 vacas, 5 cerdos, 6 conejos, 5 ovejas (algunas de color) y 5 gallinas dentro de los pilares (radio 14-56). */
    static void animals(ServerLevel l, RandomSource r) {
        List<EndSpike> spikes = Pillars.spikes(l);
        EntityType<?>[] order = new EntityType<?>[26];
        for (int i = 0; i < 26; i++) {
            int n = 26 - i;
            order[i] = n >= 22 ? EntityType.COW : n >= 17 ? EntityType.PIG : n >= 11 ? EntityType.RABBIT : n >= 6 ? EntityType.SHEEP : EntityType.CHICKEN;
        }
        DyeColor[] wool = {DyeColor.GRAY, DyeColor.LIGHT_GRAY, DyeColor.BLACK, DyeColor.BROWN, DyeColor.PINK};
        for (EntityType<?> type : order) {
            for (int t = 0; t < 6; t++) {
                double a = r.nextDouble() * Math.PI * 2, rad = 14 + r.nextDouble() * 42;
                int x = Mth.floor(Math.cos(a) * rad), z = Mth.floor(Math.sin(a) * rad);
                if (nearPillar(spikes, x, z, 3)) continue;
                int g = IslandLayout.topSolidY(l, x, z, 130);
                if (g == Integer.MIN_VALUE || !l.getBlockState(new BlockPos(x, g, z)).is(Blocks.GRASS_BLOCK)) continue;
                if (!(type.create(l) instanceof Mob m)) break;
                if (m instanceof Sheep s && r.nextInt(2) == 0) s.setColor(wool[r.nextInt(wool.length)]);
                spawn(l, m, x + 0.5, g + 1, z + 0.5);
                break;
            }
        }
    }

    private static void spawn(ServerLevel l, Mob m, double x, double y, double z) {
        m.moveTo(x, y, z, l.random.nextFloat() * 360f, 0f);
        m.finalizeSpawn(l, l.getCurrentDifficultyAt(m.blockPosition()), MobSpawnType.COMMAND, null);
        m.addTag(TAG_ANIMAL);
        m.setPersistenceRequired();
        l.addFreshEntity(m);
    }

    // ============================================================================================ plantas

    static BlockState randomFlower(RandomSource r) {
        return switch (r.nextInt(14)) {
            case 0 -> Blocks.DANDELION.defaultBlockState();
            case 1 -> Blocks.POPPY.defaultBlockState();
            case 2 -> Blocks.BLUE_ORCHID.defaultBlockState();
            case 3 -> Blocks.ALLIUM.defaultBlockState();
            case 4 -> Blocks.AZURE_BLUET.defaultBlockState();
            case 5 -> Blocks.RED_TULIP.defaultBlockState();
            case 6 -> Blocks.ORANGE_TULIP.defaultBlockState();
            case 7 -> Blocks.WHITE_TULIP.defaultBlockState();
            case 8 -> Blocks.PINK_TULIP.defaultBlockState();
            case 9 -> Blocks.OXEYE_DAISY.defaultBlockState();
            case 10 -> Blocks.CORNFLOWER.defaultBlockState();
            case 11 -> Blocks.LILY_OF_THE_VALLEY.defaultBlockState();
            case 12 -> Blocks.TORCHFLOWER.defaultBlockState();
            default -> Blocks.PINK_PETALS.defaultBlockState().setValue(PinkPetalsBlock.AMOUNT, 4);
        };
    }
}
