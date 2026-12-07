package dpb.island;

import dpb.block.DpbBlocks;
import dpb.core.Scores;
import it.unimi.dsi.fastutil.longs.Long2IntOpenHashMap;
import it.unimi.dsi.fastutil.longs.LongArrayList;
import net.minecraft.core.BlockPos;
import net.minecraft.core.particles.BlockParticleOption;
import net.minecraft.core.particles.ParticleTypes;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.sounds.SoundSource;
import net.minecraft.util.Mth;
import net.minecraft.util.RandomSource;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.entity.EntityType;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.level.block.Blocks;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.level.levelgen.Heightmap;
import net.minecraft.world.level.levelgen.synth.SimplexNoise;
import net.minecraft.world.level.levelgen.LegacyRandomSource;
import net.minecraft.world.phys.AABB;

import java.util.ArrayList;
import java.util.List;

/**
 * ISLA JARDIN (antes dke:isl/* en comandos). La isla central cambia con la pelea:
 * <ul>
 *   <li>{@link Mode#GREEN}: el pasto, las flores y el glowstone se extienden desde el centro (0,5 bloques por tick) y al
 *       final vuelven camino, estanques, adornos, arboles, cristales, raices y animales.</li>
 *   <li>{@link Mode#DAMAGE}: cada oleada de la raid deja el jardin mas destrozado (nivel 1..7): manchas quemadas que
 *       crecen, zonas arrasadas a end stone, grietas finas y, desde el nivel 4, lava morada dentro de ellas.</li>
 *   <li>{@link Mode#BARREN}: Chaos Prison: todo vuelve a end stone desde el centro (grietas cerradas), con un terremoto.</li>
 *   <li>{@link Mode#RESET}: limpia toda la isla (troncos, hojas, agua, adornos) y empieza un GREEN como la primera vez.</li>
 * </ul>
 * Puntuaciones que lee el datapack: {@code $st dke.isl} (1 mientras trabaja), {@code $gr dke.isl} (1 = verde).
 */
public final class Garden {
    public enum Mode { GREEN, BARREN, RESET, DAMAGE, INFECT }
    /** infeccion de obsidiana (dragon liberado en Chaos Prison): radio que alcanza y avance por tick */
    private static final float INFECT_R = 80f, INFECT_SPEED = 0.3f;

    private static final String OBJ = "dke.isl";
    private static final int CHUNK_R = 9;
    private static final int RESET_COLUMNS_PER_TICK = 900;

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
        start(end, mode, first, 0);
    }

    /** Deterioro de la raid: nivel 1..7 (la oleada que empieza - 1; 7 = raid superada). */
    public static void damage(ServerLevel end, int level) {
        start(end, Mode.DAMAGE, false, Mth.clamp(level, 1, 7));
    }

    private static void start(ServerLevel end, Mode mode, boolean first, int level) {
        if (job != null) job.finishChunks(end);
        job = new Job(mode, first, end.getRandom(), level);
        job.forceChunks(end, true);
        Scores.set(end.getServer(), "$st", OBJ, 1);
        IslandData d = IslandData.get(end);
        ArrivalPlatform.load(d);
        if (mode == Mode.BARREN) for (IslandData.Decor dc : d.decor) GardenFeatures.clearDecor(end, dc);
        if (mode == Mode.BARREN || (mode == Mode.DAMAGE && level >= 3)) {
            float vol = mode == Mode.BARREN ? 1f : 0.35f + level * 0.08f;
            end.getServer().getPlayerList().getPlayers().stream().filter(p -> p.level() == end)
                    .forEach(p -> end.playSound(null, p.blockPosition(), dke("fx.earthquake"), SoundSource.HOSTILE, vol, 1.1f));
            // la pantalla tiembla despacio mientras suena el terremoto
            net.neoforged.neoforge.network.PacketDistributor.sendToPlayersInDimension(end, new dpb.vfx.VfxPayload(dpb.vfx.VfxPayload.SHAKE, 0, 0, 0, 0, 0, 0, 0, 0,
                    mode == Mode.BARREN ? 1.0f : 0.5f + level * 0.1f, 120, 2, 0));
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

        final int level;
        SimplexNoise ruin;

        Job(Mode mode, boolean first, RandomSource rnd, int level) {
            this.mode = mode;
            this.level = level;
            if (mode == Mode.DAMAGE) wait = 0;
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
            if (mode == Mode.INFECT && ruin == null) ruin = new SimplexNoise(new LegacyRandomSource(l.getSeed() ^ 0x0B5D1AL));
            if (mode == Mode.DAMAGE && ruin == null) {
                ruin = new SimplexNoise(new LegacyRandomSource(l.getSeed() ^ 0xD4A6EL));
                cracks = IslandData.get(l).cracks;
            }
            if ((mode == Mode.BARREN || mode == Mode.RESET) && cracks == null) cracks = IslandData.get(l).cracks;
            if (idx < COLS.length) {
                if (effective() == Mode.RESET) {
                    int end = Math.min(COLS.length, idx + RESET_COLUMNS_PER_TICK);
                    for (; idx < end; idx++) column(l, idx);
                    if (idx >= COLS.length) resetNext(l);
                    return false;
                }
                if (mode == Mode.INFECT && radius > INFECT_R) return true;
                radius += effective() == Mode.DAMAGE ? 3f : mode == Mode.INFECT ? INFECT_SPEED : 0.5f;
                while (idx < COLS.length && DIST[idx] <= radius) column(l, idx++);
                return false;
            }
            return features(l);
        }

        private Mode current;
        private Long2IntOpenHashMap cracks;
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
            cracks.clear();
            IslandData.get(l).setDirty();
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
                case DAMAGE -> { if (DIST[i] > CenterSpike.RIM + 1) ruin(l, x, z); }
                case INFECT -> { if (DIST[i] > CenterSpike.RIM + 1) infect(l, x, z, DIST[i]); }
                case RESET -> {
                    if (resetStage == 0) { if (DIST[i] > CenterSpike.RIM) strip(l, x, z, false); terrain.survey(l, x, z); }
                    else terrain.apply(l, x, z);
                }
            }
        }

        // ---------------------------------------------------------------------------------------- columnas

        /**
         * Infeccion: el suelo de end stone pasa a obsidiana / obsidiana llorosa con un degradado suave (casi todo obsidiana en el
         * centro, salpicado y luego nada hacia INFECT_R, con ruido para que el borde no sea un circulo). Lo deshacen BARREN/RESET
         * (strip) y GREEN.
         */
        private void infect(ServerLevel l, int x, int z, float dist) {
            if (nearPillar(l, x, z)) return;
            int top = l.getHeight(Heightmap.Types.MOTION_BLOCKING_NO_LEAVES, x, z) - 1;
            BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos(x, top, z);
            while (top > 40 && (l.getBlockState(p).isAir() || l.getBlockState(p).getBlock() instanceof net.minecraft.world.level.block.BaseFireBlock)) p.setY(--top);
            if (!l.getBlockState(p).is(Blocks.END_STONE)) return;
            double g = dist / INFECT_R + ruin.getValue(x * 0.07, z * 0.07) * 0.2;
            double e = Mth.clamp((g - 0.2) / 0.75, 0, 1), chance = 1 - e * e * (3 - 2 * e);
            for (int k = 0; k < 2; k++, p.setY(p.getY() - 1)) {
                if (rnd.nextDouble() >= chance * (k == 0 ? 1 : 0.6) || !l.getBlockState(p).is(Blocks.END_STONE)) break;
                l.setBlock(p, (rnd.nextDouble() < 0.12 + chance * 0.22 ? Blocks.CRYING_OBSIDIAN : Blocks.OBSIDIAN).defaultBlockState(), 2 | 16);
                if (k == 0 && rnd.nextInt(10) == 0)
                    l.sendParticles(ParticleTypes.REVERSE_PORTAL, x + .5, p.getY() + 1.1, z + .5, 3, .3, .1, .3, .02);
            }
        }

        private static boolean nearPillar(ServerLevel l, int x, int z) {
            for (var sp : Pillars.spikes(l))
                if (Mth.square(x - sp.getCenterX()) + Mth.square(z - sp.getCenterZ()) < Mth.square(IslandLayout.PILLAR_FOOTPRINT + 2)) return true;
            return false;
        }

        /** Pradera de la zona de la columna: su suelo, tierra debajo, plantas (20 %) y algun cristal o luz. */
        private void green(ServerLevel l, int x, int z) {
            int top = l.getHeight(Heightmap.Types.MOTION_BLOCKING_NO_LEAVES, x, z) - 1;
            BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos(x, top, z);
            // bajo la escalera de llegada el jardin sigue: se baja por la escalera y el aire hasta el suelo
            while (top > 40 && (ArrivalPlatform.isStair(l.getBlockState(p)) || l.getBlockState(p).isAir())) p.setY(--top);
            // suelo infectado (Chaos Prison): vuelve a end stone antes del pasto
            for (int k = 0; k < 2 && top < 100 && !nearPillar(l, x, z); k++) {
                BlockState c = l.getBlockState(p.setY(top - k));
                if (c.is(Blocks.OBSIDIAN) || c.is(Blocks.CRYING_OBSIDIAN)) l.setBlock(p, Blocks.END_STONE.defaultBlockState(), 2 | 16);
            }
            p.setY(top);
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
            if (roll >= 100 && roll < 300 && l.getBlockState(p).isAir()) {
                BlockState pl = GardenFeatures.plantAt(x, z, rnd);
                if (pl.canSurvive(l, p)) l.setBlock(p, pl, 2 | 16);
            }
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
            BlockState stone = Blocks.END_STONE.defaultBlockState(), air = Blocks.AIR.defaultBlockState();
            long col = BlockPos.asLong(x, 0, z);
            if (cracks.containsKey(col)) {
                int g0 = cracks.get(col);
                if (g0 < 0) {   // borde de obsidiana
                    for (int y = -g0 - 1; y <= -g0; y++) {
                        BlockState c = l.getBlockState(p.setY(y));
                        if (c.is(Blocks.OBSIDIAN) || c.is(Blocks.CRYING_OBSIDIAN)) l.setBlock(p, stone, 2 | 16);
                    }
                } else {
                    for (int y = g0 - CRACK_MAX_DEPTH; y <= g0; y++) {
                        BlockState c = l.getBlockState(p.setY(y));
                        if (c.isAir() || c.is(DpbBlocks.PURPLE_LAVA.get()) || IslandLayout.isSoft(c)) l.setBlock(p, stone, 2 | 16);
                    }
                }
            }
            int top = Math.min(140, l.getHeight(Heightmap.Types.WORLD_SURFACE, x, z));
            boolean inGround = false, changed = false;
            boolean pillar = nearPillar(l, x, z);
            for (int y = top; y >= 0; y--) {
                p.setY(y);
                BlockState s = l.getBlockState(p);
                if (s.isAir()) { inGround = false; continue; }
                if (s.is(Blocks.END_STONE)) { inGround = true; continue; }
                // obsidiana suelta en el suelo (bordes de grietas que perdieron su registro, fuego que se quedo): fuera
                if (!pillar && y < 100 && (s.is(Blocks.OBSIDIAN) || s.is(Blocks.CRYING_OBSIDIAN) || s.getBlock() instanceof net.minecraft.world.level.block.BaseFireBlock)) {
                    l.setBlock(p, inGround || s.getBlock() instanceof net.minecraft.world.level.block.BaseFireBlock ? (inGround ? stone : air) : stone, 2 | 16);
                    if (!(s.getBlock() instanceof net.minecraft.world.level.block.BaseFireBlock)) inGround = true;
                    changed = true;
                    continue;
                }
                if (Pillars.isPillarJunk(s) || s.is(Blocks.END_PORTAL) || s.is(Blocks.PURPUR_BLOCK)) { inGround = false; continue; }
                if (pal.isGardenGround(s) || s.is(pal.stoneBrick.getBlock()) || s.is(DpbBlocks.PURPLE_LAVA.get())
                        || ((s.is(Blocks.WATER) || s.is(Blocks.BLUE_STAINED_GLASS)) && y >= 45)) {
                    l.setBlock(p, stone, 2 | 16);
                    inGround = true;
                    changed = true;
                } else {
                    l.setBlock(p, inGround ? stone : air, 2 | 16);
                }
            }
            if (fx) fillPit(l, x, z);
            if (fx && changed) {
                int k = rnd.nextInt(8);
                if (k == 0) l.sendParticles(new BlockParticleOption(ParticleTypes.BLOCK, Blocks.GRASS_BLOCK.defaultBlockState()), x + .5, top + .1, z + .5, 4, .3, .1, .3, 0);
                else if (k == 1) l.sendParticles(ParticleTypes.REVERSE_PORTAL, x + .5, top + .3, z + .5, 3, .2, .2, .2, .02);
            }
        }

        /**
         * Chaos Prison: rellena de end stone los hoyos sueltos de la arena (explosiones, estanques, columnas que quedaron
         * bajas): si el suelo esta por debajo de la mediana de 8 puntos a 2 bloques, sube hasta ella.
         */
        private void fillPit(ServerLevel l, int x, int z) {
            if (x * x + z * z > Mth.square(IslandLayout.GARDEN_RADIUS - 2)) return;
            for (var sp : Pillars.spikes(l))
                if (Mth.square(x - sp.getCenterX()) + Mth.square(z - sp.getCenterZ()) < Mth.square(IslandLayout.PILLAR_FOOTPRINT + 3)) return;
            if (x > ArrivalPlatform.stairEndX() - 4 && Math.abs(z) < 7) return;
            int g = IslandLayout.groundY(l, x, z, 140);
            if (g == Integer.MIN_VALUE) return;
            int[] h = new int[8];
            int n = 0;
            for (int k = 0; k < 8; k++) {
                int gx = x + (int) Math.round(Math.cos(k * Math.PI / 4) * 2), gz = z + (int) Math.round(Math.sin(k * Math.PI / 4) * 2);
                int v = IslandLayout.groundY(l, gx, gz, 140);
                if (v != Integer.MIN_VALUE) h[n++] = v;
            }
            if (n < 6) return;
            java.util.Arrays.sort(h, 0, n);
            int med = h[n / 2];
            if (g >= med) return;
            BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos(x, 0, z);
            BlockState stone = Blocks.END_STONE.defaultBlockState();
            for (int y = g + 1; y <= med; y++) {
                BlockState c = l.getBlockState(p.setY(y));
                if (c.isAir() || IslandLayout.isSoft(c)) l.setBlock(p, stone, 2 | 16);
            }
        }

        /** Fraccion del jardin destrozada en cada nivel (oleada 2..7 y victoria): crece igual de oleada en oleada. */
        private static final double[] RUINED = {0, 0.10, 0.22, 0.34, 0.47, 0.60, 0.74, 0.93};
        private double thr = Double.NaN;

        /** Umbral de ruinValue que deja destrozada la fraccion RUINED[level] del jardin (cuantil de una muestra fija). */
        private double threshold() {
            if (Double.isNaN(thr)) {
                RandomSource r = RandomSource.create(0x5EEDL);
                double[] v = new double[1500];
                for (int i = 0; i < v.length; i++) {
                    double a = r.nextDouble() * Math.PI * 2, rad = Math.sqrt(r.nextDouble()) * IslandLayout.GARDEN_RADIUS;
                    v[i] = ruinValue(Mth.floor(Math.cos(a) * rad), Mth.floor(Math.sin(a) * rad));
                }
                java.util.Arrays.sort(v);
                double f = RUINED[level];
                thr = f >= 0.999 ? 2 : v[(int) (f * (v.length - 1))] + 0.13 * f;
            }
            return thr;
        }

        /** 0..1 fijo por mundo: lo bajo se destroza antes; asi el dano crece en manchas de una oleada a otra. */
        private double ruinValue(int x, int z) {
            return 0.5 + 0.5 * (0.75 * ruin.getValue(x / 42.0, z / 42.0) + 0.25 * ruin.getValue(x / 9.0 + 50, z / 9.0));
        }

        /**
         * Una columna del jardin en la raid. Por debajo del umbral del nivel queda arrasada (todo lo de encima fuera, el
         * suelo a end stone con algo de tierra gruesa); en la franja del borde solo quemada (plantas y hojas que caen,
         * tierra gruesa). Nunca toca pilares, escalera, portal ni grietas.
         */
        private void ruin(ServerLevel l, int x, int z) {
            if (cracks.containsKey(BlockPos.asLong(x, 0, z))) return;
            double v = ruinValue(x, z), t = threshold();
            if (v >= t) return;
            boolean razed = v < t - 0.13;
            Palette pal = Palette.get();
            BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos(x, 0, z);
            int top = Math.min(140, l.getHeight(Heightmap.Types.WORLD_SURFACE, x, z));
            BlockState air = Blocks.AIR.defaultBlockState();
            boolean changed = false;
            for (int y = top; y > 20; y--) {
                p.setY(y);
                BlockState s = l.getBlockState(p);
                if (s.isAir()) continue;
                if (Pillars.isPillarJunk(s) || s.is(Blocks.END_PORTAL) || s.is(Blocks.PURPUR_BLOCK) || s.is(DpbBlocks.PURPLE_LAVA.get())) return;
                if (s.is(Blocks.END_STONE)) break;
                if (pal.isGardenGround(s) || s.is(Blocks.BLUE_STAINED_GLASS)) {
                    BlockState g = s;
                    if (razed) g = rnd.nextInt(7) == 0 ? Blocks.COARSE_DIRT.defaultBlockState() : Blocks.END_STONE.defaultBlockState();
                    else if (!s.is(Blocks.COARSE_DIRT) && rnd.nextInt(3) == 0) g = rnd.nextInt(4) == 0 ? Blocks.ROOTED_DIRT.defaultBlockState() : Blocks.COARSE_DIRT.defaultBlockState();
                    if (g != s) { l.setBlock(p, g, 2 | 16); changed = true; }
                    break;
                }
                if (razed) { l.setBlock(p, air, 2 | 16); changed = true; continue; }
                boolean plant = IslandLayout.isSoft(s) && !s.is(Blocks.WATER) && !s.is(net.minecraft.tags.BlockTags.LEAVES);
                if (plant && rnd.nextInt(3) != 0) {
                    BlockState below = l.getBlockState(p.below());
                    l.setBlock(p, rnd.nextInt(3) == 0 && below.isSolid() ? Blocks.DEAD_BUSH.defaultBlockState() : air, 2 | 16);
                    changed = true;
                } else if (s.is(net.minecraft.tags.BlockTags.LEAVES) && rnd.nextInt(5) < 2) {
                    l.setBlock(p, air, 2 | 16);
                    changed = true;
                }
            }
            if (!changed) return;
            int k = rnd.nextInt(razed ? 30 : 60);
            if (k == 0) l.sendParticles(ParticleTypes.LARGE_SMOKE, x + .5, top + .5, z + .5, 3, .3, .3, .3, .01);
            else if (k == 1) l.sendParticles(ParticleTypes.FLAME, x + .5, top + .3, z + .5, 4, .3, .2, .3, .01);
        }

        // ---------------------------------------------------------------------------------------- grietas (valles)

        private static final int CRACK_MAX_DEPTH = 8, CRACK_PATHS = 6;
        private int crackPath;

        /**
         * Grietas de la raid: CRACK_PATHS valles fijos por mundo que salen de la fuente del centro hacia fuera. En cada
         * oleada llegan mas lejos y son mas anchos y hondos; el perfil es un valle (hondo en el eje, sube hacia los bordes),
         * con lava morada en el fondo y bordes de obsidiana y obsidiana llorosa. Un valle por tick.
         * @return true = terminado
         */
        private boolean cracks(ServerLevel l) {
            if (crackPath >= CRACK_PATHS) {
                IslandData.get(l).setDirty();
                return true;
            }
            valley(l, crackPath++);
            return false;
        }

        private void valley(ServerLevel l, int idx) {
            RandomSource r = RandomSource.create(l.getSeed() ^ (0xC4AC4L + idx * 7919L));
            List<net.minecraft.world.level.levelgen.feature.SpikeFeature.EndSpike> spikes = Pillars.spikes(l);
            double start = CenterSpike.RIM + 2, full = IslandLayout.GARDEN_RADIUS - 8 - start;
            double reach = full * Math.min(1, (level + 0.5) / 7.0);
            double h = (idx + r.nextDouble() * 0.5) * Math.PI * 2 / CRACK_PATHS, turn = 0;
            double x = Math.cos(h) * start, z = Math.sin(h) * start;
            // columna -> {hondo, lava(1/0)} del valle entero, luego se cava
            it.unimi.dsi.fastutil.longs.Long2IntOpenHashMap want = new it.unimi.dsi.fastutil.longs.Long2IntOpenHashMap();
            for (double s = 0; s < reach; s += 0.5) {
                turn = Mth.clamp(turn + (r.nextDouble() - 0.5) * 0.05, -0.04, 0.04);   // curvas suaves, mismas en cada oleada
                h += turn;
                x += Math.cos(h) * 0.5;
                z += Math.sin(h) * 0.5;
                double f = s / full, tip = Mth.clamp((reach - s) / 8.0, 0.25, 1);
                double hw = (1.0 + level * 0.45) * (1 - 0.45 * f) * tip;          // media anchura
                double dep = Math.min(CRACK_MAX_DEPTH - 1, (2.5 + level * 0.65) * (1 - 0.35 * f) * tip);
                int ri = (int) Math.ceil(hw);
                for (int dx = -ri; dx <= ri; dx++) {
                    for (int dz = -ri; dz <= ri; dz++) {
                        int bx = Mth.floor(x) + dx, bz = Mth.floor(z) + dz;
                        double d = Math.sqrt(Mth.square(bx + 0.5 - x) + Mth.square(bz + 0.5 - z));
                        if (d > hw) continue;
                        int dd = (int) Math.max(1, Math.round(dep * Math.pow(1 - d / (hw + 0.5), 0.8)));
                        int lava = d < 0.9 && level >= 2 ? 1 : 0;
                        long col = BlockPos.asLong(bx, 0, bz);
                        int old = want.getOrDefault(col, 0);
                        if ((dd << 1 | lava) > old) want.put(col, dd << 1 | lava);
                    }
                }
            }
            for (it.unimi.dsi.fastutil.longs.Long2IntMap.Entry e : want.long2IntEntrySet()) {
                int bx = BlockPos.getX(e.getLongKey()), bz = BlockPos.getZ(e.getLongKey());
                if (crackable(spikes, bx, bz)) carve(l, bx, bz, e.getIntValue() >> 1, (e.getIntValue() & 1) == 1);
            }
            // bordes: columnas sin cavar junto a una cavada
            BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
            for (long col : want.keySet()) {
                int bx = BlockPos.getX(col), bz = BlockPos.getZ(col);
                for (int[] o : new int[][]{{1, 0}, {-1, 0}, {0, 1}, {0, -1}}) {
                    long nc = BlockPos.asLong(bx + o[0], 0, bz + o[1]);
                    if (want.containsKey(nc) || cracks.containsKey(nc) || !crackable(spikes, bx + o[0], bz + o[1])) continue;
                    int ng = IslandLayout.groundY(l, bx + o[0], bz + o[1], 140);
                    if (ng == Integer.MIN_VALUE || ng < 30) continue;
                    for (int y = ng - 1; y <= ng; y++) {
                        BlockState st = l.getBlockState(p.set(bx + o[0], y, bz + o[1]));
                        if (st.isAir() || IslandLayout.isSoft(st) || Pillars.isPillarJunk(st)) continue;
                        l.setBlock(p, (r.nextInt(10) < 3 ? Blocks.CRYING_OBSIDIAN : Blocks.OBSIDIAN).defaultBlockState(), 2);
                    }
                    BlockState above = l.getBlockState(p.set(bx + o[0], ng + 1, bz + o[1]));
                    if (!above.isAir() && IslandLayout.isSoft(above)) l.setBlock(p, Blocks.AIR.defaultBlockState(), 2);
                    cracks.put(nc, -ng);
                }
            }
        }

        /** Cava una columna del valle hasta "depth" bajo su suelo original (guardado la primera vez) con lava al fondo si toca. */
        private void carve(ServerLevel l, int bx, int bz, int depth, boolean lava) {
            long col = BlockPos.asLong(bx, 0, bz);
            int g0;
            if (cracks.containsKey(col)) {
                int v = cracks.get(col);
                g0 = v >= 0 ? v : -v;
            } else {
                g0 = IslandLayout.groundY(l, bx, bz, 140);
                if (g0 == Integer.MIN_VALUE || g0 < 30) return;
            }
            BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
            BlockState air = Blocks.AIR.defaultBlockState();
            for (int y = g0 + 1; y <= g0 + 3; y++) {
                BlockState st = l.getBlockState(p.set(bx, y, bz));
                if (!st.isAir() && IslandLayout.isSoft(st)) l.setBlock(p, air, 2);
            }
            int floor = g0 - depth;
            for (int y = floor + 1; y <= g0; y++) {
                BlockState st = l.getBlockState(p.set(bx, y, bz));
                if (!st.isAir() && !st.is(DpbBlocks.PURPLE_LAVA.get())) l.setBlock(p, air, 2);
            }
            if (lava) l.setBlock(p.set(bx, floor + 1, bz), DpbBlocks.PURPLE_LAVA.get().defaultBlockState(), 2);
            BlockState fl = l.getBlockState(p.set(bx, floor, bz));
            if (fl.isAir() || IslandLayout.isSoft(fl)) l.setBlock(p, Blocks.END_STONE.defaultBlockState(), 2);
            cracks.put(col, g0);
            if (rnd.nextInt(30) == 0) l.sendParticles(ParticleTypes.LARGE_SMOKE, bx + .5, g0 + .5, bz + .5, 3, .3, .3, .3, .02);
        }

        private boolean crackable(List<net.minecraft.world.level.levelgen.feature.SpikeFeature.EndSpike> spikes, int bx, int bz) {
            double r = Math.sqrt(bx * bx + bz * bz);
            if (r < CenterSpike.RIM + 1.5 || r > IslandLayout.GARDEN_RADIUS - 6) return false;
            if (bx > ArrivalPlatform.stairEndX() - 4 && Math.abs(bz) < 7) return false;
            for (var s : spikes) if (Mth.square(bx - s.getCenterX()) + Mth.square(bz - s.getCenterZ()) < Mth.square(IslandLayout.PILLAR_FOOTPRINT + 2)) return false;
            return true;
        }

        // ---------------------------------------------------------------------------------------- final

        /** Pasos del final, uno por tick para repartir el trabajo. true = terminado. */
        private boolean features(ServerLevel l) {
            IslandData d = IslandData.get(l);
            Mode m = effective();
            if (m == Mode.DAMAGE) return cracks(l);
            if (m == Mode.INFECT) return true;
            if (m == Mode.BARREN) {
                cracks.clear();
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
                case 5 -> { if (first) GardenFeatures.islets(l); }
                case 6 -> {
                    GardenFeatures.animals(l, d, rnd);
                    GardenFeatures.fish(l, d);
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
