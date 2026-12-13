package dpb.island;

import dpb.vfx.VfxPayload;
import dpb.block.DpbBlocks;
import dpb.vfx.DebrisPayload;
import net.minecraft.core.BlockPos;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.sounds.SoundEvents;
import net.minecraft.sounds.SoundSource;
import net.minecraft.util.Mth;
import net.minecraft.util.RandomSource;
import net.minecraft.world.level.block.Blocks;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.network.PacketDistributor;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/**
 * DPB mod 1.0.18: THE FINAL ROAR rompe la isla poco a poco. Fracturas secas (sin Dragon Blood) que nacen en un punto al azar y
 * corren en zigzag hacia los dos lados con ramas, arrancando trozos de suelo; cada vez mas seguidas y mas largas durante el
 * minuto, y en la segunda mitad tambien crateres. Es dano de superficie (2-5 bloques). Las columnas rotas se guardan en
 * {@link IslandData#broken} y {@link #restore} las rellena (muerte del dragon, derrota o cualquier cambio de la isla).
 * DPB mod 1.0.27: ademas, unas pocas grietas grandes desde el centro hacia fuera (greatCrack) y pedazos grandes del borde que se
 * agrietan, tiemblan 3 s (tiempo para saltar) y caen enteros al vacio inclinandose hacia fuera (edge -> vfx.client.IsleFall).
 * Forzar: /dpb skip roar; /dpbhook island greatcrack | edgefall
 */
public final class IslandBreak {
    private record Step(int x, int z, int depth) {}

    /** Fractura abierta en parte: sus columnas en orden desde el punto donde nace. */
    private static final class Crack {
        final List<Step> steps = new ArrayList<>();
        int at;
        int speed;
        boolean blood;   // 1.0.30: deja sangre de dragon en el fondo
    }

    /** DPB mod 1.0.30: sangre de dragon que dejaron las grietas del Final Roar (se quita en restore) */
    private static final List<BlockPos> BLOOD = new ArrayList<>();
    private static long nextFlare;

    private static final List<Crack> OPEN = new ArrayList<>();
    /** Columnas rotas como maximo: la isla queda danada, no desaparece. */
    private static final int MAX_COLUMNS = 9000;

    private IslandBreak() {}

    /** Cada tick del Final Roar suspendido: h = ticks transcurridos de los limit del minuto. */
    // DPB mod 1.0.27: + grietas grandes (h 120/380/640/900) y bordes que caen desde h 220 / ejecutor: FinalRoar / forzar: /dpb skip roar
    public static void tick(ServerLevel l, int h, int limit) {
        float f = Mth.clamp(h / (float) limit, 0, 1);
        RandomSource r = l.random;
        if (h <= 1) { nextEdge = 220; edges = 0; }
        if (h < limit && columns < MAX_COLUMNS && r.nextFloat() < (2 + 6 * f) / 40f) fracture(l, r, f);   // 1.0.30: mas grietas (antes (1+4f)/40)
        if (h < limit && f > 0.5f && columns < MAX_COLUMNS && r.nextFloat() < 0.012f * f) crater(l, r, f);
        if (h < limit && (h == 120 || h == 380 || h == 640 || h == 900)) greatCrack(l, r, f);
        if (h >= nextEdge && h < limit - 80 && edges < 14 && FALLS.size() < 3) {
            if (edgeStart(l, r, f)) edges++;
            nextEdge = h + 140 - (int) (80 * f) + r.nextInt(40);
        }
        advance(l);
    }

    private static int columns;
    private static long lastAdvance = -1;

    /** Avanza las fracturas abiertas. */
    public static void advance(ServerLevel l) {
        if (l.getGameTime() == lastAdvance) return;   // 1.0.27: tambien desde Garden.tick (forzado fuera del Final Roar): una vez por tick
        lastAdvance = l.getGameTime();
        fallTick(l);
        bloodFlares(l);
        if (OPEN.isEmpty()) return;
        List<DebrisPayload.Piece> bits = new ArrayList<>();
        for (Iterator<Crack> it = OPEN.iterator(); it.hasNext(); ) {
            Crack c = it.next();
            Step s = null;
            for (int i = 0; i < c.speed && c.at < c.steps.size(); i++) {
                open(l, s = c.steps.get(c.at++), bits);
                if (c.blood && s.depth >= 2 && l.random.nextInt(3) == 0) bleed(l, s.x, s.z);
            }
            if (s != null && l.getGameTime() % 3 == 0)
                l.playSound(null, s.x, 64, s.z, SoundEvents.DEEPSLATE_BREAK, SoundSource.HOSTILE, 3f, 0.5f + l.random.nextFloat() * 0.3f);
            if (c.at >= c.steps.size()) it.remove();
        }
        if (!bits.isEmpty()) PacketDistributor.sendToPlayersInDimension(l, new DebrisPayload(bits));
    }

    private static boolean allowed(ServerLevel l, int x, int z) { return allowed(l, x, z, false); }

    /** 1.0.27: edge = pedazo del borde (sin limite de radio). */
    private static boolean allowed(ServerLevel l, int x, int z, boolean edge) {
        double d = IslandLayout.dist(x, z);
        if (d < CenterSpike.RIM + 5 || !edge && d > IslandLayout.GARDEN_RADIUS - 2 || x > ArrivalPlatform.stairEndX() - 4 && Math.abs(z) < 7) return false;
        for (var sp : Pillars.spikes(l))
            if (Mth.square(x - sp.getCenterX()) + Mth.square(z - sp.getCenterZ()) < Mth.square(IslandLayout.PILLAR_FOOTPRINT + 1)) return false;
        return true;
    }

    /** Fractura nueva: dos brazos opuestos en zigzag con ramas cortas. */
    public static void fracture(ServerLevel l, RandomSource r, float f) {
        double a = r.nextDouble() * Math.PI * 2, d = 12 + Math.sqrt(r.nextDouble()) * (IslandLayout.GARDEN_RADIUS - 16);
        double x = Math.cos(a) * d, z = Math.sin(a) * d, dir = r.nextDouble() * Math.PI * 2;
        Crack c = new Crack();
        c.speed = 4 + (int) (f * 5);
        c.blood = r.nextFloat() < 0.3f;
        List<Step> one = new ArrayList<>(), two = new ArrayList<>();
        int len = 9 + (int) (f * 20) + r.nextInt(12);
        arm(r, x, z, dir, len, 1.0 + f * 0.9, one, 0);
        arm(r, x, z, dir + Math.PI + (r.nextDouble() - 0.5) * 0.7, len, 1.0 + f * 0.9, two, 0);
        for (int i = 0; i < Math.max(one.size(), two.size()); i++) {   // los dos lados a la vez
            if (i < one.size()) c.steps.add(one.get(i));
            if (i < two.size()) c.steps.add(two.get(i));
        }
        OPEN.add(c);
        l.playSound(null, x, 64, z, SoundEvents.GENERIC_EXPLODE.value(), SoundSource.HOSTILE, 2.5f, 1.4f);
    }

    private static void arm(RandomSource r, double x, double z, double dir, int len, double width, List<Step> out, int lvl) {
        double turn = dir;
        for (int i = 0; i < len; i++) {
            if (i % 3 == 0) turn = dir + (r.nextDouble() - 0.5) * 1.7;   // quiebros secos, no curvas
            x += Math.cos(turn); z += Math.sin(turn);
            double u = 1 - i / (double) len, w = width * u;
            int rad = (int) Math.ceil(w);
            for (int dx = -rad; dx <= rad; dx++) for (int dz = -rad; dz <= rad; dz++) {
                double q = Math.sqrt(dx * dx + dz * dz);
                if (q > w + 0.35) continue;
                out.add(new Step(Mth.floor(x) + dx, Mth.floor(z) + dz, Math.max(1, (int) Math.round((1 + 3.5 * u) * (1 - 0.45 * q / (w + 0.35))))));
            }
            if (lvl < 2 && r.nextFloat() < 0.11f) arm(r, x, z, turn + (r.nextBoolean() ? 1 : -1) * (0.7 + r.nextDouble() * 0.6), Math.max(3, (int) (len * u * 0.45)), width * 0.6, out, lvl + 1);
        }
    }

    /** El suelo revienta: crater irregular y fracturas cortas alrededor. */
    private static void crater(ServerLevel l, RandomSource r, float f) {
        double a = r.nextDouble() * Math.PI * 2, d = 16 + Math.sqrt(r.nextDouble()) * (IslandLayout.GARDEN_RADIUS - 24);
        int cx = Mth.floor(Math.cos(a) * d), cz = Mth.floor(Math.sin(a) * d);
        double rad = 2.5 + r.nextDouble() * 2 * f;
        Crack c = new Crack();
        c.speed = 60;
        for (int dx = -5; dx <= 5; dx++) for (int dz = -5; dz <= 5; dz++) {
            double q = Math.sqrt(dx * dx + dz * dz) + r.nextDouble() * 0.9;
            if (q < rad) c.steps.add(new Step(cx + dx, cz + dz, 1 + (int) ((1 - q / rad) * 4)));
        }
        for (int k = 0, n = 4 + r.nextInt(3); k < n; k++)
            arm(r, cx, cz, k * Math.PI * 2 / n + r.nextDouble() * 0.6, 8 + r.nextInt(8), 0.8, c.steps, 1);
        OPEN.add(c);
        l.playSound(null, cx, 64, cz, SoundEvents.GENERIC_EXPLODE.value(), SoundSource.HOSTILE, 4f, 0.6f);
    }

    private static void open(ServerLevel l, Step s, List<DebrisPayload.Piece> bits) {
        if (!allowed(l, s.x, s.z, s.depth == EDGE_LINE) || !l.hasChunk(s.x >> 4, s.z >> 4)) return;
        int g = IslandLayout.groundY(l, s.x, s.z, 100);
        if (g == Integer.MIN_VALUE || g < 45) return;
        IslandData d = IslandData.get(l);
        long col = BlockPos.asLong(s.x, 0, s.z);
        int was = d.broken.getOrDefault(col, g);   // altura original
        int floor = was - Math.min(5, s.depth);
        if (g <= floor) return;
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos(s.x, g, s.z);
        for (int y = g + 1; y <= g + 4; y++) {   // lo que hubiera encima (plantas, cristales, fuego) cae con el suelo
            BlockState up = l.getBlockState(p.setY(y));
            if (up.isAir()) continue;
            if (!IslandLayout.isSoft(up) && !TowerBloom.isBloom(up) && !(up.getBlock() instanceof net.minecraft.world.level.block.BaseFireBlock)) return;
            l.setBlock(p, Blocks.AIR.defaultBlockState(), 2 | 16);
        }
        BlockState top = l.getBlockState(p.setY(g));
        for (int y = g; y > floor; y--) {
            if (!IslandLayout.isGround(l.getBlockState(p.setY(y)))) break;
            if (l.getBlockState(p.setY(y - 1)).isAir()) break;   // nunca atraviesa la isla
            l.setBlock(p.setY(y), Blocks.AIR.defaultBlockState(), 2 | 16);
        }
        if (!d.broken.containsKey(col)) { d.broken.put(col, was); columns = d.broken.size(); d.setDirty(); }
        if (bits.size() < 26 && l.random.nextInt(3) == 0) {
            var r = l.random;
            bits.add(new DebrisPayload.Piece(new Vec3(s.x + 0.5, g + 0.8, s.z + 0.5),
                    new Vec3((r.nextDouble() - 0.5) * 0.35, 0.35 + r.nextDouble() * 0.55, (r.nextDouble() - 0.5) * 0.35), top, 0.35f + r.nextFloat() * 0.6f, 50 + r.nextInt(30)));
        }
    }

    /** DPB mod 1.0.30: llena de sangre de dragon el fondo de esa columna de grieta / ejecutor: advance (grietas con blood) / forzar: /dpb skip roar */
    private static void bleed(ServerLevel l, int x, int z) {
        if (BLOOD.size() > 400) return;
        int g = IslandLayout.groundY(l, x, z, 100);
        if (g == Integer.MIN_VALUE || g < 45) return;
        BlockPos p = new BlockPos(x, g + 1, z);
        if (!l.getBlockState(p).isAir() || !l.getBlockState(p.above()).isAir()) return;
        l.setBlock(p, DpbBlocks.DRAGON_BLOOD.get().defaultBlockState(), 3);
        BLOOD.add(p);
    }

    /**
     * DPB mod 1.0.30: la sangre de las grietas del Final Roar salpica mucho y suelta llamaradas (verticales o en arco hacia otra
     * sangre) que queman / ejecutor: advance (cada tick) / forzar: /dpb skip roar y esperar a que se abran grietas
     */
    private static void bloodFlares(ServerLevel l) {
        if (BLOOD.isEmpty()) return;
        long now = l.getServer().getTickCount();
        RandomSource r = l.random;
        if (now % 4 == 0) {   // salpicaduras
            BlockPos p = BLOOD.get(r.nextInt(BLOOD.size()));
            if (l.getBlockState(p).is(DpbBlocks.DRAGON_BLOOD.get()))
                PacketDistributor.sendToPlayersInDimension(l, new VfxPayload(VfxPayload.PUFF, 0, p.getX() + 0.5, p.getY() + 0.9, p.getZ() + 0.5,
                        0.4, 0.2, 0.4, r.nextBoolean() ? 0xB04CFF : 0xFF5AD8, 0.5f + r.nextFloat() * 0.4f, 14, r.nextBoolean() ? 3 : 1, 0.45f));
        }
        if (now < nextFlare) return;
        nextFlare = now + 6 + r.nextInt(12);
        BlockPos pa = BLOOD.get(r.nextInt(BLOOD.size()));
        if (!l.getBlockState(pa).is(DpbBlocks.DRAGON_BLOOD.get())) { BLOOD.remove(pa); return; }
        Vec3 a = new Vec3(pa.getX() + 0.5, pa.getY() + 0.9, pa.getZ() + 0.5), b = null;
        for (int i = 0; i < 20 && b == null && r.nextBoolean(); i++) {
            BlockPos pb = BLOOD.get(r.nextInt(BLOOD.size()));
            double d = Math.sqrt(pb.distSqr(pa));
            if (d > 7 && d < 34 && l.getBlockState(pb).is(DpbBlocks.DRAGON_BLOOD.get())) b = new Vec3(pb.getX() + 0.5, pb.getY() + 0.9, pb.getZ() + 0.5);
        }
        double h;
        int go;
        if (b == null) { h = 9 + r.nextInt(12); go = 0; b = a.add(0, h, 0); CrackFlares.burn(a, now + 4, now + 30, h); }
        else {
            double d = a.distanceTo(b);
            h = 6 + d * 0.4; go = (int) (14 + d * 0.7);
            CrackFlares.burn(a, now + 2, now + 12, 4); CrackFlares.burn(b, now + go, now + go + 14, 4);
        }
        PacketDistributor.sendToPlayersInDimension(l, new VfxPayload(VfxPayload.BATTLEFX, 0, a.x, a.y, a.z, b.x, b.y, b.z,
                r.nextBoolean() ? 0xB04CFF : 0xE070FF, (float) h, go, 0, 0));
        l.playSound(null, a.x, a.y, a.z, SoundEvents.FIRECHARGE_USE, SoundSource.HOSTILE, 2.2f, 0.5f + r.nextFloat() * 0.2f);
        l.playSound(null, a.x, a.y, a.z, SoundEvents.LAVA_POP, SoundSource.HOSTILE, 2.5f, 0.5f);
    }

    /** Rellena de golpe todo lo que rompio el Final Roar. No hace nada si no hay nada roto. */
    public static void restore(ServerLevel l) {
        OPEN.clear();
        FALLS.clear();   // 1.0.27
        for (BlockPos b : BLOOD)   // 1.0.30: la sangre de las grietas (y lo que haya corrido alrededor) se va
            for (BlockPos q : BlockPos.betweenClosed(b.offset(-3, -2, -3), b.offset(3, 1, 3)))
                if (l.getBlockState(q).is(DpbBlocks.DRAGON_BLOOD.get())) l.setBlock(q, Blocks.AIR.defaultBlockState(), 2 | 16);
        BLOOD.clear();
        columns = 0;
        IslandData d = IslandData.get(l);
        if (d.broken.isEmpty()) { d.low.clear(); return; }
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        BlockState stone = Blocks.END_STONE.defaultBlockState();
        for (var en : d.broken.long2IntEntrySet()) {
            int x = BlockPos.getX(en.getLongKey()), z = BlockPos.getZ(en.getLongKey());
            int lo = Math.min(en.getIntValue() - 5, d.low.getOrDefault(en.getLongKey(), Integer.MAX_VALUE));   // 1.0.27: bordes caidos enteros
            for (int y = lo; y <= en.getIntValue(); y++) {
                BlockState s = l.getBlockState(p.set(x, y, z));
                if (s.isAir() || IslandLayout.isSoft(s) || s.getBlock() instanceof net.minecraft.world.level.block.BaseFireBlock) l.setBlock(p, stone, 2 | 16);
            }
        }
        d.broken.clear();
        d.low.clear();
        d.setDirty();
    }

    // ============================================================================ DPB mod 1.0.27: grietas grandes y bordes que caen

    /** Profundidad marcada de los pasos de la linea de corte de un borde (se permiten fuera del radio del jardin). */
    private static final int EDGE_LINE = 2;
    /** Ticks que tiembla un borde agrietado antes de caer: tiempo para saltar. */
    private static final int WARN = 60;
    private static int nextEdge = 220, edges;

    /** Borde agrietado que va a caer: columnas, bisagra (lado de dentro) y direccion hacia fuera. */
    private static final class Fall {
        final it.unimi.dsi.fastutil.longs.LongOpenHashSet cols = new it.unimi.dsi.fastutil.longs.LongOpenHashSet();
        final List<Step> line = new ArrayList<>();
        double cx, cz;
        int px, pz, wait = WARN;
        float ox, oz;
    }

    private static final List<Fall> FALLS = new ArrayList<>();

    /**
     * DPB mod 1.0.27: grieta grande que nace junto a la fuente y corre hacia fuera, ancha y honda, con un estallido y temblor
     * / ejecutor: FinalRoar (h 120, 380, 640, 900) / forzar: /dpbhook island greatcrack
     */
    public static void greatCrack(ServerLevel l, RandomSource r, float f) {
        double a = r.nextDouble() * Math.PI * 2, d0 = CenterSpike.RIM + 7;
        Crack c = new Crack();
        c.speed = 7;
        arm(r, Math.cos(a) * d0, Math.sin(a) * d0, a + (r.nextDouble() - 0.5) * 0.4, 60 + r.nextInt(30), 2.6 + f, c.steps, 0);
        OPEN.add(c);
        l.playSound(null, 0, 64, 0, SoundEvents.GENERIC_EXPLODE.value(), SoundSource.HOSTILE, 6f, 0.45f);
        PacketDistributor.sendToPlayersInDimension(l, new dpb.vfx.VfxPayload(dpb.vfx.VfxPayload.SHAKE, 0, 0, 0, 0, 0, 0, 0, 0, 0.8f, 26, 0, 0));
    }

    /** Distancia del borde de la isla en el angulo a (ultima columna con suelo), o -1. */
    private static double edgeAt(ServerLevel l, double a) {
        for (int d = 180; d >= 60; d--) {
            int x = Mth.floor(Math.cos(a) * d), z = Mth.floor(Math.sin(a) * d);
            if (!l.hasChunk(x >> 4, z >> 4)) continue;
            if (l.getHeight(net.minecraft.world.level.levelgen.Heightmap.Types.MOTION_BLOCKING_NO_LEAVES, x, z) > 30) return d;
        }
        return -1;
    }

    /**
     * DPB mod 1.0.27: elige un pedazo del borde (arco de 10-22 bloques, 6-14 de fondo, corte irregular) y abre su linea de corte;
     * a los WARN ticks cae entero (fallTick -> drop) / ejecutor: FinalRoar / forzar: /dpbhook island edgefall
     */
    public static boolean edgeStart(ServerLevel l, RandomSource r, float f) {
        for (int tries = 0; tries < 10; tries++) {
            double a = r.nextDouble() * Math.PI * 2, e = edgeAt(l, a);
            if (e < 70) continue;
            double half = (5 + r.nextDouble() * 4 + 3 * f) / e, depth = 6 + r.nextDouble() * 4 + 4 * f;
            double ph = r.nextDouble() * 10, cx = Math.cos(a), cz = Math.sin(a);
            if (cx * e > ArrivalPlatform.stairEndX() - 16 && Math.abs(cz * e) < 16 + half * e) continue;   // nunca la escalera de llegada
            boolean busy = false;
            for (Fall o : FALLS) if (Mth.square(o.cx - cx * e) + Mth.square(o.cz - cz * e) < 40 * 40) busy = true;
            if (busy) continue;
            Fall fa = new Fall();
            int R = (int) Math.ceil(half * e + 4);
            int bx = Mth.floor(cx * (e - depth * 0.5)), bz = Mth.floor(cz * (e - depth * 0.5));
            int span = (int) Math.ceil(depth + R + 4);
            for (int x = bx - span; x <= bx + span; x++) for (int z = bz - span; z <= bz + span; z++) {
                double th = Math.atan2(z + 0.5, x + 0.5), dth = Mth.wrapDegrees(Math.toDegrees(th - a)) * Mth.DEG_TO_RAD;
                double d = IslandLayout.dist(x + 0.5, z + 0.5);
                double side = half * (1 + 0.18 * Math.sin(d * 0.9 + ph));                         // lados mordidos, no rectos
                double in = e - depth * (0.8 + 0.2 * Math.sin(th * e * 0.35 + ph)) + Math.sin(th * e * 1.3 + ph * 2) * 0.9;
                if (Math.abs(dth) > side || d < in || d > e + 6) continue;
                if (!allowed(l, x, z, true) || !l.hasChunk(x >> 4, z >> 4)) continue;
                if (l.getHeight(net.minecraft.world.level.levelgen.Heightmap.Types.MOTION_BLOCKING_NO_LEAVES, x, z) <= 30) continue;
                fa.cols.add(BlockPos.asLong(x, 0, z));
            }
            if (fa.cols.size() < 30) continue;
            double in0 = e - depth;
            fa.cx = cx * e; fa.cz = cz * e; fa.ox = (float) cx; fa.oz = (float) cz;
            fa.px = Mth.floor(cx * in0); fa.pz = Mth.floor(cz * in0);
            // linea de corte: columnas del pedazo con algun vecino que no es del pedazo y esta mas hacia dentro
            for (long col : fa.cols) {
                int x = BlockPos.getX(col), z = BlockPos.getZ(col);
                long inner = BlockPos.asLong(Mth.floor(x + 0.5 - cx * 1.2), 0, Mth.floor(z + 0.5 - cz * 1.2));
                if (!fa.cols.contains(inner)) fa.line.add(new Step(x, z, EDGE_LINE));
            }
            fa.line.sort((p, q) -> Double.compare(Math.atan2(p.z, p.x), Math.atan2(q.z, q.x)));
            Crack c = new Crack();
            c.speed = Math.max(1, fa.line.size() / 20);
            c.steps.addAll(fa.line);
            OPEN.add(c);
            FALLS.add(fa);
            l.playSound(null, fa.cx, 64, fa.cz, SoundEvents.DEEPSLATE_BREAK, SoundSource.HOSTILE, 5f, 0.4f);
            return true;
        }
        return false;
    }

    /** Bordes agrietados: retumban, sueltan polvo por la grieta, tiemblan a quien este cerca y al acabar la espera caen. */
    private static void fallTick(ServerLevel l) {
        for (Iterator<Fall> it = FALLS.iterator(); it.hasNext(); ) {
            Fall fa = it.next();
            fa.wait--;
            if (fa.wait % 8 == 0 && !fa.line.isEmpty()) {
                List<DebrisPayload.Piece> bits = new ArrayList<>();
                var r = l.random;
                for (int i = 0; i < 6; i++) {
                    Step s = fa.line.get(r.nextInt(fa.line.size()));
                    int g = IslandLayout.topSolidY(l, s.x, s.z, 110);
                    if (g == Integer.MIN_VALUE) continue;
                    bits.add(new DebrisPayload.Piece(new Vec3(s.x + 0.5, g + 0.9, s.z + 0.5), new Vec3((r.nextDouble() - 0.5) * 0.2, 0.25 + r.nextDouble() * 0.3, (r.nextDouble() - 0.5) * 0.2),
                            Blocks.END_STONE.defaultBlockState(), 0.25f + r.nextFloat() * 0.3f, 30 + r.nextInt(20)));
                }
                if (!bits.isEmpty()) PacketDistributor.sendToPlayersInDimension(l, new DebrisPayload(bits));
                l.playSound(null, fa.cx, 64, fa.cz, fa.wait % 16 == 0 ? SoundEvents.DEEPSLATE_BREAK : SoundEvents.GRAVEL_BREAK, SoundSource.HOSTILE, 4f, 0.35f + l.random.nextFloat() * 0.2f);
            }
            if (fa.wait == WARN - 1 || fa.wait == WARN / 2)
                for (var p : l.players())
                    if (Mth.square(p.getX() - fa.cx) + Mth.square(p.getZ() - fa.cz) < 26 * 26)
                        PacketDistributor.sendToPlayer(p, new dpb.vfx.VfxPayload(dpb.vfx.VfxPayload.SHAKE, 0, 0, 0, 0, 0, 0, 0, 0, 0.45f, WARN / 2 + 2, 0, 0));
            if (fa.wait <= 0) { drop(l, fa); it.remove(); }
        }
    }

    /** Quita el pedazo de golpe (se guarda para restore) y manda sus bloques visibles al cliente, que lo deja caer. */
    private static void drop(ServerLevel l, Fall fa) {
        IslandData d = IslandData.get(l);
        java.util.HashMap<Long, BlockState> got = new java.util.HashMap<>();
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        int minY = Integer.MAX_VALUE;
        for (long col : fa.cols) {
            int x = BlockPos.getX(col), z = BlockPos.getZ(col);
            int top = l.getHeight(net.minecraft.world.level.levelgen.Heightmap.Types.WORLD_SURFACE, x, z) - 1;
            int g = IslandLayout.groundY(l, x, z, top), lo = Integer.MAX_VALUE;
            boolean found = false;
            for (int y = top; y > top - 56 && y > l.getMinBuildHeight(); y--) {
                BlockState b = l.getBlockState(p.set(x, y, z));
                if (b.isAir()) { if (found) break; continue; }
                if (b.is(Blocks.BEDROCK) || b.is(Blocks.END_PORTAL) || b.is(Blocks.END_PORTAL_FRAME) || b.is(Blocks.OBSIDIAN)) continue;
                if (IslandLayout.isGround(b)) found = true;
                got.put(BlockPos.asLong(x, y, z), b);
                lo = Math.min(lo, y);
            }
            if (lo == Integer.MAX_VALUE) continue;
            minY = Math.min(minY, lo);
            if (g != Integer.MIN_VALUE && !d.broken.containsKey(col)) d.broken.put(col, g);
            if (g != Integer.MIN_VALUE) d.low.put(col, Math.min(lo, d.low.getOrDefault(col, Integer.MAX_VALUE)));
        }
        if (got.isEmpty()) return;
        for (long k : got.keySet()) l.setBlock(p.set(BlockPos.getX(k), BlockPos.getY(k), BlockPos.getZ(k)), Blocks.AIR.defaultBlockState(), 2 | 16);
        columns = d.broken.size();
        d.setDirty();
        // solo los bloques con alguna cara al aire (los de dentro no se ven); los de arriba primero
        List<Long> shell = new ArrayList<>();
        for (long k : got.keySet()) {
            int x = BlockPos.getX(k), y = BlockPos.getY(k), z = BlockPos.getZ(k);
            if (!got.containsKey(BlockPos.asLong(x + 1, y, z)) || !got.containsKey(BlockPos.asLong(x - 1, y, z)) || !got.containsKey(BlockPos.asLong(x, y + 1, z))
                    || !got.containsKey(BlockPos.asLong(x, y - 1, z)) || !got.containsKey(BlockPos.asLong(x, y, z + 1)) || !got.containsKey(BlockPos.asLong(x, y, z - 1))) shell.add(k);
        }
        shell.sort((a, b) -> Integer.compare(BlockPos.getY(b), BlockPos.getY(a)));
        int n = Math.min(dpb.vfx.IsleFallPayload.MAX, shell.size());
        int[] rel = new int[n], st = new int[n];
        int py = minY;
        for (int i = 0; i < n; i++) {
            long k = shell.get(i);
            int dx = BlockPos.getX(k) - fa.px, dy = BlockPos.getY(k) - py, dz = BlockPos.getZ(k) - fa.pz;
            if (Math.abs(dx) > 120 || dy > 120 || Math.abs(dz) > 120) continue;
            rel[i] = dpb.vfx.IsleFallPayload.pack(dx, dy, dz);
            st[i] = net.minecraft.world.level.block.Block.getId(got.get(k));
        }
        PacketDistributor.sendToPlayersInDimension(l, new dpb.vfx.IsleFallPayload(fa.px, py, fa.pz, fa.ox, fa.oz, l.random.nextInt(), rel, st));
        l.playSound(null, fa.cx, 64, fa.cz, SoundEvents.GENERIC_EXPLODE.value(), SoundSource.HOSTILE, 5f, 0.4f);
        l.playSound(null, fa.cx, 64, fa.cz, SoundEvents.ANCIENT_DEBRIS_BREAK, SoundSource.HOSTILE, 5f, 0.5f);
    }
}
