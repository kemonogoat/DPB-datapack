package dpb.island;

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
 * Forzar: /dpb skip roar; /dpbhook island fracture <0..1200>
 */
public final class IslandBreak {
    private record Step(int x, int z, int depth) {}

    /** Fractura abierta en parte: sus columnas en orden desde el punto donde nace. */
    private static final class Crack {
        final List<Step> steps = new ArrayList<>();
        int at;
        int speed;
    }

    private static final List<Crack> OPEN = new ArrayList<>();
    /** Columnas rotas como maximo: la isla queda danada, no desaparece. */
    private static final int MAX_COLUMNS = 9000;

    private IslandBreak() {}

    /** Cada tick del Final Roar suspendido: h = ticks transcurridos de los limit del minuto. */
    public static void tick(ServerLevel l, int h, int limit) {
        float f = Mth.clamp(h / (float) limit, 0, 1);
        RandomSource r = l.random;
        if (h < limit && columns < MAX_COLUMNS && r.nextFloat() < (1 + 5 * f) / 40f) fracture(l, r, f);
        if (h < limit && f > 0.5f && columns < MAX_COLUMNS && r.nextFloat() < 0.012f * f) crater(l, r, f);
        advance(l);
    }

    private static int columns;

    /** Avanza las fracturas abiertas. */
    public static void advance(ServerLevel l) {
        if (OPEN.isEmpty()) return;
        List<DebrisPayload.Piece> bits = new ArrayList<>();
        for (Iterator<Crack> it = OPEN.iterator(); it.hasNext(); ) {
            Crack c = it.next();
            Step s = null;
            for (int i = 0; i < c.speed && c.at < c.steps.size(); i++) open(l, s = c.steps.get(c.at++), bits);
            if (s != null && l.getGameTime() % 3 == 0)
                l.playSound(null, s.x, 64, s.z, SoundEvents.DEEPSLATE_BREAK, SoundSource.HOSTILE, 3f, 0.5f + l.random.nextFloat() * 0.3f);
            if (c.at >= c.steps.size()) it.remove();
        }
        if (!bits.isEmpty()) PacketDistributor.sendToPlayersInDimension(l, new DebrisPayload(bits));
    }

    private static boolean allowed(ServerLevel l, int x, int z) {
        double d = IslandLayout.dist(x, z);
        if (d < CenterSpike.RIM + 5 || d > IslandLayout.GARDEN_RADIUS - 2 || x > ArrivalPlatform.stairEndX() - 4 && Math.abs(z) < 7) return false;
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
        if (!allowed(l, s.x, s.z) || !l.hasChunk(s.x >> 4, s.z >> 4)) return;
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

    /** Rellena de golpe todo lo que rompio el Final Roar. No hace nada si no hay nada roto. */
    public static void restore(ServerLevel l) {
        OPEN.clear();
        columns = 0;
        IslandData d = IslandData.get(l);
        if (d.broken.isEmpty()) return;
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        BlockState stone = Blocks.END_STONE.defaultBlockState();
        for (var en : d.broken.long2IntEntrySet()) {
            int x = BlockPos.getX(en.getLongKey()), z = BlockPos.getZ(en.getLongKey());
            for (int y = en.getIntValue() - 5; y <= en.getIntValue(); y++) {
                BlockState s = l.getBlockState(p.set(x, y, z));
                if (s.isAir() || IslandLayout.isSoft(s) || s.getBlock() instanceof net.minecraft.world.level.block.BaseFireBlock) l.setBlock(p, stone, 2 | 16);
            }
        }
        d.broken.clear();
        d.setDirty();
    }
}
