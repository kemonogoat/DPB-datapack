package dpb.island;

import dpb.core.Scores;
import it.unimi.dsi.fastutil.longs.LongArrayList;
import net.minecraft.core.BlockPos;
import net.minecraft.core.particles.BlockParticleOption;
import net.minecraft.core.particles.ParticleTypes;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.sounds.SoundEvents;
import net.minecraft.sounds.SoundSource;
import net.minecraft.tags.BlockTags;
import net.minecraft.tags.TagKey;
import net.minecraft.core.registries.Registries;
import net.minecraft.util.Mth;
import net.minecraft.util.RandomSource;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.entity.EntityType;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.level.block.Blocks;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.level.levelgen.Heightmap;
import net.minecraft.world.phys.AABB;
import net.minecraft.data.worldgen.features.TreeFeatures;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/**
 * ISLA JARDIN (antes dke:isl/* en comandos). La isla central cambia con la pelea:
 * <ul>
 *   <li>{@link Mode#GREEN}: el pasto, las flores y el glowstone se extienden desde el centro (0,5 bloques por tick) y al
 *       final vuelven camino, estanques, adornos, arboles, cristales, raices y animales.</li>
 *   <li>{@link Mode#BARREN}: Chaos Prison: todo vuelve a end stone desde el centro, con un terremoto.</li>
 *   <li>{@link Mode#RESET}: limpia toda la isla (troncos, hojas, agua, adornos) y empieza un GREEN como la primera vez.</li>
 * </ul>
 * Puntuaciones que lee el datapack: {@code $st dke.isl} (1 mientras trabaja), {@code $gr dke.isl} (1 = verde).
 */
public final class Garden {
    public enum Mode { GREEN, BARREN, RESET }

    private static final String OBJ = "dke.isl";
    private static final int CHUNK_R = 9;
    private static final int RESET_COLUMNS_PER_TICK = 900;
    private static final TagKey<Block> ISL_TALL = TagKey.create(Registries.BLOCK, net.minecraft.resources.ResourceLocation.fromNamespaceAndPath("dke", "isl_tall"));

    /** Columnas de la isla ordenadas por distancia al centro (dx, dz empaquetados) y su distancia. */
    private static final int[] COLS;
    private static final float[] DIST;

    static {
        int r = IslandLayout.GARDEN_RADIUS;
        List<int[]> l = new ArrayList<>();
        for (int dx = -r; dx <= r; dx++)
            for (int dz = -r; dz <= r; dz++)
                if (dx * dx + dz * dz <= r * r) l.add(new int[]{dx, dz});
        l.sort((a, b) -> Integer.compare(a[0] * a[0] + a[1] * a[1], b[0] * b[0] + b[1] * b[1]));
        COLS = new int[l.size()];
        DIST = new float[l.size()];
        for (int i = 0; i < l.size(); i++) {
            int[] c = l.get(i);
            COLS[i] = (c[0] << 16) | (c[1] & 0xFFFF);
            DIST[i] = (float) Math.sqrt(c[0] * c[0] + c[1] * c[1]);
        }
    }

    private static Job job;

    private Garden() {}

    // ============================================================================================ arranque

    public static void start(ServerLevel end, Mode mode, boolean first) {
        if (job != null) job.finishChunks(end);
        job = new Job(mode, first, end.getRandom());
        job.forceChunks(end, true);
        Scores.set(end.getServer(), "$st", OBJ, 1);
        IslandData d = IslandData.get(end);
        ArrivalPlatform.load(d);
        if (mode == Mode.BARREN) {
            for (IslandData.Decor dc : d.decor) GardenFeatures.clearDecor(end, dc);
            end.getServer().getPlayerList().getPlayers().stream().filter(p -> p.level() == end)
                    .forEach(p -> end.playSound(null, p.blockPosition(), dke("fx.earthquake"), SoundSource.HOSTILE, 1f, 1f));
        }
    }

    private static net.minecraft.sounds.SoundEvent dke(String id) {
        return net.minecraft.sounds.SoundEvent.createVariableRangeEvent(net.minecraft.resources.ResourceLocation.fromNamespaceAndPath("dke", id));
    }

    /** Llamado cada tick del servidor (seccion island, DragonPrimeBattle). */
    public static void tick(ServerLevel end) {
        if (job == null) return;
        if (job.tick(end)) {
            job.finishChunks(end);
            job = null;
            Scores.set(end.getServer(), "$st", OBJ, 0);
        }
    }

    // ============================================================================================ Set of Fools

    /** Empieza Set of Fools: los animales se van en una nube y el agua se vuelve cristal azul. */
    public static void setOfFools(ServerLevel end) {
        AABB box = new AABB(-160, 0, -160, 160, 256, 160);
        for (Entity e : end.getEntities((Entity) null, box, e -> e.getTags().contains(GardenFeatures.TAG_ANIMAL) || isIslandAnimal(e))) {
            end.sendParticles(ParticleTypes.POOF, e.getX(), e.getY() + 0.5, e.getZ(), 12, 0.3, 0.4, 0.3, 0.02);
            end.sendParticles(ParticleTypes.REVERSE_PORTAL, e.getX(), e.getY() + 0.5, e.getZ(), 15, 0.3, 0.4, 0.3, 0.3);
            e.discard();
        }
        IslandData d = IslandData.get(end);
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        BlockState glass = Blocks.BLUE_STAINED_GLASS.defaultBlockState();
        for (long k : d.water) {
            p.set(k);
            if (end.getBlockState(p.above()).is(Blocks.LILY_PAD)) end.setBlock(p.above(), Blocks.AIR.defaultBlockState(), 2);
            if (end.getBlockState(p).is(Blocks.WATER)) {
                end.setBlock(p, glass, 2);
                if (end.random.nextInt(5) < 2) end.sendParticles(new BlockParticleOption(ParticleTypes.BLOCK, glass), p.getX() + .5, p.getY() + 1.2, p.getZ() + .5, 6, 1, .2, 1, 0);
            }
        }
    }

    private static boolean isIslandAnimal(Entity e) {
        EntityType<?> t = e.getType();
        return (t == EntityType.COW || t == EntityType.PIG || t == EntityType.SHEEP || t == EntityType.RABBIT || t == EntityType.FROG
                || t == EntityType.CHICKEN || t == EntityType.TADPOLE) && Mth.square(e.getX()) + Mth.square(e.getZ()) < 160 * 160;
    }

    // ============================================================================================ trabajo por ticks

    private static final class Job {
        final Mode mode;
        final boolean first;
        final RandomSource rnd;
        int wait = 40;
        int idx = 0;
        float radius;
        int step = 0;
        final List<double[]> light = new ArrayList<>();
        LongArrayList water;

        Job(Mode mode, boolean first, RandomSource rnd) {
            this.mode = mode;
            this.first = first || mode == Mode.RESET;
            this.rnd = rnd;
            this.radius = mode == Mode.GREEN ? (float) IslandLayout.GARDEN_INNER : 4f;
            if (mode == Mode.RESET) terrain = new Terrain();
            for (int i = 0; i < 30; i++) {
                double a = rnd.nextDouble() * Math.PI * 2, r = 10 + rnd.nextDouble() * 115;
                light.add(new double[]{Math.cos(a) * r, Math.sin(a) * r});
            }
        }

        void forceChunks(ServerLevel l, boolean on) {
            for (int cx = -CHUNK_R; cx < CHUNK_R; cx++)
                for (int cz = -CHUNK_R; cz < CHUNK_R; cz++) l.setChunkForced(cx, cz, on);
        }

        void finishChunks(ServerLevel l) {
            forceChunks(l, false);
        }

        /** true = terminado. */
        boolean tick(ServerLevel l) {
            if (wait > 0) { wait--; return false; }
            if (idx < COLS.length) {
                if (effective() == Mode.RESET) {
                    int end = Math.min(COLS.length, idx + RESET_COLUMNS_PER_TICK);
                    for (; idx < end; idx++) column(l, idx);
                    if (idx >= COLS.length) resetNext(l);
                    return false;
                }
                radius += 0.5f;
                while (idx < COLS.length && DIST[idx] <= radius) column(l, idx++);
                return false;
            }
            return features(l);
        }

        private Mode current;
        /** Reinicio: 0 = limpiar y medir el suelo, 1 = dar forma al relieve. */
        private int resetStage;
        private Terrain terrain;

        /** Fin de una pasada del reinicio: medir -> planear -> relieve -> pilares y llegada -> pasto. */
        private void resetNext(ServerLevel l) {
            if (resetStage == 0) {
                terrain.plan(Pillars.spikes(l));
                resetStage = 1;
                idx = 0;
                return;
            }
            terrain = null;
            Pillars.placeAll(l, true);
            ArrivalPlatform.build(l);
            mode2Green();
        }

        private void mode2Green() {
            current = Mode.GREEN;
            idx = 0;
            radius = (float) IslandLayout.GARDEN_INNER;
            while (idx < COLS.length && DIST[idx] < IslandLayout.GARDEN_INNER) idx++;
        }

        Mode effective() {
            return current != null ? current : mode;
        }

        private void column(ServerLevel l, int i) {
            int x = COLS[i] >> 16, z = (short) COLS[i];
            switch (effective()) {
                case GREEN -> { if (DIST[i] >= IslandLayout.GARDEN_INNER) green(l, x, z); }
                case BARREN -> { if (DIST[i] > CenterSpike.RIM) strip(l, x, z, true); }
                case RESET -> {
                    if (resetStage == 0) { if (DIST[i] > CenterSpike.RIM) strip(l, x, z, false); terrain.survey(l, x, z); }
                    else terrain.apply(l, x, z);
                }
            }
        }

        // ---------------------------------------------------------------------------------------- columnas

        /** Pradera de la zona de la columna: su suelo, tierra debajo, plantas (20 %) y algun cristal o luz. */
        private void green(ServerLevel l, int x, int z) {
            int top = l.getHeight(Heightmap.Types.MOTION_BLOCKING_NO_LEAVES, x, z) - 1;
            BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos(x, top, z);
            if (!l.getBlockState(p).is(Blocks.END_STONE)) return;
            Palette pal = Palette.get();
            l.setBlock(p, pal.zoneAt(x, z, rnd).ground(), 2);
            for (int k = 1; k <= 2; k++) {
                p.setY(top - k);
                if (l.getBlockState(p).is(Blocks.END_STONE)) l.setBlock(p, Blocks.DIRT.defaultBlockState(), 2);
            }
            int roll = rnd.nextInt(1000);
            if ((roll < 22 && nearLight(x, z)) || roll < 2) {
                l.setBlock(p.setY(top), pal.betterEnd ? pal.crystal : Blocks.GLOWSTONE.defaultBlockState(), 2);
                return;
            }
            p.setY(top + 1);
            if (roll >= 100 && roll < 300 && l.getBlockState(p).isAir()) l.setBlock(p, GardenFeatures.plantAt(x, z, rnd), 2 | 16);
        }

        private boolean nearLight(int x, int z) {
            for (double[] c : light) if (Mth.square(c[0] - x) + Mth.square(c[1] - z) <= 169) return true;
            return false;
        }

        /**
         * Deja la columna como la isla del End de siempre: el suelo del jardin (musgos, tierra, caminos) pasa a end stone y
         * todo lo demas que puso el jardin (plantas, arboles, cristales, adornos, raices, agua) desaparece. No toca los
         * pilares, la escalera de llegada ni lo que haya bajo el suelo que no sea del jardin.
         */
        private void strip(ServerLevel l, int x, int z, boolean fx) {
            Palette pal = Palette.get();
            BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos(x, 0, z);
            int top = Math.min(140, l.getHeight(Heightmap.Types.WORLD_SURFACE, x, z));
            boolean inGround = false, changed = false;
            BlockState stone = Blocks.END_STONE.defaultBlockState(), air = Blocks.AIR.defaultBlockState();
            for (int y = top; y >= 0; y--) {
                p.setY(y);
                BlockState s = l.getBlockState(p);
                if (s.isAir()) { inGround = false; continue; }
                if (s.is(Blocks.END_STONE)) { inGround = true; continue; }
                if (Pillars.isPillarJunk(s) || s.is(Blocks.END_PORTAL) || s.is(Blocks.PURPUR_BLOCK)) { inGround = false; continue; }
                if (pal.isGardenGround(s) || s.is(pal.stoneBrick.getBlock()) || (s.is(Blocks.WATER) && s.getFluidState().isSource() && y >= 45)) {
                    l.setBlock(p, stone, 2 | 16);
                    inGround = true;
                    changed = true;
                } else {
                    l.setBlock(p, inGround ? stone : air, 2 | 16);
                }
            }
            if (fx && changed) {
                int k = rnd.nextInt(8);
                if (k == 0) l.sendParticles(new BlockParticleOption(ParticleTypes.BLOCK, Blocks.GRASS_BLOCK.defaultBlockState()), x + .5, top + .1, z + .5, 4, .3, .1, .3, 0);
                else if (k == 1) l.sendParticles(ParticleTypes.REVERSE_PORTAL, x + .5, top + .3, z + .5, 3, .2, .2, .2, .02);
            }
        }

        // ---------------------------------------------------------------------------------------- final

        /** Pasos del final, uno por tick para repartir el trabajo. true = terminado. */
        private boolean features(ServerLevel l) {
            IslandData d = IslandData.get(l);
            Mode m = effective();
            if (m == Mode.BARREN) {
                d.green = false;
                d.setDirty();
                Scores.set(l.getServer(), "$gr", OBJ, 0);
                return true;
            }
            switch (step++) {
                case 0 -> {
                    CenterSpike.border(l);
                    GardenFeatures.Path.build(l, rnd);
                }
                case 1 -> {
                    water = new LongArrayList();
                    GardenFeatures.pickPonds(l, d, rnd);
                    for (BlockPos c : d.ponds) GardenFeatures.buildPond(l, c, rnd, water, true);
                    d.water = water.toLongArray();
                }
                case 2 -> {
                    GardenFeatures.pickDecor(l, d, rnd, water);
                    for (IslandData.Decor dc : d.decor) GardenFeatures.buildDecor(l, dc);
                }
                case 3 -> GardenFeatures.trees(l, d, rnd);
                case 4 -> GardenFeatures.crystals(l, d, rnd);
                case 5 -> GardenFeatures.roots(l, rnd);
                case 6 -> { if (first) GardenFeatures.islets(l); }
                case 7 -> {
                    GardenFeatures.animals(l, d, rnd);
                    for (BlockPos c : d.ponds) GardenFeatures.frogs(l, c);
                }
                default -> {
                    d.green = true;
                    d.setDirty();
                    Scores.set(l.getServer(), "$gr", OBJ, 1);
                    return true;
                }
            }
            d.setDirty();
            return false;
        }
    }
}
