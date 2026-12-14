package dpb.island;

import dpb.block.DpbBlocks;
import dpb.core.Scores;
import dpb.vfx.VfxPayload;
import it.unimi.dsi.fastutil.longs.LongArrayList;
import net.minecraft.core.BlockPos;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.sounds.SoundEvents;
import net.minecraft.sounds.SoundSource;
import net.minecraft.util.RandomSource;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.network.PacketDistributor;

import java.util.ArrayList;
import java.util.List;

/**
 * DPB mod 1.0.15: LLAMARADAS de las grietas con Dragon Blood, solo durante la raid: cada 1,5-4 s sale una al azar: vertical,
 * de una grieta a otra, o en arco a lo largo de la misma grieta. Dibujo: BattleFx (FLARE). La vertical y la caida prenden 4 s
 * a quien las toque. Forzar: /dpbhook island damage 6 con la raid en marcha (/dpb skip wave).
 */
public final class CrackFlares {
    /** punto que quema: posicion, tick (del servidor) en que empieza y acaba, alto. */
    private record Burn(Vec3 at, long from, long to, double h) {}

    private static final List<Burn> BURNS = new ArrayList<>();
    private static long next;

    private CrackFlares() {}

    /** DPB mod 1.0.30: quema a quien este en esa columna de llamarada (la usan las grietas del Final Roar) / ejecutor: IslandBreak */
    static void burn(Vec3 at, long from, long to, double h) { BURNS.add(new Burn(at, from, to, h)); }

    public static void tick(ServerLevel l) {
        long now = l.getServer().getTickCount();
        if (!BURNS.isEmpty()) {
            BURNS.removeIf(b -> now > b.to);
            for (Burn b : BURNS) {
                if (now < b.from) continue;
                for (ServerPlayer p : l.players()) {
                    if (p.isSpectator() || p.isCreative()) continue;
                    double dx = p.getX() - b.at.x, dz = p.getZ() - b.at.z;
                    if (dx * dx + dz * dz < 2.2 && p.getY() > b.at.y - 2 && p.getY() < b.at.y + b.h) p.igniteForSeconds(4);
                }
            }
        }
        if (Garden.Job.lavaPath.isEmpty() || now < next && next - now < 200) return;
        if (Scores.get(l.getServer(), "$rd", "dke.raid", 0) != 1) return;
        RandomSource r = l.getRandom();
        next = now + 30 + r.nextInt(50);
        LongArrayList cols = new LongArrayList(Garden.Job.lavaPath.keySet());
        Vec3 a = null;
        long ca = 0;
        for (int i = 0; i < 12 && a == null; i++) a = surface(l, ca = cols.getLong(r.nextInt(cols.size())));
        if (a == null) return;
        int kind = r.nextInt(3), path = Garden.Job.lavaPath.get(ca);
        Vec3 b = null;
        if (kind > 0) for (int i = 0; i < 60 && b == null; i++) {
            long cb = cols.getLong(r.nextInt(cols.size()));
            if ((Garden.Job.lavaPath.get(cb) == path) != (kind == 2)) continue;
            double dx = BlockPos.getX(cb) + 0.5 - a.x, dz = BlockPos.getZ(cb) + 0.5 - a.z, d = Math.sqrt(dx * dx + dz * dz);
            if (d < (kind == 2 ? 7 : 8) || d > (kind == 2 ? 18 : 34)) continue;
            b = surface(l, cb);
        }
        double h;
        int go;
        if (b == null) {                                   // vertical
            h = 9 + r.nextInt(9);
            go = 0;
            b = a.add(0, h, 0);
            BURNS.add(new Burn(a, now + 4, now + 30, h));
        } else {
            double d = a.distanceTo(b);
            h = kind == 2 ? 3 + d * 0.35 : 6 + d * 0.4;    // alto del arco sobre el punto mas alto
            go = (int) (14 + d * 0.7);                     // ticks de viaje
            BURNS.add(new Burn(a, now + 2, now + 12, 4));
            BURNS.add(new Burn(b, now + go, now + go + 14, 4));
        }
        PacketDistributor.sendToPlayersInDimension(l, new VfxPayload(VfxPayload.BATTLEFX, 0, a.x, a.y, a.z, b.x, b.y, b.z,
                0xB04CFF, (float) h, go, 0, 0));
        l.playSound(null, a.x, a.y, a.z, SoundEvents.FIRECHARGE_USE, SoundSource.HOSTILE, 2.2f, 0.5f + r.nextFloat() * 0.2f);
        l.playSound(null, a.x, a.y, a.z, SoundEvents.LAVA_POP, SoundSource.HOSTILE, 2.5f, 0.5f);
    }

    /** Superficie de la sangre de dragon en esa columna; null si ya no hay o esta tapada. */
    static Vec3 surface(ServerLevel l, long col) {   // DPB mod 1.0.47: tambien la usa RaidChest (final de la raid)
        int x = BlockPos.getX(col), z = BlockPos.getZ(col), y = Garden.Job.lavaTop.getOrDefault(col, Integer.MIN_VALUE);
        if (y == Integer.MIN_VALUE) return null;
        BlockPos p = new BlockPos(x, y, z);
        if (!l.isLoaded(p) || !l.getBlockState(p).is(DpbBlocks.DRAGON_BLOOD.get()) || !l.getBlockState(p.above()).isAir()) return null;
        return new Vec3(x + 0.5, y + 0.9, z + 0.5);
    }
}
