package dpb.island;

import it.unimi.dsi.fastutil.longs.Long2LongOpenHashMap;
import it.unimi.dsi.fastutil.objects.ObjectIterator;
import net.minecraft.core.BlockPos;
import net.minecraft.core.Direction;
import net.minecraft.core.registries.BuiltInRegistries;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.level.block.Blocks;

/**
 * Estelas cortas de fuego morado (fuego magico de Illager Invasion; fuego de almas si no esta): la ponen los laseres de
 * Chaos Prison y los pilares de la invocacion de Prime (/dpbhook fire) y se apaga sola a los pocos ticks (cualquier fuego
 * que quede en su sitio o se haya extendido a su lado, aunque haya cambiado de tipo).
 */
public final class FireTrail {
    private static final int MAX = 3000;
    /** posicion -> tick en que se apaga */
    private static final Long2LongOpenHashMap FIRES = new Long2LongOpenHashMap();
    private static Block fire;

    private FireTrail() {}

    private static Block fire() {
        if (fire == null) {
            fire = BuiltInRegistries.BLOCK.get(ResourceLocation.fromNamespaceAndPath("illagerinvasion", "magic_fire"));
            if (fire == Blocks.AIR) fire = Blocks.SOUL_FIRE;
        }
        return fire;
    }

    /** Fuego en pos (o justo encima si esta ocupado) durante ticks, si hay suelo firme debajo. */
    public static void put(ServerLevel l, BlockPos pos, int ticks) {
        if (FIRES.size() >= MAX) return;
        for (int k = 0; k < 2; k++) {
            BlockPos p = pos.above(k);
            if (!l.isLoaded(p) || !l.getBlockState(p).isAir()) continue;
            BlockPos below = p.below();
            if (!l.getBlockState(below).isFaceSturdy(l, below, Direction.UP)) return;
            l.setBlock(p, fire().defaultBlockState(), Block.UPDATE_CLIENTS);
            FIRES.put(p.asLong(), l.getGameTime() + ticks);
            return;
        }
    }

    /** Cada tick (DragonPrimeBattle): apaga las que ya cumplieron. */
    public static void tick(ServerLevel l) {
        if (FIRES.isEmpty()) return;
        long now = l.getGameTime();
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        for (ObjectIterator<Long2LongOpenHashMap.Entry> it = FIRES.long2LongEntrySet().fastIterator(); it.hasNext(); ) {
            Long2LongOpenHashMap.Entry e = it.next();
            if (e.getLongValue() > now) continue;
            it.remove();
            p.set(e.getLongKey());
            if (!l.isLoaded(p)) continue;
            // su fuego y el que se haya extendido alrededor (asi la estela nunca se acumula)
            int x0 = p.getX(), y0 = p.getY(), z0 = p.getZ();
            for (int dx = -1; dx <= 1; dx++)
                for (int dy = -1; dy <= 1; dy++)
                    for (int dz = -1; dz <= 1; dz++) {
                        p.set(x0 + dx, y0 + dy, z0 + dz);
                        if (l.getBlockState(p).getBlock() instanceof net.minecraft.world.level.block.BaseFireBlock && !FIRES.containsKey(p.asLong()))
                            l.setBlock(p, Blocks.AIR.defaultBlockState(), Block.UPDATE_CLIENTS);
                    }
        }
    }
}
