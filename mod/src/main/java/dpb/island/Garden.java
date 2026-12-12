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
 *       crecen, zonas arrasadas a end stone, valles estrechos llenos de lava morada.</li>
 *   <li>{@link Mode#BARREN}: Chaos Prison: todo vuelve a end stone desde el centro (grietas cerradas), con un terremoto.</li>
 *   <li>{@link Mode#RESET}: limpia toda la isla (troncos, hojas, agua, adornos) y empieza un GREEN como la primera vez.</li>
 * </ul>
 * Puntuaciones que leen las funciones: {@code $st dke.isl} (1 mientras trabaja), {@code $gr dke.isl} (1 = verde).
 */
public final class Garden {
    public enum Mode { GREEN, BARREN, RESET, DAMAGE }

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

    /** 1.0.2g: jardin de vuelta deprisa (muerte del dragon): sin espera y 8 veces mas rapido. */
    public static void startFast(ServerLevel end) {
        start(end, Mode.GREEN, false, 0);
        job.wait = 0;
        job.fast = true;
    }

    /** Deterioro de la raid: nivel 1..7 (la oleada que empieza - 1; 7 = raid superada). */
    public static void damage(ServerLevel end, int level) {
        start(end, Mode.DAMAGE, false, Mth.clamp(level, 1, 7));
    }

    private static void start(ServerLevel end, Mode mode, boolean first, int level) {
        if (job != null) job.finishChunks(end);
        IslandBreak.restore(end);   // 1.0.18
        if (mode == Mode.GREEN || mode == Mode.RESET) { Job.lavaTop.clear(); Job.lavaPath.clear(); }   // 1.0.5: rio de lava nuevo
        job = new Job(mode, first, end.getRandom(), level);
        job.forceChunks(end, true);
        Scores.set(end.getServer(), "$st", OBJ, 1);
        // DPB mod 1.0.26: estado de la isla en $state dke.isl (0 jardin/reset, 2 raid, 3 yerma) para que los skips lo completen (isl/to_barren) / ejecutor: Garden.start / forzar: /dpbhook island barren
        Scores.set(end.getServer(), "$state", OBJ, mode == Mode.BARREN ? 3 : mode == Mode.DAMAGE ? 2 : 0);
        IslandData d = IslandData.get(end);
        ArrivalPlatform.load(d);
        if (mode == Mode.BARREN) for (IslandData.Decor dc : d.decor) GardenFeatures.clearDecor(end, dc);
        // 1.0.14: en la raid el anillo de la fuente no se rehace: se rompe oleada a oleada (breakRing, al acabar las grietas).
        // Desde la Chaos Prison (barren) lleva sangre de dragon entero; jardin y reset: ladrillo.
        ringLevel = mode == Mode.DAMAGE ? level : 0;
        if (mode != Mode.DAMAGE) { ringLava = mode == Mode.BARREN; lavaRing(end); }
        if (mode == Mode.BARREN || (mode == Mode.DAMAGE && level >= 3)) {
            float vol = mode == Mode.BARREN ? 1f : 0.35f + level * 0.08f;
            end.getServer().getPlayerList().getPlayers().stream().filter(p -> p.level() == end)
                    .forEach(p -> end.playSound(null, p.blockPosition(), dke("fx.earthquake"), SoundSource.HOSTILE, vol, 1.1f));
            // la pantalla tiembla despacio mientras suena el terremoto
            net.neoforged.neoforge.network.PacketDistributor.sendToPlayersInDimension(end, new dpb.vfx.VfxPayload(dpb.vfx.VfxPayload.SHAKE, 0, 0, 0, 0, 0, 0, 0, 0,
                    mode == Mode.BARREN ? 1.0f : 0.5f + level * 0.1f, 120, 2, 0));
        }
    }

    /** 1.0.6: el anillo junto a la fuente lleva lava solo desde la Chaos Prison (BARREN); antes, ladrillo de end stone. */
    static boolean ringLava;

    /**
     * 1.0.2i: anillo junto a la fuente (radio RIM..RIM+1.8). 1.0.6: a ras del suelo (antes 1 bloque mas abajo: se veia un
     * escalon), con lava morada desde la Chaos Prison o ladrillo de end stone antes; y el escalon hundido de fuera
     * (RIM+1.8..RIM+3.6) se tapa con ladrillo de end stone.
     */
    static void lavaRing(ServerLevel l) {
        if (ringLevel > 0) { breakRing(l, ringLevel); return; }
        int py = IslandLayout.CENTER_Y;
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        BlockState top = ringLava ? DpbBlocks.DRAGON_BLOOD.get().defaultBlockState() : Blocks.END_STONE_BRICKS.defaultBlockState();
        BlockState air = Blocks.AIR.defaultBlockState();
        for (int dx = -12; dx <= 12; dx++) for (int dz = -12; dz <= 12; dz++) {
            double d = Math.sqrt(dx * dx + dz * dz);
            if (d <= CenterSpike.RIM || d > CenterSpike.RIM + 3.6) continue;
            if (d <= CenterSpike.RIM + 1.8) {
                for (int y = py + 6; y > py; y--) {
                    BlockState st = l.getBlockState(p.set(dx, y, dz));
                    if (!st.isAir() && !st.is(Blocks.BEDROCK) && !st.is(Blocks.END_PORTAL)) l.setBlock(p, air, 2);
                }
                l.setBlock(p.set(dx, py, dz), top, 2);
                if (!l.getBlockState(p.set(dx, py - 1, dz)).is(Blocks.BEDROCK))
                    l.setBlock(p, ringLava ? Blocks.OBSIDIAN.defaultBlockState() : Blocks.END_STONE.defaultBlockState(), 2);
            } else {
                // escalon de fuera: huecos a la altura del suelo -> end stone (1.0.8: sin ladrillos sueltos; los que dejo la 1.0.7 se quitan)
                for (int y = py - 2; y <= py; y++) {
                    BlockState st = l.getBlockState(p.set(dx, y, dz));
                    if (((st.isAir() || IslandLayout.isSoft(st)) && st.getFluidState().isEmpty()) || st.is(Blocks.END_STONE_BRICKS))
                        l.setBlock(p, Blocks.END_STONE.defaultBlockState(), 2);
                }
            }
        }
    }

    /** 1.0.14: nivel de la raid (1..7) mientras el anillo de la fuente esta rompiendose; 0 = fuera de la raid. */
    private static int ringLevel;

    /**
     * 1.0.14: raid: el anillo de la fuente se rompe en trozos cada vez mayores (ruido fijo por mundo, asi lo roto sigue roto) y
     * siempre donde llega una grieta; cada hueco queda lleno de lava morada a ras del suelo, que cae hacia las grietas. Lo que
     * aun no se ha roto no se toca ni se rehace. Forzar: /dpbhook island damage 1..7
     */
    private static void breakRing(ServerLevel l, int level) {
        int py = IslandLayout.CENTER_Y;
        SimplexNoise n = new SimplexNoise(new LegacyRandomSource(l.getSeed() ^ 0xD4A6EL));
        Long2IntOpenHashMap cr = IslandData.get(l).cracks;
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        BlockState lava = DpbBlocks.DRAGON_BLOOD.get().defaultBlockState();
        for (int dx = -10; dx <= 10; dx++) for (int dz = -10; dz <= 10; dz++) {
            double d = Math.sqrt(dx * dx + dz * dz);
            if (d <= CenterSpike.RIM || d > CenterSpike.RIM + 1.8) continue;
            boolean open = 0.5 + 0.5 * n.getValue(dx / 4.0 + 90, dz / 4.0) < 0.1 + level * 0.115;
            for (int ox = -1; ox <= 1 && !open; ox++) for (int oz = -1; oz <= 1 && !open; oz++)
                open = cr.getOrDefault(BlockPos.asLong(dx + ox, 0, dz + oz), -1) >= 0;
            if (!open || l.getBlockState(p.set(dx, py, dz)).is(DpbBlocks.DRAGON_BLOOD.get())) continue;
            BlockState old = l.getBlockState(p);
            if (old.is(Blocks.BEDROCK) || old.is(Blocks.END_PORTAL)) continue;
            if (!old.isAir()) l.sendParticles(new BlockParticleOption(ParticleTypes.BLOCK, old), dx + .5, py + 1.1, dz + .5, 8, .3, .2, .3, 0);
            for (int y = py + 3; y > py; y--) {
                BlockState up = l.getBlockState(p.set(dx, y, dz));
                if (!up.isAir() && !up.is(Blocks.BEDROCK)) l.setBlock(p, Blocks.AIR.defaultBlockState(), 2);
            }
            if (!l.getBlockState(p.set(dx, py - 1, dz)).is(Blocks.BEDROCK)) l.setBlock(p, Blocks.OBSIDIAN.defaultBlockState(), 2);
            l.setBlock(p.set(dx, py, dz), lava, 3);
        }
    }

    private static net.minecraft.sounds.SoundEvent dke(String id) {
        return net.minecraft.sounds.SoundEvent.createVariableRangeEvent(net.minecraft.resources.ResourceLocation.fromNamespaceAndPath("dke", id));
    }

    /**
     * DPB mod 1.0.34: termina el cambio de la isla en curso en este mismo tick (sin espera ni animacion) / ejecutor: IslandService.reset
     * / forzar: /dpb reset island
     */
    public static void finishNow(ServerLevel end) {
        if (job == null) return;
        job.wait = 0;
        job.fast = true;
        for (int guard = 0; job != null && guard < 200000; guard++) if (job.tick(end)) done(end);
    }

    /** Llamado cada tick del servidor (seccion island, DragonPrimeBattle). */
    public static void tick(ServerLevel end) {
        Pillars.wreckTick(end);   // 1.0.2g: torres destrozandose (una por tick)
        IslandBreak.advance(end);   // DPB mod 1.0.27: grietas y bordes forzados fuera del Final Roar siguen avanzando
        if (heal >= 0) healTick(end);   // 1.0.4
        if (job == null) return;
        if (job.tick(end)) done(end);
    }

    // DPB mod 1.0.34: cierre de un cambio de la isla (antes dentro de tick) / ejecutor: tick, finishNow / forzar: /dpb reset island
    private static void done(ServerLevel end) {
        {
            job.finishChunks(end);
            Mode m = job.mode;
            job = null;
            if (m == Mode.BARREN || m == Mode.DAMAGE) { heal = 0; healPass = 0; }   // 1.0.4: rellenar los huecos que quedaron (1.0.5: 2 pasadas)
            lavaRing(end);   // 1.0.6: al acabar cada cambio del relieve vuelve la lava del anillo de la fuente
            ArrivalPlatform.reground(end);   // 1.0.4: los pilares de la escalera vuelven a llegar al suelo tras cada cambio del relieve
            Scores.set(end.getServer(), "$st", OBJ, 0);
        }
    }

    // ============================================================================================ 1.0.4: relleno de huecos

    /** 1.0.4: fila (x + RR) por la que va el relleno de huecos; -1 = parado. 1.0.5: healPass = pasada (2 en total). */
    private static int heal = -1, healPass = 0;

    /** 1.0.4: empieza a rellenar los huecos de la isla arrasada (lo llama tambien /dpbhook island heal). */
    public static void healStart() { heal = 0; healPass = 0; }

    /**
     * 1.0.4: 12 filas por tick: cada columna de la isla cuyo suelo quedo por debajo del relieve guardado del jardin (o,
     * donde no hay relieve, como alrededor de las torres, de la media del relieve cercano) se rellena de end stone hasta
     * esa altura. 1.0.5: ademas tapa hoyos y surcos sueltos: si el suelo esta por debajo de la mediana de sus 8 vecinas,
     * sube hasta ella (2 pasadas; sirve tambien sin relieve guardado). No baja nada ni toca grietas de lava, torres,
     * escalera ni el centro.
     */
    private static void healTick(ServerLevel l) {
        IslandData d = IslandData.get(l);
        boolean rel = d.relief.length == RW * RW;
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        BlockState stone = Blocks.END_STONE.defaultBlockState();
        int stairX = ArrivalPlatform.stairEndX();
        int[] nb = new int[8];
        for (int row = 0; row < 12 && heal < RW; row++, heal++) {
            int x = heal - RR;
            for (int z = -RR; z <= RR; z++) {
                double dd = Math.sqrt(x * x + z * z);
                if (dd > RR - 3 || dd <= CenterSpike.RIM + 1) continue;
                if (x > stairX - 4 && Math.abs(z) < 7) continue;
                if (!l.hasChunk(x >> 4, z >> 4)) continue;
                int top = Math.min(140, l.getHeight(Heightmap.Types.WORLD_SURFACE, x, z) - 1);
                BlockState surf = l.getBlockState(p.set(x, top, z));
                if (surf.is(DpbBlocks.DRAGON_BLOOD.get()) || Job.isScar(surf) || Pillars.isPillarJunk(surf) || ArrivalPlatform.isStair(surf)
                        || surf.is(Blocks.BEDROCK) || surf.is(Blocks.END_PORTAL)) continue;
                int t = rel ? relief(d, x, z) : Integer.MIN_VALUE;
                if (rel && t == Integer.MIN_VALUE) {
                    // sin relieve: media del relieve guardado en un radio de 6
                    int sum = 0, c = 0;
                    for (int ox = -6; ox <= 6; ox += 2) for (int oz = -6; oz <= 6; oz += 2) {
                        int v = relief(d, x + ox, z + oz);
                        if (v != Integer.MIN_VALUE) { sum += v; c++; }
                    }
                    if (c >= 4) t = Math.round(sum / (float) c);
                }
                int g = IslandLayout.groundY(l, x, z, Math.max(top, t == Integer.MIN_VALUE ? top : t));
                if (g == Integer.MIN_VALUE) continue;
                // 1.0.5: mediana del suelo de las 8 vecinas (hoyos de 1 bloque y surcos entre escalones)
                int n = 0;
                for (int ox = -1; ox <= 1; ox++) for (int oz = -1; oz <= 1; oz++) {
                    if (ox == 0 && oz == 0) continue;
                    BlockState ns = l.getBlockState(p.set(x + ox, l.getHeight(Heightmap.Types.WORLD_SURFACE, x + ox, z + oz) - 1, z + oz));
                    if (ns.is(DpbBlocks.DRAGON_BLOOD.get()) || Job.isScar(ns) || Pillars.isPillarJunk(ns)) continue;
                    int v = IslandLayout.groundY(l, x + ox, z + oz, g + 12);
                    if (v != Integer.MIN_VALUE && v > g - 12) nb[n++] = v;
                }
                if (n >= 6) {
                    java.util.Arrays.sort(nb, 0, n);
                    int med = nb[n / 2];
                    if (med > g && (t == Integer.MIN_VALUE || med > t)) t = med;
                }
                if (t == Integer.MIN_VALUE || g >= t || g < t - 40) continue;
                for (int y = g + 1; y <= t; y++) {
                    BlockState c = l.getBlockState(p.set(x, y, z));
                    if (c.isAir() || IslandLayout.isSoft(c) || c.is(Blocks.WATER) || c.getBlock() instanceof net.minecraft.world.level.block.BaseFireBlock)
                        l.setBlock(p, stone, 2 | 16);
                }
            }
        }
        if (heal >= RW) {
            if (++healPass < 2) heal = 0;   // 1.0.5: segunda pasada (los surcos anchos se cierran del todo)
            else { heal = -1; lavaRing(l); }   // 1.0.6
        }
    }

    // ============================================================================================ Set of Fools

    /** Empieza Set of Fools: los animales se van en una nube y el agua se vuelve cristal azul. */
    public static void setOfFools(ServerLevel end) {
        Scores.set(end.getServer(), "$state", OBJ, 1);   // DPB mod 1.0.26: estado Set of Fools / ejecutor: isl/sof / forzar: /dpbhook island sof
        AABB box = new AABB(-160, 0, -160, 160, 256, 160);
        for (Entity e : end.getEntities((Entity) null, box, e -> e.getTags().contains(GardenFeatures.TAG_ANIMAL) || isIslandAnimal(e))) {
            end.sendParticles(ParticleTypes.POOF, e.getX(), e.getY() + 0.5, e.getZ(), 12, 0.3, 0.4, 0.3, 0.02);
            end.sendParticles(ParticleTypes.REVERSE_PORTAL, e.getX(), e.getY() + 0.5, e.getZ(), 15, 0.3, 0.4, 0.3, 0.3);
            e.discard();
        }
        IslandData d = IslandData.get(end);
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        // 1.0.2j: antes de tocar nada, se guarda el relieve del jardin (si no estaba) para rehacerlo en end stone despues
        if (d.relief.length == 0) recordRelief(end);
        // 1.0.2j: el agua ya no se vuelve cristal azul: se rellena de end stone (estanques y rio desaparecen)
        BlockState fill = Blocks.END_STONE.defaultBlockState();
        for (long k : d.water) {
            p.set(k);
            if (end.getBlockState(p.above()).is(Blocks.LILY_PAD)) end.setBlock(p.above(), Blocks.AIR.defaultBlockState(), 2);
            BlockState w = end.getBlockState(p);
            if (w.is(Blocks.WATER) || w.is(Blocks.BLUE_STAINED_GLASS)) {
                end.setBlock(p, fill, 2);
                if (end.random.nextInt(5) < 2) end.sendParticles(new BlockParticleOption(ParticleTypes.BLOCK, fill), p.getX() + .5, p.getY() + 1.2, p.getZ() + .5, 6, 1, .2, 1, 0);
            }
        }
        // mundos viejos: cualquier cristal azul que quede en la isla tambien fuera
        p.set(0, 0, 0);
        for (int x = -IslandLayout.GARDEN_RADIUS; x <= IslandLayout.GARDEN_RADIUS; x++)
            for (int z = -IslandLayout.GARDEN_RADIUS; z <= IslandLayout.GARDEN_RADIUS; z++) {
                if (x * x + z * z > IslandLayout.GARDEN_RADIUS * IslandLayout.GARDEN_RADIUS) continue;
                int top = end.getHeight(Heightmap.Types.WORLD_SURFACE, x, z);
                for (int y = top; y >= Math.max(40, top - 6); y--)
                    if (end.getBlockState(p.set(x, y, z)).is(Blocks.BLUE_STAINED_GLASS)) end.setBlock(p, fill, 2);
            }
    }

    // ============================================================================================ 1.0.2j: relieve del jardin

    private static final int RR = IslandLayout.GARDEN_RADIUS, RW = 2 * RR + 1;

    /**
     * 1.0.2j: guarda la altura del suelo del jardin de cada columna (agua y caminos cuentan como suelo; pilares y escalera
     * no se guardan). Con esto la isla arrasada se rehace con el mismo relieve del jardin pero solo de end stone.
     */
    static void recordRelief(ServerLevel l) {
        int[] a = new int[RW * RW];
        java.util.Arrays.fill(a, Integer.MIN_VALUE);
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        var spikes = Pillars.spikes(l);
        for (int x = -RR; x <= RR; x++)
            for (int z = -RR; z <= RR; z++) {
                double dd = Math.sqrt(x * x + z * z);
                if (dd > RR || dd <= CenterSpike.RIM) continue;
                boolean pil = false;
                for (var sp : spikes) if (Mth.square(x - sp.getCenterX()) + Mth.square(z - sp.getCenterZ()) < Mth.square(IslandLayout.PILLAR_FOOTPRINT + 2)) pil = true;
                if (pil || (x > ArrivalPlatform.stairEndX() - 4 && Math.abs(z) < 7)) continue;
                int g = IslandLayout.groundY(l, x, z, 140);
                if (g == Integer.MIN_VALUE || g < 30) continue;
                // agua, cristal y bloques del camino encima del suelo cuentan como suelo
                while (g < 140) {
                    BlockState up = l.getBlockState(p.set(x, g + 1, z));
                    if (up.is(Blocks.WATER) || up.is(Blocks.BLUE_STAINED_GLASS) || Job.isPathBlock(up) && !up.is(Blocks.OBSIDIAN) && !up.is(Blocks.CRYING_OBSIDIAN)) g++;
                    else break;
                }
                a[(x + RR) * RW + (z + RR)] = g;
            }
        IslandData d = IslandData.get(l);
        d.relief = a;
        d.setDirty();
    }

    /** 1.0.2j: altura guardada del jardin en (x, z) o Integer.MIN_VALUE. */
    static int relief(IslandData d, int x, int z) {
        if (d.relief.length != RW * RW || Math.abs(x) > RR || Math.abs(z) > RR) return Integer.MIN_VALUE;
        return d.relief[(x + RR) * RW + (z + RR)];
    }

    private static boolean isIslandAnimal(Entity e) {
        EntityType<?> t = e.getType();
        return (t == EntityType.COW || t == EntityType.PIG || t == EntityType.SHEEP || t == EntityType.RABBIT || t == EntityType.FROG
                || t == EntityType.CHICKEN || t == EntityType.TADPOLE) && Mth.square(e.getX()) + Mth.square(e.getZ()) < 160 * 160;
    }

    // ============================================================================================ trabajo por ticks

    static final class Job {
        final Mode mode;
        final boolean first;
        final RandomSource rnd;
        int wait = 40;
        boolean fast;   // 1.0.2g: startFast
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
                radius += effective() == Mode.DAMAGE ? 3f : fast ? 6f : 0.5f;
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
                case DAMAGE -> { if (DIST[i] > CenterSpike.RIM + 1.2) ruin(l, x, z); }   // 1.0.2i: sin tocar el anillo de lava
                case RESET -> {
                    if (resetStage == 0) { if (DIST[i] > CenterSpike.RIM) strip(l, x, z, false); terrain.survey(l, x, z); }
                    else terrain.apply(l, x, z);
                }
            }
        }

        // ---------------------------------------------------------------------------------------- columnas

        private static boolean isGround(BlockState s, Palette pal) {
            return s.is(Blocks.END_STONE) || pal.isGardenGround(s);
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
            while (top > 40 && (ArrivalPlatform.isStair(l.getBlockState(p)) || l.getBlockState(p).isAir()
                    || !nearPillar(l, x, z) && (l.getBlockState(p).is(Blocks.OBSIDIAN) || l.getBlockState(p).is(Blocks.CRYING_OBSIDIAN)))) p.setY(--top);   // 1.0.18: bajo los trozos de torre tambien
            if (!l.getBlockState(p).is(Blocks.END_STONE)) return;
            Palette pal = Palette.get();
            l.setBlock(p, pal.zoneAt(x, z, rnd).ground(), 2);
            // 1.0.2: con BetterEnd el musgo es solo la capa de arriba (debajo end stone); la tierra solo en la isla sin BetterEnd
            if (!pal.betterEnd) for (int k = 1; k <= 2; k++) {
                p.setY(top - k);
                if (l.getBlockState(p).is(Blocks.END_STONE)) l.setBlock(p, Blocks.DIRT.defaultBlockState(), 2);
            }
            int roll = rnd.nextInt(1000);
            if ((roll < 22 && nearLight(x, z)) || roll < 2) {
                l.setBlock(p.setY(top), pal.betterEnd ? pal.crystal : Blocks.GLOWSTONE.defaultBlockState(), 2);
                return;
            }
            p.setY(top + 1);
            if (roll >= 100 && roll < 260 && l.getBlockState(p).isAir()) {   // 1.0.2: 16 % (antes 20 %)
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
                        if (isScar(c)) l.setBlock(p, stone, 2 | 16);
                    }
                } else {
                    for (int y = g0 - CRACK_MAX_DEPTH; y <= g0; y++) {
                        BlockState c = l.getBlockState(p.setY(y));
                        if (c.isAir() || c.is(DpbBlocks.DRAGON_BLOOD.get()) || IslandLayout.isSoft(c) || isScar(c)) l.setBlock(p, stone, 2 | 16);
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
                // camino de piedra del End (ladrillo, purpur): pegado al suelo y fuera de pilares -> end stone como el resto
                if (!pillar && y < 100 && (s.is(Blocks.END_STONE_BRICKS) || s.is(Blocks.PURPUR_BLOCK) || s.is(Blocks.PURPUR_PILLAR)
                        || s.is(Blocks.DIRT_PATH) || s.is(Blocks.MOSSY_COBBLESTONE) || s.is(Blocks.COBBLESTONE))
                        && GardenFeatures.Path.near(x, z, 4)) {   // 1.0.2g: todo el camino, aunque debajo no haya suelo
                    l.setBlock(p.setY(y), stone, 2 | 16);
                    inGround = true;
                    changed = true;
                    continue;
                }
                if (Pillars.isPillarJunk(s) || s.is(Blocks.END_PORTAL) || s.is(Blocks.PURPUR_BLOCK)) { inGround = false; continue; }
                if (pal.isGardenGround(s) || s.is(pal.stoneBrick.getBlock()) || s.is(DpbBlocks.DRAGON_BLOOD.get())
                        || ((s.is(Blocks.WATER) || s.is(Blocks.BLUE_STAINED_GLASS)) && y >= 45)) {
                    l.setBlock(p, stone, 2 | 16);
                    inGround = true;
                    changed = true;
                } else {
                    l.setBlock(p, inGround ? stone : air, 2 | 16);
                }
            }
            // 1.0.2j: con el relieve del jardin guardado, la columna queda a esa altura exacta (solo end stone): sin taludes
            boolean rel = reliefCol(l, x, z);
            if (fx && !rel) fillPit(l, x, z);
            if (fx && changed) {
                int k = rnd.nextInt(8);
                if (k == 0) l.sendParticles(new BlockParticleOption(ParticleTypes.BLOCK, Blocks.GRASS_BLOCK.defaultBlockState()), x + .5, top + .1, z + .5, 4, .3, .1, .3, 0);
                else if (k == 1) l.sendParticles(ParticleTypes.REVERSE_PORTAL, x + .5, top + .3, z + .5, 3, .2, .2, .2, .02);
            }
        }

        /**
         * 1.0.2j: deja la columna con el suelo a la altura del jardin original: lo de encima (end stone, grietas, lava,
         * restos) fuera y los huecos de debajo rellenos de end stone. No toca pilares, escalera, portal ni bedrock.
         * @return true si habia relieve guardado para la columna
         */
        private boolean reliefCol(ServerLevel l, int x, int z) {
            int t = relief(IslandData.get(l), x, z);
            if (t == Integer.MIN_VALUE || nearPillar(l, x, z)) return false;
            BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos(x, 0, z);
            BlockState stone = Blocks.END_STONE.defaultBlockState(), air = Blocks.AIR.defaultBlockState();
            int top = Math.min(100, l.getHeight(Heightmap.Types.WORLD_SURFACE, x, z));
            for (int y = top; y > t; y--) {
                BlockState c = l.getBlockState(p.setY(y));
                if (c.isAir() || Pillars.isPillarJunk(c) && !isScar(c) || c.is(Blocks.END_PORTAL) || c.is(Blocks.BEDROCK) || ArrivalPlatform.isStair(c)) continue;
                l.setBlock(p, air, 2 | 16);
            }
            for (int y = t; y >= t - CRACK_MAX_DEPTH - 2; y--) {
                BlockState c = l.getBlockState(p.setY(y));
                if (c.is(Blocks.END_STONE)) continue;
                if (c.isAir() || IslandLayout.isSoft(c) || isScar(c) || c.is(DpbBlocks.DRAGON_BLOOD.get()) || c.is(Blocks.WATER)
                        || c.is(Blocks.BLUE_STAINED_GLASS) || IslandLayout.isGround(c) || isPathBlock(c)) l.setBlock(p, stone, 2 | 16);
            }
            return true;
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

        /** 1.0.2g: bloques que pone el camino (GardenFeatures.Path) sobre el suelo. */
        static boolean isPathBlock(BlockState s) {
            return s.is(Blocks.END_STONE_BRICKS) || s.is(Blocks.PURPUR_BLOCK) || s.is(Blocks.PURPUR_PILLAR) || s.is(Blocks.OBSIDIAN)
                    || s.is(Blocks.CRYING_OBSIDIAN) || s.is(Blocks.DIRT_PATH) || s.is(Blocks.COARSE_DIRT) || s.is(Blocks.ROOTED_DIRT)
                    || s.is(Blocks.MOSSY_COBBLESTONE) || s.is(Blocks.COBBLESTONE) || Palette.get().isGardenGround(s);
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
            boolean onPath = GardenFeatures.Path.near(x, z, 3) && !nearPillar(l, x, z);
            for (int y = top; y > 20; y--) {
                p.setY(y);
                BlockState s = l.getBlockState(p);
                if (s.isAir()) continue;
                // 1.0.2g: el camino tambien se destroza con la raid (antes sus bloques de ladrillo/purpur paraban la columna y quedaba entero)
                if (onPath && y < 100 && isPathBlock(s)) {
                    BlockState g = razed ? (rnd.nextInt(6) == 0 ? pal.scarCracked : Blocks.END_STONE.defaultBlockState())
                            : rnd.nextInt(3) == 0 ? Blocks.END_STONE.defaultBlockState() : s;
                    if (g != s) { l.setBlock(p, g, 2 | 16); changed = true; }
                    break;
                }
                if (Pillars.isPillarJunk(s) || s.is(Blocks.END_PORTAL) || s.is(Blocks.PURPUR_BLOCK) || s.is(DpbBlocks.DRAGON_BLOOD.get())) return;
                if (s.is(Blocks.END_STONE)) break;
                if (pal.isGardenGround(s) || s.is(Blocks.BLUE_STAINED_GLASS)) {
                    BlockState g = s;
                    if (pal.betterEnd) {   // 1.0.2: con BetterEnd el suelo quemado es piedra del End, nada de tierra
                        if (razed) g = rnd.nextInt(7) == 0 ? pal.scarCracked : Blocks.END_STONE.defaultBlockState();
                        else if (!s.is(Blocks.END_STONE) && rnd.nextInt(3) == 0) g = Blocks.END_STONE.defaultBlockState();
                    } else if (razed) g = rnd.nextInt(7) == 0 ? Blocks.COARSE_DIRT.defaultBlockState() : Blocks.END_STONE.defaultBlockState();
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

        private static final int CRACK_MAX_DEPTH = 8, CRACK_PATHS = 9, CRACK_COLS_PER_TICK = 70;
        private int crackPath;
        /** 1.0.2g: grieta que se esta abriendo: columnas en orden desde la fuente (asi se ve avanzar) y su valor. */
        private final LongArrayList crackOrder = new LongArrayList();
        /** 1.0.5: altura de la superficie de lava de cada columna de grieta (baja del centro hacia fuera, sin escalones hacia arriba). */
        static final Long2IntOpenHashMap lavaTop = new Long2IntOpenHashMap();
        /** 1.0.15: grieta (0..8) de cada columna con Dragon Blood: la usan las llamaradas (CrackFlares). */
        static final Long2IntOpenHashMap lavaPath = new Long2IntOpenHashMap();
        private Long2IntOpenHashMap crackWant;
        private int crackIdx;
        private RandomSource crackRnd;

        /**
         * Grietas de la raid (1.0.2g): hasta CRACK_PATHS grietas fijas por mundo que salen de la fuente hacia fuera. En la
         * primera oleada solo hay unas pocas y cortas; en cada oleada salen mas, llegan mas lejos y son mas anchas y
         * hondas. Cada grieta se abre poco a poco (CRACK_COLS_PER_TICK columnas por tick, del centro hacia fuera), se
         * estrecha hacia fuera y acaba en venas finas que se ramifican.
         * @return true = terminado
         */
        private boolean cracks(ServerLevel l) {
            if (crackWant == null) {
                int paths = Math.min(CRACK_PATHS, 2 + level);
                if (crackPath >= paths) {
                    if (level >= 5) for (int k = 0; k < 4; k++) lavaIslands(l);   // 1.0.2j (1.0.5: 4 pasadas: la orilla se rebaja por capas)
                    flow(l);
                    IslandData.get(l).setDirty();
                    return true;
                }
                valley(l, crackPath++);
                return false;
            }
            List<net.minecraft.world.level.levelgen.feature.SpikeFeature.EndSpike> spikes = Pillars.spikes(l);
            int end = Math.min(crackOrder.size(), crackIdx + CRACK_COLS_PER_TICK);
            for (; crackIdx < end; crackIdx++) {
                long col = crackOrder.getLong(crackIdx);
                int bx = BlockPos.getX(col), bz = BlockPos.getZ(col);
                if (!crackable(spikes, bx, bz)) continue;
                int v = crackWant.get(col);
                carve(l, bx, bz, v >> 4, v & 15, crackRnd);
                rims(l, spikes, bx, bz);
            }
            if (crackIdx >= crackOrder.size()) { crackWant = null; crackOrder.clear(); }
            return false;
        }

        /**
         * 1.0.2j: limpia la lava de las grietas: columnas de la grieta que quedaron como islote (2+ vecinas con lava a la
         * misma altura) pasan a ser lava, y todo lo que este encima de la lava (bloques, restos, adornos) se quita.
         */
        private void lavaIslands(ServerLevel l) {
            BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos(), n = new BlockPos.MutableBlockPos();
            BlockState lava = DpbBlocks.DRAGON_BLOOD.get().defaultBlockState(), air = Blocks.AIR.defaultBlockState();
            var spikes = Pillars.spikes(l);
            for (var en : cracks.long2IntEntrySet()) {
                int g0 = en.getIntValue();
                if (g0 < 0) continue;
                long col = en.getLongKey();
                int bx = BlockPos.getX(col), bz = BlockPos.getZ(col);
                if (!crackable(spikes, bx, bz)) continue;
                int ly = lavaTop.getOrDefault(col, g0 - 1);   // 1.0.5: superficie del rio
                boolean isLava = lavaTop.containsKey(col) && l.getBlockState(p.set(bx, ly, bz)).is(DpbBlocks.DRAGON_BLOOD.get());
                if (!isLava) {
                    // 1.0.5: columna de la grieta sin lava junto al rio: si tiene 2+ vecinas con lava pasa a ser lava a su altura;
                    // si no, se rebaja hasta la superficie de la lava (orilla de obsidiana): no quedan bloques sueltos dentro
                    int around = 0, top = Integer.MIN_VALUE;
                    for (int[] o : new int[][]{{1, 0}, {-1, 0}, {0, 1}, {0, -1}}) {
                        long nc = BlockPos.asLong(bx + o[0], 0, bz + o[1]);
                        if (!lavaTop.containsKey(nc)) continue;
                        int nt = lavaTop.get(nc);
                        if (!l.getBlockState(n.set(bx + o[0], nt, bz + o[1])).is(DpbBlocks.DRAGON_BLOOD.get())) continue;
                        around++;
                        top = Math.max(top, nt);
                    }
                    if (around == 0) continue;
                    ly = top;
                    if (around >= 2) {
                        l.setBlock(p.set(bx, ly, bz), lava, 2);
                        lavaTop.put(col, ly);
                        BlockState below = l.getBlockState(p.set(bx, ly - 1, bz));
                        if (below.isAir() || IslandLayout.isSoft(below)) l.setBlock(p, Blocks.END_STONE.defaultBlockState(), 2);
                    } else {
                        BlockState at = l.getBlockState(p.set(bx, ly, bz));
                        if (at.isAir() || IslandLayout.isSoft(at) || at.is(Blocks.END_STONE) || IslandLayout.isGround(at))
                            l.setBlock(p, (rnd.nextInt(3) == 0 ? Blocks.CRYING_OBSIDIAN : Blocks.OBSIDIAN).defaultBlockState(), 2);
                    }
                }
                // nada encima de la lava
                for (int y = ly + 1; y <= ly + 8; y++) {
                    BlockState c = l.getBlockState(p.set(bx, y, bz));
                    // 1.0.15: la corriente que cae por los escalones del rio se respeta: antes se borraba aqui sin avisar a la
                    // fuente de arriba y la lava quedaba cortada para siempre
                    if (c.is(DpbBlocks.DRAGON_BLOOD.get())) continue;
                    if (c.isAir() || c.is(Blocks.END_PORTAL) || c.is(Blocks.BEDROCK) || ArrivalPlatform.isStair(c) || Pillars.isPillarJunk(c) && !isScar(c)) continue;
                    l.setBlock(p, air, 2 | 16);
                }
            }
        }

        /** 1.0.15: al acabar las grietas toda la sangre de dragon vuelve a calcular su corriente (cascadas continuas en las pendientes). */
        private void flow(ServerLevel l) {
            BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
            for (var en : lavaTop.long2IntEntrySet()) {
                int bx = BlockPos.getX(en.getLongKey()), bz = BlockPos.getZ(en.getLongKey());
                for (int y = en.getIntValue(); y > en.getIntValue() - CRACK_MAX_DEPTH; y--) {
                    var fs = l.getFluidState(p.set(bx, y, bz));
                    if (fs.isEmpty()) break;
                    l.scheduleTick(p.immutable(), fs.getType(), 2 + rnd.nextInt(20));
                }
            }
        }

        /** Traza la grieta "idx" (tronco + venas) y la deja en cola para abrirla poco a poco. */
        private void valley(ServerLevel l, int idx) {
            RandomSource r = RandomSource.create(l.getSeed() ^ (0xC4AC4L + idx * 7919L));
            double start = CenterSpike.RIM + 1.2, full   // 1.0.2i: las grietas llegan hasta el anillo de lava de la fuente
                     = IslandLayout.GARDEN_RADIUS - 8 - start;
            // las primeras grietas crecen desde la oleada 1; las demas salen mas tarde y empiezan cortas
            int born = Math.max(1, idx - 1);
            double reach = full * Mth.clamp((level - born + 1.5) / 6.5, 0.15, 1) * (0.75 + 0.25 * r.nextDouble());
            double h = (idx * 0.618034 % 1.0) * Math.PI * 2 + r.nextDouble() * 0.3;
            crackWant = new Long2IntOpenHashMap();
            crackOrder.clear();
            crackIdx = 0;
            crackRnd = r;
            Long2IntOpenHashMap dist = new Long2IntOpenHashMap();
            // DPB mod 1.0.26: ancho maximo de la grieta limitado a 2.2 (antes 3.15 en la oleada 7): igual de larga, mas delgada / ejecutor: Garden.Job / forzar: /dpbhook island damage 7
            double hw0 = Math.max(0.75, Math.min(level * 0.45, 2.2)), dep0 = DEPTH[level];
            stroke(Math.cos(h) * start, Math.sin(h) * start, h, reach, hw0, dep0, 0, r, dist, 2);
            smoothWant(dist);
            // orden: del centro hacia fuera (la grieta avanza)
            long[] cols = crackWant.keySet().toLongArray();
            Long[] boxed = new Long[cols.length];
            for (int i = 0; i < cols.length; i++) boxed[i] = cols[i];
            java.util.Arrays.sort(boxed, (a, b) -> Integer.compare(dist.get((long) a), dist.get((long) b)));
            for (Long c : boxed) crackOrder.add((long) c);
        }

        /**
         * 1.0.2g: un trazo de grieta desde (x,z) con rumbo h y largo len: serpentea poco alrededor del rumbo (sin bucles),
         * ancho y hondo bajan hacia la punta; al final (y alguna vez por el camino) salen venas mas finas.
         */
        private void stroke(double x, double z, double h0, double len, double hw0, double dep0, double s0, RandomSource r,
                            Long2IntOpenHashMap dist, int branches) {
            double dev = 0, h = h0;
            for (double s = 0; s < len; s += 0.5) {
                dev = Mth.clamp(dev + (r.nextDouble() - 0.5) * 0.09 - dev * 0.04, -0.45, 0.45);
                h = h0 + dev;
                x += Math.cos(h) * 0.5;
                z += Math.sin(h) * 0.5;
                double f = s / Math.max(1, len);
                double hw = Math.max(0.75, hw0 * (1 - 0.75 * f));   // 1.0.2g: minimo 0.75 = sin casillas sueltas en diagonal (dientes)
                double dep = Math.min(CRACK_MAX_DEPTH - 1, dep0 * (1 - 0.6 * f));
                mark(x, z, hw, dep, (int) (s0 + s), dist);
                // venas por el camino: pocas y cortas
                if (branches > 0 && f > 0.35 && r.nextInt(70) == 0 && hw0 > 0.8)
                    stroke(x, z, h + (r.nextBoolean() ? 1 : -1) * (0.6 + r.nextDouble() * 0.5), 4 + r.nextDouble() * 6 + level,
                            Math.max(0.75, hw * 0.55), dep * 0.4, s0 + s, r, dist, 0);
            }
            // venas del final: 2-3 que se abren en abanico y se ramifican una vez mas
            if (branches > 0) {
                int n = 2 + r.nextInt(2);
                for (int k = 0; k < n; k++) {
                    double a = h + (k - (n - 1) / 2.0) * (0.5 + r.nextDouble() * 0.35);
                    stroke(x, z, a, 4 + r.nextDouble() * 5 + level * 1.2, Math.max(0.75, hw0 * 0.25 * 0.9), Math.max(0.6, dep0 * 0.25),
                            s0 + len, r, dist, branches - 1);
                }
            }
        }

        /**
         * 1.0.2g: limpia la forma de la grieta: quita casillas sueltas (con 2 o menos vecinas), rellena muescas (casillas
         * fuera con 3 o 4 vecinas dentro) y suaviza el hondo para que no haya pozos de un bloque.
         */
        private void smoothWant(Long2IntOpenHashMap dist) {
            int[][] o4 = {{1, 0}, {-1, 0}, {0, 1}, {0, -1}};
            for (int pass = 0; pass < 2; pass++) {
                Long2IntOpenHashMap out = new Long2IntOpenHashMap(crackWant);
                LongArrayList cand = new LongArrayList();
                for (long c : crackWant.keySet()) {
                    int x = BlockPos.getX(c), z = BlockPos.getZ(c);
                    for (int[] o : o4) cand.add(BlockPos.asLong(x + o[0], 0, z + o[1]));
                    cand.add(c);
                }
                for (int i = 0; i < cand.size(); i++) {
                    long c = cand.getLong(i);
                    int x = BlockPos.getX(c), z = BlockPos.getZ(c);
                    int n = 0, sum = 0, minH = 15, d0 = Integer.MAX_VALUE;
                    for (int[] o : o4) {
                        long nc = BlockPos.asLong(x + o[0], 0, z + o[1]);
                        if (!crackWant.containsKey(nc)) continue;
                        int v = crackWant.get(nc);
                        n++; sum += v >> 4; minH = Math.min(minH, v & 15);
                        d0 = Math.min(d0, dist.getOrDefault(nc, 0));
                    }
                    if (crackWant.containsKey(c)) {
                        if (n <= 1) { out.remove(c); continue; }   // suelta o punta de un bloque
                        int v = crackWant.get(c), dep = v >> 4, avg = (sum + dep) / (n + 1);
                        out.put(c, Math.min(dep, avg + 1) * 16 + (v & 15));
                    } else if (n >= 3) {   // muesca: se rellena con el hondo medio de sus vecinas
                        out.put(c, (sum / n) * 16 + minH);
                        dist.put(c, d0);
                    }
                }
                crackWant = out;
            }
        }

        /** Marca las columnas de un punto del trazo: hondo en el eje que sube hacia los bordes (valle) y calor 15..0. */
        private void mark(double x, double z, double hw, double dep, int s, Long2IntOpenHashMap dist) {
            int ri = (int) Math.ceil(hw);
            for (int dx = -ri; dx <= ri; dx++) {
                for (int dz = -ri; dz <= ri; dz++) {
                    int bx = Mth.floor(x) + dx, bz = Mth.floor(z) + dz;
                    double d = Math.sqrt(Mth.square(bx + 0.5 - x) + Mth.square(bz + 0.5 - z));
                    if (d > hw) continue;
                    // 1.0.2i: perfil de canal (paredes rectas, hondo casi igual en todo el ancho) en vez de valle en V:
                    // sin taludes escalonados a los lados
                    int dd = (int) Math.round(d <= hw - 0.6 ? dep : dep * 0.6);
                    int heat = Mth.clamp((int) ((1 - d / (hw + 0.5)) * 15), 0, 15);
                    long col = BlockPos.asLong(bx, 0, bz);
                    int v = dd * 16 + heat;
                    if (v > crackWant.getOrDefault(col, -1)) crackWant.put(col, v);
                    if (!dist.containsKey(col) || dist.get(col) > s) dist.put(col, s);
                }
            }
        }

        /** Bordes de una columna recien abierta: las vecinas sin cavar llevan el material de borde de la oleada. */
        private void rims(ServerLevel l, List<net.minecraft.world.level.levelgen.feature.SpikeFeature.EndSpike> spikes, int bx, int bz) {
            BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
            for (int[] o : new int[][]{{1, 0}, {-1, 0}, {0, 1}, {0, -1}}) {
                int nx = bx + o[0], nz = bz + o[1];
                long nc = BlockPos.asLong(nx, 0, nz);
                if (crackWant.containsKey(nc) || (cracks.containsKey(nc) && cracks.get(nc) >= 0) || !crackable(spikes, nx, nz)) continue;
                int ng = cracks.containsKey(nc) ? -cracks.get(nc) : IslandLayout.groundY(l, nx, nz, 140);
                if (ng == Integer.MIN_VALUE || ng < 30) continue;
                for (int y = ng - 1; y <= ng; y++) {
                    BlockState st = l.getBlockState(p.set(nx, y, nz));
                    if (st.isAir() || IslandLayout.isSoft(st) || (Pillars.isPillarJunk(st) && !isScar(st))) continue;
                    l.setBlock(p, rim(crackRnd), 2);
                }
                BlockState above = l.getBlockState(p.set(nx, ng + 1, nz));
                if (!above.isAir() && IslandLayout.isSoft(above)) l.setBlock(p, Blocks.AIR.defaultBlockState(), 2);
                cracks.put(nc, -ng);
            }
        }

        /** Hondo maximo del eje por oleada (1..7): al principio apenas una hendidura. */
        private static final double[] DEPTH = {0, 1.0, 1.6, 2.6, 3.6, 5.0, 6.0, 7.0};

        /** Borde de la grieta segun la oleada: end stone y end stone rota, luego piedra oscura del End, al final obsidiana (y llorosa). */
        private BlockState rim(RandomSource r) {
            Palette pal = Palette.get();
            if (level <= 2) return r.nextInt(3) == 0 ? pal.scarCracked : Blocks.END_STONE.defaultBlockState();
            if (level <= 4) return r.nextInt(3) == 0 ? Blocks.OBSIDIAN.defaultBlockState() : pal.scarDark;
            return (r.nextInt(10) < 3 ? Blocks.CRYING_OBSIDIAN : Blocks.OBSIDIAN).defaultBlockState();
        }

        /**
         * Degradado del fondo, del borde (heat 0) al eje (15), cada vez mas "caliente" con las oleadas, solo con piedras
         * del End (1.0.2): end stone -> end stone rota -> umbralith -> obsidiana -> obsidiana llorosa.
         */
        private BlockState scar(int heat, RandomSource r) {
            Palette pal = Palette.get();
            double h = heat / 15.0 * Math.min(1, 0.35 + level * 0.14) + (r.nextDouble() - 0.5) * 0.12;
            if (h < 0.2) return Blocks.END_STONE.defaultBlockState();
            if (h < 0.4) return pal.scarCracked;
            if (h < 0.6) return pal.scarDark;
            if (h < 0.8) return Blocks.OBSIDIAN.defaultBlockState();
            return Blocks.CRYING_OBSIDIAN.defaultBlockState();
        }

        /** Bloques que dejan las grietas (los quita strip al volver a end stone; incluye los de 1.0.2 de mundos viejos). */
        static boolean isScar(BlockState s) {
            Palette pal = Palette.get();
            return s.is(pal.scarCracked.getBlock()) || s.is(pal.scarDark.getBlock()) || s.is(Blocks.OBSIDIAN) || s.is(Blocks.CRYING_OBSIDIAN)
                    || s.is(Blocks.TUFF) || s.is(Blocks.BLACKSTONE) || s.is(Blocks.MAGMA_BLOCK) || s.is(Blocks.COARSE_DIRT);
        }

        /**
         * Cava una columna del valle hasta "depth" (0 = solo cambia el bloque del suelo) bajo su suelo original (guardado
         * la primera vez). El fondo lleva el degradado {@link #scar}; desde la oleada 5 el eje se llena de lava morada.
         */
        private void carve(ServerLevel l, int bx, int bz, int depth, int heat, RandomSource r) {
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
            // 1.0.2g: lo que haya encima (arboles, adornos, raices) se cae entero: nada queda flotando
            if (!cracks.containsKey(col)) dropAbove(l, bx, g0, bz);
            // 1.0.2h: desde la oleada 5 todo el eje de la grieta (calor 7+) es un rio de lava continuo de al menos 2 de hondo
            // (antes salian bloques de lava sueltos donde el hondo llegaba justo a 2); la orilla no se hunde
            boolean axis = level >= 5 && heat >= 7;
            if (axis && depth < 2) depth = 2;
            if (level >= 5 && !axis && depth < 2) depth = 0;
            int floor = g0 - depth;
            // 1.0.5: la superficie de la lava nunca sube respecto a las columnas de la grieta ya abiertas (se abren del centro
            // hacia fuera): el rio baja con el terreno y cae en cascada; en las cuestas arriba se hunde (hasta 6 bajo el suelo)
            int top = g0 - 1;
            if (level >= 5 && depth >= 2) {
                for (int dx = -1; dx <= 1; dx++) for (int dz = -1; dz <= 1; dz++) {
                    long nc = BlockPos.asLong(bx + dx, 0, bz + dz);
                    if ((dx != 0 || dz != 0) && lavaTop.containsKey(nc)) top = Math.min(top, lavaTop.get(nc));
                }
                top = Math.max(top, g0 - 6);
                floor = Math.min(floor, top - 1);
            }
            for (int y = floor + 1; y <= g0; y++) {
                BlockState st = l.getBlockState(p.set(bx, y, bz));
                if (!st.isAir() && !st.is(DpbBlocks.DRAGON_BLOOD.get())) l.setBlock(p, air, 2);
            }
            boolean lava = level >= 5 && depth >= 2;   // toda la grieta abierta (hondo 2+) se llena; la orilla no tiene hueco
            if (lava) {   // lava hasta la superficie del rio (1.0.5: lavaTop)
                lavaTop.put(col, Math.max(floor + 1, top));
                lavaPath.put(col, crackPath - 1);
                for (int y = floor + 1; y <= Math.max(floor + 1, top); y++) {
                    l.setBlock(p.set(bx, y, bz), DpbBlocks.DRAGON_BLOOD.get().defaultBlockState(), 2);
                    // 1.0.2i: si al lado hay una caida (aire o plantas), se cierra con piedra: la lava no queda colgando en el borde
                    for (int[] o : new int[][]{{1, 0}, {-1, 0}, {0, 1}, {0, -1}}) {
                        BlockPos.MutableBlockPos n = new BlockPos.MutableBlockPos(bx + o[0], y, bz + o[1]);
                        // 1.0.5: las columnas de la propia grieta no se tapan (antes salian bloques de obsidiana dentro del rio
                        // y la lava quedaba en escalones): ahi la lava fluye y cae
                        long ncol = BlockPos.asLong(bx + o[0], 0, bz + o[1]);
                        if (lavaTop.containsKey(ncol) || (crackWant != null && crackWant.containsKey(ncol) && (crackWant.get(ncol) >> 4) >= 2)) continue;
                        BlockState ns = l.getBlockState(n);
                        if (ns.is(DpbBlocks.DRAGON_BLOOD.get())) continue;
                        if (ns.isAir() || IslandLayout.isSoft(ns) || !ns.isCollisionShapeFullBlock(l, n))
                            l.setBlock(n, (r.nextInt(3) == 0 ? Blocks.CRYING_OBSIDIAN : Blocks.OBSIDIAN).defaultBlockState(), 2);
                    }
                }
            }
            BlockState fl = l.getBlockState(p.set(bx, floor, bz));
            if (!fl.is(DpbBlocks.DRAGON_BLOOD.get())) l.setBlock(p, lava ? Blocks.END_STONE.defaultBlockState() : scar(heat, r), 2);
            cracks.put(col, g0);
            if (rnd.nextInt(30) == 0) l.sendParticles(ParticleTypes.LARGE_SMOKE, bx + .5, g0 + .5, bz + .5, 3, .3, .3, .3, .02);
        }

        /**
         * 1.0.2g: quita lo construido encima de la columna (troncos, hojas, adornos, cristales...) y todo lo que este unido
         * a ello por encima del suelo, para que nada quede flotando sobre la grieta. No toca suelo, pilares, portal ni escalera.
         */
        private void dropAbove(ServerLevel l, int bx, int g0, int bz) {
            Palette pal = Palette.get();
            java.util.ArrayDeque<BlockPos> q = new java.util.ArrayDeque<>();
            it.unimi.dsi.fastutil.longs.LongOpenHashSet seen = new it.unimi.dsi.fastutil.longs.LongOpenHashSet();
            for (int y = g0 + 1; y <= g0 + 3; y++) q.add(new BlockPos(bx, y, bz));
            int n = 0;
            while (!q.isEmpty() && n < 2500) {
                BlockPos p = q.poll();
                if (!seen.add(p.asLong()) || Math.abs(p.getX() - bx) > 10 || Math.abs(p.getZ() - bz) > 10 || p.getY() > g0 + 30 || p.getY() < g0 - 1) continue;
                BlockState st = l.getBlockState(p);
                if (st.isAir() || st.is(Blocks.END_STONE) || pal.isGardenGround(st) || Pillars.isPillarJunk(st) || isScar(st)
                        || st.is(Blocks.END_PORTAL) || st.is(Blocks.BEDROCK) || ArrivalPlatform.isStair(st) || st.is(DpbBlocks.DRAGON_BLOOD.get())
                        || st.is(Blocks.WATER) || st.is(Blocks.BLUE_STAINED_GLASS)) continue;
                if (p.getY() <= g0 && !(st.is(net.minecraft.tags.BlockTags.LOGS) || st.is(net.minecraft.tags.BlockTags.LEAVES))) continue;
                l.setBlock(p, Blocks.AIR.defaultBlockState(), 2 | 16);
                n++;
                // plantas sueltas: se quitan pero no se sigue por ellas (si no, se iria todo el prado)
                boolean plant = IslandLayout.isSoft(st) && !st.is(net.minecraft.tags.BlockTags.LEAVES);
                if (plant && (p.getX() != bx || p.getZ() != bz)) continue;
                if ((n & 15) == 0) l.sendParticles(new BlockParticleOption(ParticleTypes.BLOCK, st), p.getX() + .5, p.getY() + .5, p.getZ() + .5, 4, .3, .3, .3, 0);
                for (int dx = -1; dx <= 1; dx++) for (int dy = -1; dy <= 1; dy++) for (int dz = -1; dz <= 1; dz++)
                    if (dx != 0 || dy != 0 || dz != 0) q.add(p.offset(dx, dy, dz));
            }
        }

        private boolean crackable(List<net.minecraft.world.level.levelgen.feature.SpikeFeature.EndSpike> spikes, int bx, int bz) {
            double r = Math.sqrt(bx * bx + bz * bz);
            if (r < CenterSpike.RIM + 1.2 || r > IslandLayout.GARDEN_RADIUS - 6) return false;   // 1.0.2i: hasta la fuente
            if (bx > ArrivalPlatform.stairEndX() - 4 && Math.abs(bz) < 7) return false;
            for (var s : spikes) if (Mth.square(bx - s.getCenterX()) + Mth.square(bz - s.getCenterZ()) < Mth.square(IslandLayout.PILLAR_FOOTPRINT + 2)) return false;
            return true;
        }

        // ---------------------------------------------------------------------------------------- 1.0.2g: alisado de la arena

        private int smoothPass, smoothIdx;
        private static final int SMOOTH_COLS_PER_TICK = 3000;

        /** Pasadas de alisado por toda la arena (3 pasadas, SMOOTH_COLS_PER_TICK columnas por tick). */
        private void smooth(ServerLevel l) {
            var spikes = Pillars.spikes(l);
            int end = Math.min(COLS.length, smoothIdx + SMOOTH_COLS_PER_TICK);
            for (; smoothIdx < end; smoothIdx++) {
                if (DIST[smoothIdx] <= CenterSpike.RIM + 1 || DIST[smoothIdx] > IslandLayout.GARDEN_RADIUS - 2) continue;
                smoothCol(l, spikes, COLS[smoothIdx] >> 16, (short) COLS[smoothIdx]);
            }
            if (smoothIdx >= COLS.length) { smoothIdx = 0; smoothPass++; }
        }

        private static int topY(ServerLevel l, int x, int z) {
            return l.getHeight(Heightmap.Types.MOTION_BLOCKING_NO_LEAVES, x, z) - 1;
        }

        /**
         * Quita los dientes y pozos de un bloque del suelo de end stone: una columna mas alta que sus 4 vecinas (o que
         * dos vecinas opuestas sin ninguna mas alta) baja a la mas alta de ellas; una mas baja sube igual. Tambien baja o
         * sube si 6 de sus 8 vecinas estan por debajo o por encima. No toca pilares, escalera ni el borde del portal.
         */
        private void smoothCol(ServerLevel l, List<net.minecraft.world.level.levelgen.feature.SpikeFeature.EndSpike> spikes, int x, int z) {
            for (var sp : spikes)
                if (Mth.square(x - sp.getCenterX()) + Mth.square(z - sp.getCenterZ()) < Mth.square(IslandLayout.PILLAR_FOOTPRINT + 3)) return;
            if (x > ArrivalPlatform.stairEndX() - 4 && Math.abs(z) < 7) return;
            BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
            int g = topY(l, x, z);
            if (g < 30 || !l.getBlockState(p.set(x, g, z)).is(Blocks.END_STONE)) return;
            int[] o = new int[4];
            int[][] d4 = {{1, 0}, {-1, 0}, {0, 1}, {0, -1}};
            for (int i = 0; i < 4; i++) {
                o[i] = topY(l, x + d4[i][0], z + d4[i][1]);
                if (o[i] < 30) return;   // borde de la isla
            }
            int lo = 0, hi = 0, maxLow = Integer.MIN_VALUE, minHigh = Integer.MAX_VALUE;
            for (int v : o) {
                if (v < g) { lo++; maxLow = Math.max(maxLow, v); }
                if (v > g) { hi++; minHigh = Math.min(minHigh, v); }
            }
            int diagLo = 0, diagHi = 0;
            for (int dx = -1; dx <= 1; dx += 2) for (int dz = -1; dz <= 1; dz += 2) {
                int v = topY(l, x + dx, z + dz);
                if (v < g) diagLo++;
                if (v > g) diagHi++;
            }
            boolean ridge = hi == 0 && ((o[0] < g && o[1] < g) || (o[2] < g && o[3] < g));
            boolean trench = lo == 0 && ((o[0] > g && o[1] > g) || (o[2] > g && o[3] > g));
            int target = g;
            if (lo == 4 || ridge || (lo + diagLo >= 6 && hi == 0)) {
                target = maxLow;
                for (int v : o) if (v < g) target = Math.max(target, v);
            } else if (hi == 4 || trench || (hi + diagHi >= 6 && lo == 0)) {
                target = minHigh;
            }
            if (target == g) return;
            BlockState stone = Blocks.END_STONE.defaultBlockState(), air = Blocks.AIR.defaultBlockState();
            if (target < g) {
                for (int y = g; y > target; y--) {
                    BlockState c = l.getBlockState(p.set(x, y, z));
                    if (c.is(Blocks.END_STONE) || isScar(c)) l.setBlock(p, air, 2 | 16);
                }
            } else {
                for (int y = g + 1; y <= target; y++) {
                    BlockState c = l.getBlockState(p.set(x, y, z));
                    if (c.isAir() || IslandLayout.isSoft(c)) l.setBlock(p, stone, 2 | 16);
                }
            }
        }

        // ---------------------------------------------------------------------------------------- final

        /** Pasos del final, uno por tick para repartir el trabajo. true = terminado. */
        private boolean features(ServerLevel l) {
            IslandData d = IslandData.get(l);
            Mode m = effective();
            if (m == Mode.DAMAGE) return cracks(l);
            if (m == Mode.BARREN) {
                if (smoothPass < 3 && d.relief.length == 0) { smooth(l); return false; }   // 1.0.2g: alisado final (1.0.2j: solo sin relieve guardado)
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
                    recordRelief(l);   // 1.0.2j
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
