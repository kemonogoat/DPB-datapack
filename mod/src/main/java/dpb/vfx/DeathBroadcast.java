package dpb.vfx;

import net.minecraft.server.level.ServerLevel;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.entity.boss.enderdragon.EnderDragon;
import net.minecraft.world.level.levelgen.Heightmap;
import net.neoforged.neoforge.network.PacketDistributor;

import java.util.HashSet;
import java.util.List;
import java.util.Set;

/**
 * DPB mod 1.0.2h: cuando el dragon empieza a morir (dragonDeathTime 1) todos los jugadores del End ven la misma muerte
 * cinematografica (paquete DEATHCINE, aunque esten lejos) y se colocan repartidos en un anillo a 25 bloques de la fuente
 * central, mirando al centro (antes podian quedar todos encima de la fuente).
 */
public final class DeathBroadcast {
    private static final Set<Integer> SENT = new HashSet<>();
    private static final double RING = 25;

    private DeathBroadcast() {}

    public static void tick(ServerLevel end) {
        for (EnderDragon d : end.getDragons()) {
            if (d.dragonDeathTime <= 0) { SENT.remove(d.getId()); continue; }
            if (!SENT.add(d.getId())) continue;
            if (!d.getTags().contains("dke.started")) continue;
            spread(end);
            PacketDistributor.sendToPlayersInDimension(end, new VfxPayload(VfxPayload.DEATHCINE, d.getId(), d.getX(), d.getY() + 2.5, d.getZ(),
                    0, 0, 0, 0, 0, 0, 0, 0));
        }
    }

    /** 1.0.2h: reparte a los jugadores (no espectadores) en un anillo de 25 bloques alrededor de (0, 0), en el suelo. */
    private static void spread(ServerLevel end) {
        List<ServerPlayer> ps = end.players().stream().filter(p -> !p.isSpectator()).toList();
        int n = ps.size();
        if (n == 0) return;
        double base = Math.atan2(ps.get(0).getZ(), ps.get(0).getX());   // el primero se queda de su lado; el resto repartido
        for (int i = 0; i < n; i++) {
            ServerPlayer p = ps.get(i);
            double a = base + i * Math.PI * 2 / n;
            double x = Math.cos(a) * RING, z = Math.sin(a) * RING;
            int y = end.getHeight(Heightmap.Types.MOTION_BLOCKING_NO_LEAVES, (int) Math.floor(x), (int) Math.floor(z));
            if (y <= end.getMinBuildHeight() + 1) y = 70;
            float yaw = (float) Math.toDegrees(Math.atan2(-x, z)) + 180f;
            p.fallDistance = 0;
            p.setDeltaMovement(0, 0, 0);
            p.teleportTo(end, x, y + 0.1, z, java.util.Set.of(), yaw, 0f);
        }
    }
}
