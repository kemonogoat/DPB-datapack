package dpb.island;

import net.minecraft.core.BlockPos;
import net.minecraft.core.Direction;
import net.minecraft.core.particles.ParticleTypes;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.sounds.SoundEvents;
import net.minecraft.sounds.SoundSource;
import net.minecraft.util.Mth;
import net.minecraft.util.RandomSource;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.level.block.Blocks;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.level.levelgen.XoroshiroRandomSource;
import net.minecraft.world.level.levelgen.feature.SpikeFeature.EndSpike;
import net.minecraft.world.level.levelgen.synth.SimplexNoise;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.List;

/**
 * Chaos Prison, el dragon se libera (dke:compat/phase_free -> /dpbhook island bloom): las torres de obsidiana se
 * corrompen, una por tick: vetas de obsidiana llorosa por toda la superficie, intrusiones y puntas del cristal de
 * colores de BetterEnd (aurora; amatista sin BetterEnd) que salen de la torre, y un campo de cristales como rocas
 * alrededor de la base (como los del jardin). {@link Pillars#clearAll} lo quita con los pilares.
 */
public final class TowerBloom {
    private static final int FLAGS = Block.UPDATE_CLIENTS | Block.UPDATE_KNOWN_SHAPE;
    /** Radio maximo de una torre de YUNG (estructura de 19x19: hasta 5 bloques de obsidiana desde el centro). */
    private static final int TOWER_R = 7;
    private static final ArrayDeque<EndSpike> QUEUE = new ArrayDeque<>();
    private static SimplexNoise veins;

    private TowerBloom() {}

    /** Bloques que pone la corrupcion (para limpiarlos con los pilares). */
    public static boolean isBloom(BlockState s) {
        Palette pal = Palette.get();
        return s.is(pal.crystal.getBlock()) || s.is(pal.crystalSmall.getBlock());
    }

    public static void start(ServerLevel end) {
        QUEUE.clear();
        QUEUE.addAll(Pillars.spikes(end));
        if (veins == null) veins = new SimplexNoise(new XoroshiroRandomSource(end.getSeed() ^ 0x5EEDL));
    }

    public static void cancel() {
        QUEUE.clear();
    }

    /** Cada tick (DragonPrimeBattle): una torre. */
    public static void tick(ServerLevel end) {
        EndSpike s = QUEUE.poll();
        if (s == null) return;
        end.getChunk(new BlockPos(s.getCenterX(), 0, s.getCenterZ()));
        RandomSource r = end.getRandom();
        int top = Pillars.crystalY(s) - 3;   // no tapar el cristal ni su base
        List<BlockPos> surface = veinsAndSurface(end, s, top);
        intrusions(end, s, surface, r);
        field(end, s, r);
        double cx = s.getCenterX() + .5, cz = s.getCenterZ() + .5;
        end.sendParticles(ParticleTypes.END_ROD, cx, Pillars.TOP_Y + 20, cz, 60, 3, 18, 3, .05);
        end.sendParticles(ParticleTypes.REVERSE_PORTAL, cx, Pillars.TOP_Y + 10, cz, 80, 6, 10, 6, .1);
        end.playSound(null, BlockPos.containing(cx, Pillars.TOP_Y + 4, cz), SoundEvents.AMETHYST_BLOCK_RESONATE, SoundSource.BLOCKS, 4f, .6f);
        end.playSound(null, BlockPos.containing(cx, Pillars.TOP_Y + 4, cz), SoundEvents.RESPAWN_ANCHOR_CHARGE, SoundSource.BLOCKS, 3f, .5f);
    }

    private static boolean tower(BlockState b) {
        return b.is(Blocks.OBSIDIAN) || b.is(Blocks.CRYING_OBSIDIAN);
    }

    /** Vetas de obsidiana llorosa (ruido en franjas finas) en cada bloque de la torre que da al aire; devuelve esa superficie. */
    private static List<BlockPos> veinsAndSurface(ServerLevel l, EndSpike s, int top) {
        List<BlockPos> out = new ArrayList<>();
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos(), q = new BlockPos.MutableBlockPos();
        BlockState crying = Blocks.CRYING_OBSIDIAN.defaultBlockState();
        for (int y = Pillars.TOP_Y + 1; y < top; y++) {
            for (int dx = -TOWER_R; dx <= TOWER_R; dx++) {
                for (int dz = -TOWER_R; dz <= TOWER_R; dz++) {
                    int x = s.getCenterX() + dx, z = s.getCenterZ() + dz;
                    if (!tower(l.getBlockState(p.set(x, y, z)))) continue;
                    boolean exposed = false;
                    for (Direction d : Direction.values()) if (l.getBlockState(q.setWithOffset(p, d)).isAir()) { exposed = true; break; }
                    if (!exposed) continue;
                    out.add(p.immutable());
                    // dos ruidos: donde cualquiera de los dos cruza el cero queda una veta (red de grietas que serpentea)
                    double a = veins.getValue(x * .16, y * .07, z * .16), b = veins.getValue(x * .09 + 50, y * .13, z * .09);
                    if (Math.abs(a) < .11 || Math.abs(b) < .07) l.setBlock(p, crying, FLAGS);
                }
            }
        }
        return out;
    }

    /** Intrusiones de cristal a ras de la torre y puntas que salen de ella hacia fuera y algo hacia arriba. */
    private static void intrusions(ServerLevel l, EndSpike s, List<BlockPos> surface, RandomSource r) {
        if (surface.isEmpty()) return;
        BlockState c = Palette.get().crystal;
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        int n = 10 + r.nextInt(7);
        for (int i = 0; i < n; i++) {
            BlockPos o = surface.get(r.nextInt(surface.size()));
            if (o.getY() < Pillars.TOP_Y + 3) continue;
            double nx = o.getX() - s.getCenterX(), nz = o.getZ() - s.getCenterZ(), len = Math.sqrt(nx * nx + nz * nz);
            if (len < .5) continue;
            nx /= len;
            nz /= len;
            // incrustado: la veta de cristal entra en la torre
            for (int k = 0; k < 2; k++) {
                int x = Mth.floor(o.getX() - nx * k + .5), z = Mth.floor(o.getZ() - nz * k + .5);
                for (int dy = 0; dy < 2 + r.nextInt(2); dy++) if (tower(l.getBlockState(p.set(x, o.getY() + dy, z)))) l.setBlock(p, c, FLAGS);
            }
            if (r.nextInt(3) == 0) continue;   // un tercio queda solo incrustado
            // protuberancia: punta inclinada hacia fuera, gruesa en la base
            double up = .35 + r.nextDouble() * .6;
            int lenP = 2 + r.nextInt(4);
            for (int k = 1; k <= lenP; k++) {
                double fx = o.getX() + .5 + nx * k, fy = o.getY() + .5 + up * k, fz = o.getZ() + .5 + nz * k;
                setIfAir(l, p.set(Mth.floor(fx), Mth.floor(fy), Mth.floor(fz)), c);
                if (k <= lenP / 2) {
                    setIfAir(l, p.set(Mth.floor(fx), Mth.floor(fy) - 1, Mth.floor(fz)), c);
                    setIfAir(l, p.set(Mth.floor(fx - nz), Mth.floor(fy), Mth.floor(fz + nx)), c);
                }
            }
        }
    }

    /** Campo de cristales como rocas alrededor de la base (radio 8-22), con esquirlas sueltas. */
    private static void field(ServerLevel l, EndSpike s, RandomSource r) {
        Palette pal = Palette.get();
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        int made = 0;
        for (int t = 0; t < 40 && made < 6 + r.nextInt(4); t++) {
            double a = r.nextDouble() * Math.PI * 2, d = 8 + r.nextDouble() * 14;
            int x = s.getCenterX() + Mth.floor(Math.cos(a) * d), z = s.getCenterZ() + Mth.floor(Math.sin(a) * d);
            if (!onIsland(x, z)) continue;
            int g = ground(l, x, z);
            if (g == Integer.MIN_VALUE) continue;
            GardenFeatures.crystalCluster(l, new BlockPos(x, g, z), r, pal, .6 + r.nextDouble() * .7 + (d < 13 ? .3 : 0));
            made++;
        }
        for (int i = 0; i < 14; i++) {
            double a = r.nextDouble() * Math.PI * 2, d = 7 + r.nextDouble() * 18;
            int x = s.getCenterX() + Mth.floor(Math.cos(a) * d), z = s.getCenterZ() + Mth.floor(Math.sin(a) * d);
            if (!onIsland(x, z)) continue;
            int g = ground(l, x, z);
            if (g != Integer.MIN_VALUE) setIfAir(l, p.set(x, g + 1, z), pal.crystalSmall);
        }
    }

    /** Fuera del portal central y de la escalera de llegada. */
    private static boolean onIsland(int x, int z) {
        if (x * x + z * z < Mth.square(CenterSpike.RIM + 4)) return false;
        return !(x > ArrivalPlatform.stairEndX() - 4 && Math.abs(z) < 7);
    }

    /** Suelo de la isla bajo (x,z) cerca de la base de la torre, o MIN_VALUE si no hay o esta lejos de esa altura. */
    private static int ground(ServerLevel l, int x, int z) {
        int g = IslandLayout.topSolidY(l, x, z, Pillars.TOP_Y + 20);
        if (g == Integer.MIN_VALUE || Math.abs(g - Pillars.TOP_Y) > 10) return Integer.MIN_VALUE;
        BlockState b = l.getBlockState(new BlockPos(x, g, z));
        return tower(b) || isBloom(b) ? Integer.MIN_VALUE : g;
    }

    private static void setIfAir(ServerLevel l, BlockPos p, BlockState s) {
        if (IslandLayout.isSoft(l.getBlockState(p))) l.setBlock(p, s, FLAGS);
    }
}
