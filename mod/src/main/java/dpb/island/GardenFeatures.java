package dpb.island;

import it.unimi.dsi.fastutil.longs.Long2IntOpenHashMap;
import it.unimi.dsi.fastutil.longs.LongArrayList;
import net.minecraft.core.BlockPos;
import net.minecraft.core.Direction;
import net.minecraft.core.registries.BuiltInRegistries;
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
import net.minecraft.world.level.block.SlabBlock;
import net.minecraft.world.level.block.StairBlock;
import net.minecraft.world.level.block.WallBlock;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.level.block.state.properties.BlockStateProperties;
import net.minecraft.world.level.block.state.properties.Property;
import net.minecraft.world.level.block.state.properties.SlabType;
import net.minecraft.world.level.levelgen.feature.SpikeFeature.EndSpike;

import java.util.ArrayList;
import java.util.List;

/**
 * Elementos del jardin que se ponen al terminar el suelo: camino, estanques, farolas y bancos, arboles pequenos,
 * cristales, raices, islotes flotantes y animales. Bloques de BetterEnd (o vanilla) segun {@link Palette}.
 * Todo mide el suelo columna a columna y se adapta al relieve.
 */
final class GardenFeatures {
    static final String TAG_ANIMAL = "dke.isl.an";
    private static final int FLAGS = Block.UPDATE_CLIENTS | Block.UPDATE_KNOWN_SHAPE;

    private GardenFeatures() {}

    // ============================================================================================ utilidades

    private static void set(ServerLevel l, BlockPos p, BlockState s) {
        l.setBlock(p, s, FLAGS);
    }

    private static boolean nearPillar(List<EndSpike> spikes, double x, double z, double margin) {
        double r = IslandLayout.PILLAR_FOOTPRINT + margin;
        for (EndSpike s : spikes) if (Mth.square(x - s.getCenterX()) + Mth.square(z - s.getCenterZ()) < r * r) return true;
        return false;
    }

    /** Escalera de llegada. */
    private static boolean nearArrival(double x, double z) {
        return x > ArrivalPlatform.stairEndX() - 4 && Math.abs(z) < 7;
    }

    private static boolean nearPond(IslandData d, double x, double z, double r) {
        for (BlockPos p : d.ponds) if (Mth.square(p.getX() - x) + Mth.square(p.getZ() - z) < r * r) return true;
        return false;
    }

    /** Sitio libre para poner algo: fuera de pilares, llegada, camino, estanques y del centro. */
    private static boolean blocked(ServerLevel l, IslandData d, double x, double z, double margin) {
        return Mth.square(x) + Mth.square(z) < Mth.square(12 + margin) || nearPillar(Pillars.spikes(l), x, z, margin)
                || nearArrival(x, z) || Path.near(x, z, 2.5 + margin) || nearPond(d, x, z, 7 + margin);
    }

    /** Suelo del jardin bajo (x, z): y del bloque de suelo o MIN_VALUE. */
    private static int gardenTop(ServerLevel l, int x, int z) {
        int g = IslandLayout.topSolidY(l, x, z, 140);
        if (g == Integer.MIN_VALUE || !Palette.get().isGardenGround(l.getBlockState(new BlockPos(x, g, z)))) return Integer.MIN_VALUE;
        return g;
    }

    @SuppressWarnings({"unchecked", "rawtypes"})
    private static BlockState withShape(BlockState s, String value) {
        Property p = s.getBlock().getStateDefinition().getProperty("shape");
        if (p == null) return s;
        for (Object v : p.getPossibleValues()) if (p.getName((Comparable) v).equals(value)) return s.setValue(p, (Comparable) v);
        return s;
    }

    // ============================================================================================ camino

    /**
     * Camino de tierra y piedra desde el final de la escalera (este) hasta la fuente del centro. Rodea el pilar del este
     * pasando entre dos pilares; la altura se suaviza a lo largo (media de 9 pasos) para que no haya escalones bruscos.
     */
    static final class Path {
        private static final double HALF = 1.7;
        private static double[][] samples = new double[0][];
        private static int builtFor = Integer.MIN_VALUE;

        /** Puntos del camino cada 0,5 bloques (Catmull-Rom por los puntos de paso). */
        static double[][] samples() {
            int endX = ArrivalPlatform.stairEndX();
            if (builtFor == endX) return samples;
            double[][] cp = {{endX + 4, 0}, {endX, 0}, {78, 11}, {62, 21}, {40, 14}, {20, 6}, {9, 3}, {5, 1.5}};
            List<double[]> out = new ArrayList<>();
            for (int i = 1; i < cp.length - 2; i++) {
                double len = Math.hypot(cp[i + 1][0] - cp[i][0], cp[i + 1][1] - cp[i][1]);
                int n = Math.max(2, (int) (len * 2));
                for (int k = 0; k < n; k++) {
                    double t = k / (double) n, t2 = t * t, t3 = t2 * t;
                    double[] q = new double[2];
                    for (int c = 0; c < 2; c++) {
                        q[c] = 0.5 * (2 * cp[i][c] + (-cp[i - 1][c] + cp[i + 1][c]) * t
                                + (2 * cp[i - 1][c] - 5 * cp[i][c] + 4 * cp[i + 1][c] - cp[i + 2][c]) * t2
                                + (-cp[i - 1][c] + 3 * cp[i][c] - 3 * cp[i + 1][c] + cp[i + 2][c]) * t3);
                    }
                    out.add(q);
                }
            }
            samples = out.toArray(new double[0][]);
            builtFor = endX;
            return samples;
        }

        static boolean near(double x, double z, double r) {
            double r2 = r * r;
            for (double[] s : samples()) if (Mth.square(s[0] - x) + Mth.square(s[1] - z) < r2) return true;
            return false;
        }

        static void build(ServerLevel l, RandomSource r) {
            Palette pal = Palette.get();
            double[][] s = samples();
            int n = s.length;
            int[] ground = new int[n];
            for (int i = 0; i < n; i++) ground[i] = IslandLayout.groundY(l, Mth.floor(s[i][0]), Mth.floor(s[i][1]), 140);
            BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
            Long2IntOpenHashMap done = new Long2IntOpenHashMap();
            for (int i = 0; i < n; i++) {
                // altura suavizada a lo largo del camino
                int sum = 0, c = 0;
                for (int k = Math.max(0, i - 9); k <= Math.min(n - 1, i + 9); k++) if (ground[k] != Integer.MIN_VALUE) { sum += ground[k]; c++; }
                if (c == 0) continue;
                int h = Math.round(sum / (float) c);
                if (Math.hypot(s[i][0], s[i][1]) < 16) h = IslandLayout.CENTER_Y;
                for (int dx = -3; dx <= 3; dx++) {
                    for (int dz = -3; dz <= 3; dz++) {
                        int x = Mth.floor(s[i][0]) + dx, z = Mth.floor(s[i][1]) + dz;
                        double dd = Math.hypot(x + 0.5 - s[i][0], z + 0.5 - s[i][1]);
                        if (dd > HALF + 1.0) continue;
                        if (Math.hypot(x, z) <= CenterSpike.RIM + 1.5) continue; // la fuente
                        long key = BlockPos.asLong(x, 0, z);
                        boolean edge = dd > HALF;
                        if (done.containsKey(key) && (done.get(key) == 0 || edge)) continue;
                        done.put(key, edge ? 1 : 0);
                        int g = IslandLayout.groundY(l, x, z, 140);
                        if (g == Integer.MIN_VALUE) continue;
                        int target = edge ? (g + h + 1) / 2 : h; // el borde rampa entre camino y pradera
                        for (int y = g + 1; y <= target; y++) set(l, p.set(x, y, z), Blocks.END_STONE.defaultBlockState());
                        for (int y = g; y > target; y--) set(l, p.set(x, y, z), Blocks.AIR.defaultBlockState());
                        for (int y = target + 1; y <= target + 3; y++) {
                            BlockState a = l.getBlockState(p.set(x, y, z));
                            if (!a.isAir() && IslandLayout.isSoft(a)) set(l, p, Blocks.AIR.defaultBlockState());
                        }
                        set(l, p.set(x, target, z), edge ? edgeBlock(pal, r, x, z) : pathBlock(pal, r, x, z));
                        if (IslandLayout.isSoft(l.getBlockState(p.set(x, target - 1, z)))) set(l, p, (pal.betterEnd ? Blocks.END_STONE : Blocks.DIRT).defaultBlockState());
                    }
                }
            }
            // farolas a los lados cada ~14 bloques
            for (int i = 10, side = 1; i < n - 30; i += 28, side = -side) {
                double[] a = s[i], b = s[Math.min(n - 1, i + 1)];
                double fx = b[0] - a[0], fz = b[1] - a[1], fl = Math.max(1e-6, Math.hypot(fx, fz));
                int x = Mth.floor(a[0] - fz / fl * 3.2 * side), z = Mth.floor(a[1] + fx / fl * 3.2 * side);
                int g = IslandLayout.topSolidY(l, x, z, 140);
                if (g != Integer.MIN_VALUE) lamp(l, new BlockPos(x, g + 1, z), 2);
            }
        }

        /** Camino: con BetterEnd, piedra del End (end stone, ladrillo, purpur de las ciudades del End y algo de obsidiana); sin el, tierra. */
        private static BlockState pathBlock(Palette pal, RandomSource r, int x, int z) {
            int k = r.nextInt(100);
            if (pal.betterEnd) {
                if (k < 34) return Blocks.END_STONE_BRICKS.defaultBlockState();
                if (k < 56) return Blocks.END_STONE.defaultBlockState();
                if (k < 74) return Blocks.PURPUR_BLOCK.defaultBlockState();
                if (k < 84) return pal.zoneAt(x, z, r).path();
                if (k < 93) return Blocks.PURPUR_PILLAR.defaultBlockState();
                if (k < 98) return Blocks.OBSIDIAN.defaultBlockState();
                return Blocks.CRYING_OBSIDIAN.defaultBlockState();
            }
            if (k < 38) return Blocks.DIRT_PATH.defaultBlockState();
            if (k < 60) return pal.zoneAt(x, z, r).path();
            if (k < 78) return Blocks.COARSE_DIRT.defaultBlockState();
            if (k < 88) return Blocks.ROOTED_DIRT.defaultBlockState();
            if (k < 95) return Blocks.MOSSY_COBBLESTONE.defaultBlockState();
            return Blocks.COBBLESTONE.defaultBlockState();
        }

        private static BlockState edgeBlock(Palette pal, RandomSource r, int x, int z) {
            int k = r.nextInt(100);
            if (pal.betterEnd) {
                if (k < 16) return Blocks.END_STONE.defaultBlockState();
                if (k < 26) return Blocks.END_STONE_BRICKS.defaultBlockState();
                if (k < 32) return Blocks.OBSIDIAN.defaultBlockState();
                return pal.zoneAt(x, z, r).ground();
            }
            if (k < 14) return Blocks.MOSSY_COBBLESTONE.defaultBlockState();
            if (k < 22) return Blocks.COBBLESTONE.defaultBlockState();
            if (k < 34) return Blocks.COARSE_DIRT.defaultBlockState();
            return pal.zoneAt(x, z, r).ground();
        }
    }

    // ============================================================================================ estanques

    /** Elige 2 sitios llanos dentro del anillo de pilares (el mas llano de 40 intentos cada uno). */
    static void pickPonds(ServerLevel l, IslandData d, RandomSource r) {
        d.ponds.clear();
        for (int n = 0; n < 2; n++) {
            BlockPos best = null;
            int bestScore = Integer.MAX_VALUE;
            for (int t = 0; t < 40; t++) {
                double a = r.nextDouble() * Math.PI * 2, rad = 20 + r.nextDouble() * 34;
                int x = Mth.floor(Math.cos(a) * rad), z = Mth.floor(Math.sin(a) * rad);
                if (nearPillar(Pillars.spikes(l), x, z, 8) || nearPond(d, x, z, 24) || nearArrival(x, z) || Path.near(x, z, 10)) continue;
                int lo = Integer.MAX_VALUE, hi = Integer.MIN_VALUE;
                boolean ok = true;
                for (int dx = -5; dx <= 5 && ok; dx++) {
                    for (int dz = -4; dz <= 4; dz++) {
                        int g = IslandLayout.groundY(l, x + dx, z + dz, 140);
                        if (g == Integer.MIN_VALUE) { ok = false; break; }
                        lo = Math.min(lo, g);
                        hi = Math.max(hi, g);
                    }
                }
                if (!ok) continue;
                if (hi - lo < bestScore) {
                    bestScore = hi - lo;
                    best = new BlockPos(x, lo, z);
                }
            }
            if (best != null) d.ponds.add(best);
        }
        d.setDirty();
    }

    /**
     * Estanque eliptico lleno hasta el borde (el agua queda a ras de la orilla), 2 de fondo en el medio y orillas en
     * pendiente suave (1 bloque cada 2) hasta el terreno de alrededor.
     */
    static void buildPond(ServerLevel l, BlockPos c, RandomSource r, LongArrayList water, boolean decorate) {
        double rx = 4.5, rz = 3.5;
        int w = c.getY();
        Palette pal = Palette.get();
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        for (int dx = -12; dx <= 12; dx++) {
            for (int dz = -11; dz <= 11; dz++) {
                double e = (dx * dx) / (rx * rx) + (dz * dz) / (rz * rz);
                if (e > 6.5) continue;
                int x = c.getX() + dx, z = c.getZ() + dz;
                int top = IslandLayout.topSolidY(l, x, z, w + 14);
                if (top == Integer.MIN_VALUE) continue;
                if (e <= 1.0) {
                    for (int y = w + 1; y <= Math.max(top, w + 1) + 1; y++) set(l, p.set(x, y, z), Blocks.AIR.defaultBlockState());
                    int depth = e < 0.45 ? 2 : 1;
                    for (int k = 0; k < depth; k++) {
                        set(l, p.set(x, w - k, z), Blocks.WATER.defaultBlockState());
                        water.add(p.asLong());
                    }
                    p.set(x, w - depth, z);
                    if (IslandLayout.isSoft(l.getBlockState(p)) || l.getBlockState(p).is(Blocks.END_STONE)) set(l, p, Blocks.DIRT.defaultBlockState());
                } else {
                    // orilla: a ras del agua junto a ella y subiendo 1 bloque cada 2 hasta el terreno
                    int b = w + (int) Math.floor((Math.sqrt(e) - 1.0) * rx / 2.0);
                    if (top > b) {
                        for (int y = b + 1; y <= top + 1; y++) {
                            BlockState s = l.getBlockState(p.set(x, y, z));
                            if (!s.isAir() && !s.is(BlockTags.LOGS)) set(l, p, Blocks.AIR.defaultBlockState());
                        }
                        set(l, p.set(x, b, z), pal.zoneAt(x, z, r).ground());
                    } else if (top < w) {
                        for (int y = top + 1; y < w; y++) set(l, p.set(x, y, z), Blocks.DIRT.defaultBlockState());
                        set(l, p.set(x, w, z), pal.zoneAt(x, z, r).ground());
                    }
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

    // ============================================================================================ farolas y bancos

    static void pickDecor(ServerLevel l, IslandData d, RandomSource r, LongArrayList water) {
        d.decor.clear();
        int lamps = 0, benches = 0;
        for (int t = 0; t < 200 && (lamps < 8 || benches < 10); t++) {
            double a = r.nextDouble() * Math.PI * 2, rad = 16 + r.nextDouble() * 44;
            int x = Mth.floor(Math.cos(a) * rad), z = Mth.floor(Math.sin(a) * rad);
            if (blocked(l, d, x, z, 2) || nearWater(water, x, z, 3)) continue;
            int g = gardenTop(l, x, z);
            if (g == Integer.MIN_VALUE) continue;
            BlockPos pos = new BlockPos(x, g + 1, z);
            if (tooClose(d, pos)) continue;
            if (lamps < 8 && (benches >= 10 || r.nextBoolean())) {
                if (!fits(l, pos, 0, 4)) continue;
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
        for (IslandData.Decor o : d.decor) if (o.pos().distSqr(p) < 49) return true;
        return false;
    }

    private static boolean open(ServerLevel l, BlockPos p) {
        BlockState s = l.getBlockState(p);
        return s.isAir() || (IslandLayout.isSoft(s) && !s.is(Blocks.WATER));
    }

    private static boolean fits(ServerLevel l, BlockPos p, int from, int to) {
        for (int y = from; y <= to; y++) if (!open(l, p.above(y))) return false;
        return true;
    }

    private static Direction benchAxis(int kind) {
        return kind == IslandData.Decor.BENCH_N || kind == IslandData.Decor.BENCH_S ? Direction.EAST : Direction.SOUTH;
    }

    private static boolean benchFits(ServerLevel l, BlockPos p, int kind) {
        Direction along = benchAxis(kind);
        for (int i = -1; i <= 2; i++) {
            BlockPos q = p.relative(along, i);
            if (!open(l, q) || !Palette.get().isGardenGround(l.getBlockState(q.below()))) return false;
        }
        return true;
    }

    /** Farola: base de muro de piedra, poste y farol arriba. */
    private static void lamp(ServerLevel l, BlockPos p, int post) {
        Palette pal = Palette.get();
        for (int y = 0; y <= post + 1; y++) if (!open(l, p.above(y))) return;
        BlockState base = pal.stoneWall.hasProperty(WallBlock.UP) ? pal.stoneWall.setValue(WallBlock.UP, true) : pal.stoneWall;
        set(l, p, base);
        for (int y = 1; y <= post; y++) set(l, p.above(y), pal.lampPost);
        set(l, p.above(post + 1), pal.lampLight);
    }

    static void buildDecor(ServerLevel l, IslandData.Decor d) {
        Palette pal = Palette.get();
        BlockPos p = d.pos();
        if (!pal.isGardenGround(l.getBlockState(p.below()))) return; // el suelo cambio: no se pone
        if (d.kind() == IslandData.Decor.LAMP) {
            lamp(l, p, 3);
            return;
        }
        Direction along = benchAxis(d.kind());
        Direction facing = switch (d.kind()) {
            case IslandData.Decor.BENCH_N -> Direction.NORTH;
            case IslandData.Decor.BENCH_S -> Direction.SOUTH;
            case IslandData.Decor.BENCH_E -> Direction.EAST;
            default -> Direction.WEST;
        };
        BlockState seat = pal.benchStair.hasProperty(StairBlock.FACING) ? pal.benchStair.setValue(StairBlock.FACING, facing) : pal.benchStair;
        BlockState arm = pal.stoneSlab.hasProperty(SlabBlock.TYPE) ? pal.stoneSlab.setValue(SlabBlock.TYPE, SlabType.BOTTOM) : pal.stoneSlab;
        set(l, p, seat);
        set(l, p.relative(along), seat);
        set(l, p.relative(along, -1), arm);
        set(l, p.relative(along, 2), arm);
    }

    static boolean isDecorBlock(BlockState s) {
        Palette pal = Palette.get();
        Block b = s.getBlock();
        return b == pal.lampPost.getBlock() || b == pal.lampLight.getBlock() || b == pal.benchStair.getBlock()
                || b == pal.stoneSlab.getBlock() || b == pal.stoneWall.getBlock();
    }

    static void clearDecor(ServerLevel l, IslandData.Decor d) {
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        BlockPos c = d.pos();
        for (int dx = -2; dx <= 2; dx++)
            for (int dz = -2; dz <= 2; dz++)
                for (int dy = 0; dy <= 6; dy++)
                    if (isDecorBlock(l.getBlockState(p.set(c.getX() + dx, c.getY() + dy, c.getZ() + dz)))) set(l, p, Blocks.AIR.defaultBlockState());
    }

    // ============================================================================================ arboles pequenos

    /**
     * Arboles pequenos y separados (los de BetterEnd son enormes): tronco de 4-6 con algo de inclinacion, copa
     * redondeada de radio 2-3 con la madera y las hojas de la zona y, en algunas zonas, flores o lianas colgando.
     */
    static void trees(ServerLevel l, IslandData d, RandomSource r) {
        Palette pal = Palette.get();
        List<BlockPos> placed = new ArrayList<>();
        for (int t = 0; t < 160 && placed.size() < 18; t++) {
            double a = r.nextDouble() * Math.PI * 2, rad = 30 + r.nextDouble() * 95;
            int x = Mth.floor(Math.cos(a) * rad), z = Mth.floor(Math.sin(a) * rad);
            if (blocked(l, d, x, z, 4)) continue;
            int g = gardenTop(l, x, z);
            if (g == Integer.MIN_VALUE) continue;
            BlockPos base = new BlockPos(x, g + 1, z);
            boolean far = true;
            for (BlockPos o : placed) if (o.distSqr(base) < 14 * 14) { far = false; break; }
            if (!far || !fits(l, base, 0, 8)) continue;
            tree(l, base, pal.zoneAt(x, z, r), r);
            placed.add(base);
        }
    }

    private static void tree(ServerLevel l, BlockPos base, Palette.Zone zone, RandomSource r) {
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        int h = 4 + r.nextInt(3);
        double lx = (r.nextDouble() - 0.5) * 0.5, lz = (r.nextDouble() - 0.5) * 0.5;
        double cx = base.getX(), cz = base.getZ();
        for (int y = 0; y < h; y++) {
            set(l, p.set(Mth.floor(cx + 0.5), base.getY() + y, Mth.floor(cz + 0.5)), zone.log());
            if (y >= 2) { cx += lx; cz += lz; }
        }
        int topX = Mth.floor(cx + 0.5), topY = base.getY() + h, topZ = Mth.floor(cz + 0.5);
        double rad = 2.2 + r.nextDouble() * 0.8;
        int ri = (int) Math.ceil(rad);
        for (int dx = -ri; dx <= ri; dx++) {
            for (int dy = -1; dy <= 2; dy++) {
                for (int dz = -ri; dz <= ri; dz++) {
                    double dd = dx * dx + (dy - 0.3) * (dy - 0.3) * 2.2 + dz * dz;
                    if (dd > rad * rad || (dd > (rad - 0.6) * (rad - 0.6) && r.nextInt(4) == 0)) continue;
                    if (l.getBlockState(p.set(topX + dx, topY + dy, topZ + dz)).isAir()) set(l, p, zone.leaves());
                }
            }
        }
        set(l, p.set(topX, topY - 1, topZ), zone.log());
        if (zone.hanging() == null) return;
        for (int k = 0; k < 6; k++) {
            int hx = topX + r.nextInt(2 * ri + 1) - ri, hz = topZ + r.nextInt(2 * ri + 1) - ri;
            int y = topY - 1;
            while (y > topY - 3 && !l.getBlockState(p.set(hx, y, hz)).isAir()) y--;
            if (!l.getBlockState(p.set(hx, y + 1, hz)).is(zone.leaves().getBlock())) continue;
            int len = 1 + r.nextInt(2);
            for (int i = 0; i < len; i++) {
                if (!l.getBlockState(p.set(hx, y - i, hz)).isAir()) break;
                set(l, p, withShape(zone.hanging(), i == len - 1 ? "bottom" : (i == 0 ? "top" : "middle")));
            }
        }
    }

    // ============================================================================================ cristales

    /** Grupos de cristales de colores que asoman del suelo como rocas (3-6 puntas inclinadas). */
    static void crystals(ServerLevel l, IslandData d, RandomSource r) {
        Palette pal = Palette.get();
        int made = 0;
        for (int t = 0; t < 120 && made < 14; t++) {
            double a = r.nextDouble() * Math.PI * 2, rad = 24 + r.nextDouble() * 100;
            int x = Mth.floor(Math.cos(a) * rad), z = Mth.floor(Math.sin(a) * rad);
            if (blocked(l, d, x, z, 3)) continue;
            int g = gardenTop(l, x, z);
            if (g == Integer.MIN_VALUE) continue;
            crystalCluster(l, new BlockPos(x, g, z), r, pal, 0.8 + r.nextDouble() * 0.6);
            made++;
        }
    }

    private static void crystalCluster(ServerLevel l, BlockPos c, RandomSource r, Palette pal, double size) {
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        int n = 3 + r.nextInt(4);
        for (int i = 0; i < n; i++) {
            double ox = c.getX() + (r.nextDouble() - 0.5) * 3, oz = c.getZ() + (r.nextDouble() - 0.5) * 3;
            double tx = (r.nextDouble() - 0.5) * 0.5, tz = (r.nextDouble() - 0.5) * 0.5;
            int len = (int) Math.round((2 + r.nextInt(5)) * size);
            for (int k = -2; k < len; k++) {
                int x = Mth.floor(ox + tx * Math.max(0, k)), z = Mth.floor(oz + tz * Math.max(0, k));
                set(l, p.set(x, c.getY() + k, z), pal.crystal);
                if (k < len / 2 && len > 3) {
                    set(l, p.set(x + 1, c.getY() + k, z), pal.crystal);
                }
            }
        }
        for (int i = 0; i < 4; i++) {
            int x = c.getX() + r.nextInt(7) - 3, z = c.getZ() + r.nextInt(7) - 3;
            int g = IslandLayout.topSolidY(l, x, z, c.getY() + 4);
            if (g != Integer.MIN_VALUE && open(l, p.set(x, g + 1, z))) set(l, p, pal.crystalSmall);
        }
    }

    // ============================================================================================ islotes flotantes

    /**
     * Islotes con pradera y cristales flotando lejos de la isla (radio 165-235), y cristales sueltos en el aire.
     * Siempre los mismos para un mundo (semilla fija): al reiniciar se reconstruyen en el mismo sitio.
     */
    static void islets(ServerLevel l) {
        Palette pal = Palette.get();
        RandomSource r = RandomSource.create(l.getSeed() ^ 0x15E7L);
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        for (int i = 0; i < 11; i++) {
            double a = (i + r.nextDouble() * 0.6) / 11 * Math.PI * 2, rad = 165 + r.nextDouble() * 70;
            int cx = Mth.floor(Math.cos(a) * rad), cz = Mth.floor(Math.sin(a) * rad);
            if (cx > 120 && Math.abs(cz) < 25) continue; // deja libre la vista de la llegada
            int cy = 72 + r.nextInt(46);
            l.getChunk(cx >> 4, cz >> 4);
            if (i % 3 == 2) {
                // cristal suelto en el aire
                crystalCluster(l, new BlockPos(cx, cy, cz), r, pal, 1.2);
                continue;
            }
            Palette.Zone zone = pal.zones[r.nextInt(pal.zones.length)];
            double rx = 3 + r.nextDouble() * 4, rz = 3 + r.nextDouble() * 4;
            int depth = 4 + r.nextInt(6);
            for (int dx = -8; dx <= 8; dx++) {
                for (int dz = -8; dz <= 8; dz++) {
                    double e = dx * dx / (rx * rx) + dz * dz / (rz * rz);
                    if (e > 1) continue;
                    int bottom = cy - (int) Math.round(depth * (1 - Math.sqrt(e))) - 1;
                    for (int y = bottom; y < cy; y++) set(l, p.set(cx + dx, y, cz + dz), Blocks.END_STONE.defaultBlockState());
                    set(l, p.set(cx + dx, cy, cz + dz), zone.ground());
                    if (r.nextInt(5) == 0) set(l, p.set(cx + dx, cy + 1, cz + dz), zone.plant(r));
                }
            }
            if (r.nextBoolean()) crystalCluster(l, new BlockPos(cx, cy, cz), r, pal, 0.8);
            else tree(l, new BlockPos(cx, cy + 1, cz), zone, r);
        }
    }

    // ============================================================================================ raices

    /** Raices colgando bajo el borde de la isla (radio 95-135) con la madera de las zonas. */
    static void roots(ServerLevel l, RandomSource r) {
        Palette pal = Palette.get();
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        for (int i = 0; i < 50; i++) {
            double a = r.nextDouble() * Math.PI * 2, rad = 95 + r.nextDouble() * 40;
            int x = Mth.floor(Math.cos(a) * rad), z = Mth.floor(Math.sin(a) * rad);
            int y = 1;
            while (y < 77 && l.getBlockState(p.set(x, y, z)).isAir()) y++;
            if (y >= 77 || !l.getBlockState(p).is(Blocks.END_STONE)) continue;
            BlockState log = pal.zoneAt(x, z, r).log();
            int len = 6 + r.nextInt(10), thick = 3 + r.nextInt(3);
            int cx = x, cy = y - 1, cz = z;
            for (int k = 0; k < len; k++) {
                if (!l.getBlockState(p.set(cx, cy, cz)).isAir()) break;
                set(l, p, log);
                if (k < thick) {
                    for (int[] o : new int[][]{{1, 0}, {0, 1}})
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

    /** Fauna del jardin: solo con BetterEnd, unas pocas libelulas y polillas de seda (nada de animales del overworld). */
    static void animals(ServerLevel l, IslandData d, RandomSource r) {
        if (!Palette.get().betterEnd) return;
        String[] order = {"dragonfly", "dragonfly", "dragonfly", "dragonfly", "silk_moth", "silk_moth", "silk_moth"};
        for (String id : order) {
            var type = BuiltInRegistries.ENTITY_TYPE.getOptional(net.minecraft.resources.ResourceLocation.fromNamespaceAndPath("betterend", id));
            if (type.isEmpty()) continue;
            for (int t = 0; t < 6; t++) {
                double a = r.nextDouble() * Math.PI * 2, rad = 16 + r.nextDouble() * 50;
                int x = Mth.floor(Math.cos(a) * rad), z = Mth.floor(Math.sin(a) * rad);
                if (blocked(l, d, x, z, 1)) continue;
                int g = gardenTop(l, x, z);
                if (g == Integer.MIN_VALUE) continue;
                if (!(type.get().create(l) instanceof Mob m)) break;
                spawn(l, m, x + 0.5, g + 2 + r.nextInt(3), z + 0.5);
                break;
            }
        }
    }

    /** Peces del End en los estanques (BetterEnd). */
    static void fish(ServerLevel l, IslandData d) {
        var type = BuiltInRegistries.ENTITY_TYPE.getOptional(net.minecraft.resources.ResourceLocation.fromNamespaceAndPath("betterend", "end_fish"));
        if (type.isEmpty() || d.water.length == 0) return;
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        for (int i = 0; i < 6; i++) {
            p.set(d.water[l.random.nextInt(d.water.length)]);
            if (!l.getBlockState(p).is(Blocks.WATER) || !(type.get().create(l) instanceof Mob m)) continue;
            spawn(l, m, p.getX() + 0.5, p.getY() + 0.2, p.getZ() + 0.5);
        }
    }

    private static void spawn(ServerLevel l, Mob m, double x, double y, double z) {
        m.moveTo(x, y, z, l.random.nextFloat() * 360f, 0f);
        m.finalizeSpawn(l, l.getCurrentDifficultyAt(m.blockPosition()), MobSpawnType.COMMAND, null);
        m.addTag(TAG_ANIMAL);
        m.setPersistenceRequired();
        l.addFreshEntity(m);
    }

    /** Plantas de las orillas y prados (usadas por Garden al poner el suelo). */
    static BlockState plantAt(int x, int z, RandomSource r) {
        BlockState s = Palette.get().zoneAt(x, z, r).plant(r);
        if (s.hasProperty(BlockStateProperties.FACING)) s = s.setValue(BlockStateProperties.FACING, Direction.UP);
        return s;
    }
}
