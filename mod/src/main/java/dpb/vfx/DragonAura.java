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
            int mode = ph == 3 || ph == 4 ? PRIME : 0;   // 1.0.4: en Chaos Prison el dragon no lleva aura ni estela (solo en Prime / Final Roar)
            if (mode != 0) send(d, mode, 10);
            // 1.0.2g: en los picados y embestidas (va a mas de 1,6 bloques/tick) las 3 estelas se intensifican solas
            net.minecraft.world.phys.Vec3 last = LAST.put(d.getId(), d.position());
            if (mode != 0 && last != null && last.distanceToSqr(d.position()) > 8 * 8) boost(d, 12);
        }
    }

    /** 1.0.2g: posicion de cada dragon hace 5 ticks (para saber si va muy rapido). */
    private static final java.util.Map<Integer, net.minecraft.world.phys.Vec3> LAST = new java.util.HashMap<>();

    /** Destello del aura durante "ticks" ticks. */
    public static void boost(EnderDragon d, int ticks) {
        int ph = Scores.get(d, "dke.phase", -1);
        if (ph != 3 && ph != 4) return;   // 1.0.4: solo en Prime / Final Roar
        send(d, BOOST, ticks);
    }

    private static void send(EnderDragon d, int mode, int life) {
        PacketDistributor.sendToPlayersInDimension((ServerLevel) d.level(),   // 1.0.2h: todos los del End
               
                new VfxPayload(VfxPayload.DRAGONAURA, d.getId(), 0, 0, 0, 0, 0, 0, 0, 0, life, mode, 0));
    }
}
