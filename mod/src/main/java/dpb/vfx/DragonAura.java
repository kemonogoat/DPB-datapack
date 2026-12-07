package dpb.vfx;

import dpb.core.Scores;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.world.entity.boss.enderdragon.EnderDragon;
import net.neoforged.neoforge.network.PacketDistributor;

/**
 * Aura del dragon de la pelea: rosa claro cuando se libera en Chaos Prison, mas grande y con estela en Prime / Final Roar.
 * El servidor la renueva cada 5 ticks (vida 10); {@link #boost} la intensifica un momento (embestidas, picados fuertes).
 */
public final class DragonAura {
    public static final int FREED = 1, PRIME = 2, BOOST = 3;

    private DragonAura() {}

    public static void tick(ServerLevel end) {
        if (end.getGameTime() % 5 != 0) return;
        for (EnderDragon d : end.getDragons()) {
            if (!d.isAlive() || !d.getTags().contains("dke.started")) continue;
            int ph = Scores.get(d, "dke.phase", -1);
            int mode = ph == 3 || ph == 4 ? PRIME : ph == 1 && d.getTags().contains("dke.freed") ? FREED : 0;
            if (mode != 0) send(d, mode, 10);
        }
    }

    /** Destello del aura durante "ticks" ticks. */
    public static void boost(EnderDragon d, int ticks) {
        send(d, BOOST, ticks);
    }

    private static void send(EnderDragon d, int mode, int life) {
        PacketDistributor.sendToPlayersNear((ServerLevel) d.level(), null, d.getX(), d.getY(), d.getZ(), 256,
                new VfxPayload(VfxPayload.DRAGONAURA, d.getId(), 0, 0, 0, 0, 0, 0, 0, 0, life, mode, 0));
    }
}
