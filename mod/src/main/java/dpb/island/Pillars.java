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
import net.minecraft.world.phys.Vec3;
import dpb.vfx.DebrisPayload;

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

    /**
     * DPB mod 1.0.43: rehace la jaula de barrotes de las torres que la tienen (pillar_guarded_N): busca barrotes alrededor del
     * cristal, los quita todos y vuelve a poner los de la plantilla con el mismo giro (outward) y con sus conexiones bien
     * calculadas. Arregla barrotes sueltos, flotando o mal girados tras explosiones, regeneraciones o recargas de chunk /
     * ejecutor: servidor (/dpbhook island cages, desde f1/init y f1/regen_one) / forzar: /dpbhook island cages
     */
    public static int fixCages(ServerLevel end) {
        int n = 0;
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        for (EndSpike s : spikes(end)) {
            int cx = s.getCenterX(), cz = s.getCenterZ(), cy = crystalY(s), v = variant(s);
            end.getChunk(new BlockPos(cx, 0, cz));
            java.util.List<BlockPos> old = new java.util.ArrayList<>();
            for (int dx = -5; dx <= 5; dx++) for (int dz = -5; dz <= 5; dz++) for (int y = cy - 4; y <= cy + 8; y++)
                if (end.getBlockState(p.set(cx + dx, y, cz + dz)).is(Blocks.IRON_BARS)) old.add(p.immutable());
            if (old.isEmpty()) continue;
            StructureTemplate t = end.getStructureManager().get(ResourceLocation.fromNamespaceAndPath(Dpb.MODID, "yung/pillar_guarded_" + v)).orElse(null);
            if (t == null) continue;
            for (BlockPos b : old) end.setBlock(b, Blocks.AIR.defaultBlockState(), 2 | 16);
            Rotation rot = outward(s);
            BlockPos top = new BlockPos(cx, TOP_Y, cz);
            Vec3i size = t.getSize();
            BlockPos corner = top.offset(-size.getX() / 2, 0, -size.getZ() / 2);
            StructurePlaceSettings set = new StructurePlaceSettings().setRotation(rot).setRotationPivot(new BlockPos(9, 0, 9));
            java.util.List<BlockPos> put = new java.util.ArrayList<>();
            for (StructureTemplate.StructureBlockInfo bi : t.filterBlocks(corner, set, Blocks.IRON_BARS)) {
                end.setBlock(bi.pos(), bi.state().rotate(rot), 2 | 16);
                put.add(bi.pos());
            }
            for (BlockPos b : put) {
                BlockState st = end.getBlockState(b), up = net.minecraft.world.level.block.Block.updateFromNeighbourShapes(st, end, b);
                if (up != st) end.setBlock(b, up, 2 | 16);
            }
            n++;
        }
        return n;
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

    // ============================================================================================ 1.0.18: torres que revientan

    private static final java.util.ArrayDeque<EndSpike> WRECK = new java.util.ArrayDeque<>();
    /** 1.0.27: espera tras cada torre (ticks hasta la siguiente) y tipo de cada una (-1 = reparto fijo). */
    private static final java.util.ArrayDeque<Integer> WAITS = new java.util.ArrayDeque<>(), KINDS = new java.util.ArrayDeque<>();
    private static int wreckWait, wreckN;

    /**
     * DPB mod 1.0.27: torres que revientan una a una en los ticks "at" (desde ahora) con el tipo "kinds", en el orden de la tirada
     * "seed": el cliente saca el mismo orden (Collections.shuffle con Random(seed)) para enfocar cada torre en su plano.
     * Ejecutor: servidor (DeathBroadcast al morir el dragon) / forzar: matar al dragon
     */
    public static void wreckPlan(ServerLevel end, long seed, int[] at, int[] kinds) {
        WRECK.clear(); WAITS.clear(); KINDS.clear();
        List<EndSpike> l = new java.util.ArrayList<>(spikes(end));
        java.util.Collections.shuffle(l, new java.util.Random(seed));
        for (int i = 0; i < l.size(); i++) {
            WRECK.add(l.get(i));
            KINDS.add(i < kinds.length ? kinds[i] : -1);
            int next = i + 1 < at.length ? at[i + 1] : (i + 1 < l.size() ? at[at.length - 1] + 4 * (i + 2 - at.length) : 0);
            int now = i < at.length ? at[i] : at[at.length - 1] + 4 * (i + 1 - at.length);
            WAITS.add(Math.max(1, next - now));
        }
        wreckWait = Math.max(0, at[0] - 1);
        wreckN = 0;
    }

    /**
     * DPB mod 1.0.18: explosion en el aire sobre el centro (al morir el dragon): onda y destello, y a los 6 ticks las torres
     * revientan hacia fuera, una por tick en orden al azar / ejecutor: servidor / forzar: /dpbhook island wreck
     */
    public static void wreckAll(ServerLevel end) {
        WRECK.clear(); WAITS.clear(); KINDS.clear();
        List<EndSpike> l = new java.util.ArrayList<>(spikes(end));
        java.util.Collections.shuffle(l, new java.util.Random(end.getGameTime()));
        WRECK.addAll(l);
        wreckWait = 6;
        wreckN = 0;
        double y = IslandLayout.CENTER_Y + 45;
        net.neoforged.neoforge.network.PacketDistributor.sendToPlayersInDimension(end, new dpb.vfx.VfxPayload(dpb.vfx.VfxPayload.SHOCKWAVE, 0, 0.5, y, 0.5, 0, IslandLayout.CENTER_Y, 0, 0, 160f, 40, 0, 0));
        for (var p : end.players()) end.playSound(null, p.blockPosition(), net.minecraft.sounds.SoundEvents.GENERIC_EXPLODE.value(), net.minecraft.sounds.SoundSource.HOSTILE, 8f, 0.45f);
    }

    /** DPB mod 1.0.28: las torres que quedan en la cola revientan una por tick (al saltar la muerte) / ejecutor: servidor
     *  (DeathBroadcast.skip) / forzar: saltar la cinematica de muerte */
    public static void wreckRush() {
        int n = WAITS.size();
        WAITS.clear();
        for (int i = 0; i < n; i++) WAITS.add(1);
        wreckWait = Math.min(wreckWait, 1);
    }

    /** Llamado cada tick (Garden.tick): revienta la siguiente torre de la cola. */
    public static void wreckTick(ServerLevel end) {
        if (WRECK.isEmpty()) return;
        if (wreckWait-- > 0) return;
        EndSpike s = WRECK.poll();
        Integer kq = KINDS.poll(), gap = WAITS.poll();   // 1.0.27: plan de la cinematica de muerte
        wreckWait = gap != null ? gap - 1 : 0;
        // reparto fijo de tipos con orden al azar: 4 inclinadas (Pisa), 4 partidas con la punta en el suelo, 2 hechas pedazos
        int kind = kq != null && kq >= 0 ? kq : wreckN < 4 ? 0 : wreckN < 8 ? 1 : 2;
        wreckN++;
        if (kind == 1 && s.getCenterX() > 0 && Math.abs(s.getCenterZ()) < 20) kind = 2;   // la punta no cae sobre la escalera de llegada
        wreck(end, s, kind);
    }

    /** Parte de la torre que se mueve como un bloque: desde yLo hasta yHi (relativos al suelo), girada hacia fuera. */
    private record Part(double lo, double hi, double tilt, double pivotA, double pivotY, double moveA, double moveY) {}

    /**
     * DPB mod 1.0.18: una torre revienta por una explosion que viene del centro. kind 0: se inclina hacia fuera como la torre de
     * Pisa y pierde la punta; 1: se parte y la parte de arriba queda tirada en el suelo hacia fuera; 2: queda un munon y el
     * resto sale en pedazos. En todas, trozos que se quedan flotando hacia fuera, la cara que da al centro mordida y obsidiana
     * llorosa. Los bloques puestos se guardan (IslandData.wreck) para quitarlos en el siguiente combate.
     */
    private static void wreck(ServerLevel l, EndSpike s, int kind) {
        int cx = s.getCenterX(), cz = s.getCenterZ(), gy = IslandLayout.PILLAR_GROUND_Y, R = 12;
        l.getChunk(new BlockPos(cx, 0, cz));
        RandomSource r = RandomSource.create(l.getSeed() ^ (cx * 31L + cz) ^ l.getGameTime());
        for (EndCrystal c : l.getEntitiesOfClass(EndCrystal.class, new AABB(cx - R, gy, cz - R, cx + R, 320, cz + R))) c.discard();
        // material de la torre (con 4 capas bajo el suelo para que la base inclinada no quede hueca)
        java.util.HashMap<Long, BlockState> src = new java.util.HashMap<>();
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        int top = gy;
        for (int dx = -R; dx <= R; dx++) for (int dz = -R; dz <= R; dz++) for (int y = gy - 4; y < 220; y++) {
            BlockState b = l.getBlockState(p.set(cx + dx, y, cz + dz));
            boolean bloom = TowerBloom.isBloom(b) && dx * dx + dz * dz <= 64;
            if (!(isPillarJunk(b) || bloom) || b.is(Blocks.IRON_BARS) || b.is(Blocks.CHAIN) || b.is(Blocks.FIRE)) continue;
            if (b.is(Blocks.BEDROCK)) b = Blocks.OBSIDIAN.defaultBlockState();
            src.put(BlockPos.asLong(dx, y - gy, dz), b);
            if (y > top) top = y;
        }
        for (int dx = -R; dx <= R; dx++) for (int dz = -R; dz <= R; dz++) for (int y = gy + 1; y <= top + 2; y++) {
            BlockState b = l.getBlockState(p.set(cx + dx, y, cz + dz));
            if (isPillarJunk(b) || TowerBloom.isBloom(b)) l.setBlock(p, Blocks.AIR.defaultBlockState(), 2 | 16);
        }
        int h = top - gy;
        if (h < 6) return;
        double ol = Math.max(1, Math.sqrt(cx * cx + cz * cz)), ang = Math.atan2(cz / ol, cx / ol) + (r.nextDouble() - 0.5) * 0.5;
        double ox = Math.cos(ang), oz = Math.sin(ang);
        IslandData data = IslandData.get(l);
        java.util.List<DebrisPayload.Piece> bits = new java.util.ArrayList<>();
        java.util.List<Part> parts = new java.util.ArrayList<>();
        double cut;
        switch (kind) {
            case 0 -> {   // Pisa
                cut = h * (0.78 + r.nextDouble() * 0.12);
                parts.add(new Part(-4, cut, Math.toRadians(9 + r.nextDouble() * 8), 0, 0, 0, 0));
            }
            case 1 -> {   // partida: munon algo inclinado y la parte de arriba tumbada hacia fuera
                cut = h * (0.35 + r.nextDouble() * 0.15);
                parts.add(new Part(-4, cut, Math.toRadians(3 + r.nextDouble() * 4), 0, 0, 0, 0));
                double len = Math.min(h - cut, 34), d0 = 8 + r.nextDouble() * 4;
                int g1 = ground(l, cx + ox * (d0 + 2), cz + oz * (d0 + 2)), g2 = ground(l, cx + ox * (d0 + len), cz + oz * (d0 + len));
                double drop = Mth.clamp(g1 - g2, -12, 12);
                double tilt = Math.PI / 2 + Math.atan2(drop, len);
                parts.add(new Part(cut, cut + len, tilt, 0, cut, d0, g1 - gy + 3.2 - cut));
            }
            default -> {   // munon y pedazos
                cut = h * (0.22 + r.nextDouble() * 0.16);
                parts.add(new Part(-4, cut, Math.toRadians(2 + r.nextDouble() * 4), 0, 0, 0, 0));
            }
        }
        // cara que da al centro: la explosion la muerde y el corte baja hacia dentro, con dientes
        net.minecraft.world.level.levelgen.synth.SimplexNoise nz = new net.minecraft.world.level.levelgen.synth.SimplexNoise(r);
        java.util.function.BiFunction<double[], Part, Boolean> keep = (q, pt) -> {
            double a = q[0], y = q[1], b = q[2];
            double edge = pt.hi + a * 0.55 + nz.getValue(a * 0.4, b * 0.4) * 2.5;
            if (pt.lo > 0) return y >= pt.lo + a * 0.55 + nz.getValue(a * 0.4, b * 0.4) * 2.5 && y < edge;
            if (y > edge) return false;
            for (int k = 0; k < 3; k++) {   // mordiscos en la cara interior
                double by = h * (0.2 + 0.25 * k), dy = y - by, da = a + 4.5;
                if (da * da + dy * dy * 0.5 + b * b * 0.6 < 9 + k * 2) return false;
            }
            return true;
        };
        for (Part pt : parts) place(l, src, pt, keep, cx, cz, gy, ox, oz, r, data);
        // pedazos que salen hacia fuera y se quedan flotando; los de mas arriba, mas lejos
        int chunks = kind == 2 ? 10 + r.nextInt(4) : kind == 0 ? 5 + r.nextInt(3) : 4 + r.nextInt(3);
        double from = kind == 1 ? cut + Math.min(h - cut, 34) : cut;
        for (int k = 0; k < chunks; k++) {
            if (from >= h - 2 && kind != 2) from = cut * 0.6;
            double y0 = from + r.nextDouble() * Math.max(2, h - from), a0 = (r.nextDouble() - 0.5) * 6, b0 = (r.nextDouble() - 0.5) * 6;
            double rad = 1.6 + r.nextDouble() * 2.2;
            double dist = 6 + r.nextDouble() * 16 + y0 * 0.25, up = -2 + r.nextDouble() * 9;
            double side = (r.nextDouble() - 0.5) * 10;
            double tilt = Math.toRadians(15 + r.nextDouble() * 60);
            double ty = Math.max(y0 + up, ground(l, cx + ox * (a0 + dist), cz + oz * (a0 + dist)) - gy + 6);
            Part pt = new Part(y0 - rad, y0 + rad, tilt, a0, y0, a0 + dist, ty - y0);
            final double fa = a0, fy = y0, fb = b0, fr = rad;
            place(l, src, pt, (q, x) -> {
                double da = q[0] - fa, dy = q[1] - fy, db = q[2] - fb;
                return da * da + dy * dy + db * db < fr * fr * (0.75 + 0.5 * (nz.getValue(q[0] * 0.5, q[1] * 0.5) + 1) / 2);
            }, cx + (int) Math.round(-oz * side), cz + (int) Math.round(ox * side), gy, ox, oz, r, data);
        }
        // trozos sueltos que salen volando (visual) desde la cara del centro
        for (int i = 0; i < 70; i++) {
            double y = gy + 3 + r.nextDouble() * h, sp = 0.6 + r.nextDouble() * 1.4, aa = ang + (r.nextDouble() - 0.5) * 1.6;
            bits.add(new DebrisPayload.Piece(new Vec3(cx + 0.5 - ox * 3, y, cz + 0.5 - oz * 3), new Vec3(Math.cos(aa) * sp, 0.2 + r.nextDouble() * 0.8, Math.sin(aa) * sp),
                    r.nextInt(3) == 0 ? Blocks.CRYING_OBSIDIAN.defaultBlockState() : Blocks.OBSIDIAN.defaultBlockState(), 0.5f + r.nextFloat() * 1.1f, 60 + r.nextInt(50)));
        }
        net.neoforged.neoforge.network.PacketDistributor.sendToPlayersInDimension(l, new DebrisPayload(bits));
        net.neoforged.neoforge.network.PacketDistributor.sendToPlayersInDimension(l, new dpb.vfx.VfxPayload(dpb.vfx.VfxPayload.FLASH, 0, cx + 0.5 - ox * 4, gy + h * 0.5, cz + 0.5 - oz * 4, 0, 0, 0, 0xD060FF, 26f, 14, 0, 0));
        l.playSound(null, new BlockPos(cx, gy + 20, cz), net.minecraft.sounds.SoundEvents.GENERIC_EXPLODE.value(), net.minecraft.sounds.SoundSource.HOSTILE, 8f, 0.6f);
        data.setDirty();
    }

    private static int ground(ServerLevel l, double x, double z) {
        int g = IslandLayout.groundY(l, Mth.floor(x), Mth.floor(z), 120);
        return g == Integer.MIN_VALUE ? IslandLayout.PILLAR_GROUND_Y : g;
    }

    /**
     * Coloca una parte girada: para cada hueco de destino se busca de donde viene (giro inverso), asi no quedan agujeros.
     * Coordenadas locales: a = hacia fuera, y = sobre el suelo, b = de lado. Solo pone bloques en aire o plantas.
     */
    private static void place(ServerLevel l, java.util.Map<Long, BlockState> src, Part pt, java.util.function.BiFunction<double[], Part, Boolean> keep,
                              int cx, int cz, int gy, double ox, double oz, RandomSource r, IslandData data) {
        double c = Math.cos(pt.tilt), s = Math.sin(pt.tilt);
        // caja de destino: esquinas de la parte giradas
        double minA = 1e9, maxA = -1e9, minY = 1e9, maxY = -1e9;
        for (double a : new double[]{-8, 8}) for (double y : new double[]{pt.lo, pt.hi}) {
            double ra = a - pt.pivotA, ry = y - pt.pivotY;
            double ta = ra * c + ry * s + pt.moveA, ty = -ra * s + ry * c + pt.pivotY + pt.moveY;
            minA = Math.min(minA, ta); maxA = Math.max(maxA, ta); minY = Math.min(minY, ty); maxY = Math.max(maxY, ty);
        }
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        double[] q = new double[3];
        for (int ta = (int) Math.floor(minA) - 1; ta <= Math.ceil(maxA) + 1; ta++)
            for (int tb = -9; tb <= 9; tb++)
                for (int ty = (int) Math.floor(minY) - 1; ty <= Math.ceil(maxY) + 1; ty++) {
                    double ra = ta + 0.5 - pt.moveA, ry = ty + 0.5 - pt.pivotY - pt.moveY;
                    double sa = ra * c - ry * s + pt.pivotA, sy = ra * s + ry * c + pt.pivotY;
                    q[0] = sa; q[1] = sy; q[2] = tb + 0.5;
                    if (sy < pt.lo - 0.5 || sy > pt.hi + 0.5 || !keep.apply(q, pt)) continue;
                    // local (a, b) -> mundo
                    double wa = sa, wb = q[2];
                    int sx = Mth.floor(wa * ox - wb * oz + 0.5), sz = Mth.floor(wa * oz + wb * ox + 0.5);
                    BlockState b = src.get(BlockPos.asLong(sx, Mth.floor(sy), sz));
                    if (b == null) continue;
                    int wx = cx + Mth.floor(ta * ox - (tb + 0.5) * oz + 0.5), wz = cz + Mth.floor(ta * oz + (tb + 0.5) * ox + 0.5), wy = gy + ty;
                    if (wy <= l.getMinBuildHeight()) continue;
                    BlockState old = l.getBlockState(p.set(wx, wy, wz));
                    if (!IslandLayout.isSoft(old)) continue;
                    if (b.is(Blocks.OBSIDIAN) && r.nextFloat() < 0.3f) b = Blocks.CRYING_OBSIDIAN.defaultBlockState();
                    l.setBlock(p, b, 2 | 16);
                    data.wreck.add(p.asLong());
                }
    }

    /** 1.0.18: quita los bloques que dejaron las torres destrozadas (los guardados) antes de poner pilares nuevos. */
    private static void clearWreck(ServerLevel end) {
        IslandData d = IslandData.get(end);
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        for (long k : d.wreck) {
            p.set(k);
            BlockState s = end.getBlockState(p);
            if (isPillarJunk(s) || TowerBloom.isBloom(s)) end.setBlock(p, Blocks.AIR.defaultBlockState(), 2 | 16);
        }
        d.wreck.clear();
        d.setDirty();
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
        WRECK.clear(); WAITS.clear(); KINDS.clear();
        clearWreck(end);   // 1.0.18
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
