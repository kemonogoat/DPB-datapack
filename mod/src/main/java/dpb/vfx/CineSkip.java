package dpb.vfx;

import dpb.core.Scores;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.level.Level;
import net.neoforged.neoforge.network.PacketDistributor;

/**
 * DPB mod 1.0.28: salto de cinematicas con clic izquierdo + derecho. El servidor mira cual hay en curso y se lo dice a los
 * clientes del End (VfxPayload.CINESKIP, count = estado: 0 ninguna, 1 invocacion, 2 intro de Chaos Prison, 3 monologo,
 * 4 intro tras el monologo, 5 muerte); el cliente (vfx.client.CineSkip) pinta el raton con "SKIP" y, al mantener los dos clics,
 * manda SkipPayload. Cualquier jugador del End puede saltarla. Al saltar se manda count -1: el cliente apaga camara y VFX.
 * Ejecutor: servidor (tick del End). Forzar: durante una cinematica, mantener los dos clics.
 */
public final class CineSkip {
    private CineSkip() {}

    private static int last = -1;
    private static long lastSkip = -100;

    /** Cinematica en curso (0 = ninguna). */
    static int state(ServerLevel end) {
        MinecraftServer s = end.getServer();
        if (DeathBroadcast.dying(end)) return 5;
        if (Scores.get(s, "$si", "dke.si", 0) == 1) return 1;
        if (Scores.get(s, "$p1s", "dke.compat", 0) == 3) return 2;
        if (Scores.get(s, "$seq", "dke.compat", 0) == 1) {
            int qt = Scores.get(s, "$qt", "dke.compat", 0);
            if (qt <= 1548) return 3;
            if (qt < 1975) return 4;
        }
        return 0;
    }

    // DPB mod 1.0.28: avisa a los clientes del End de la cinematica en curso (al cambiar y cada segundo mientras dura, por si alguien
    // entra tarde) / ejecutor: servidor (DragonPrimeBattle.onServerTick) / forzar: empezar una cinematica
    public static void tick(ServerLevel end) {
        int st = state(end);
        if (st != last || (st != 0 && end.getGameTime() % 20 == 0)) send(end, st);
        last = st;
    }

    private static void send(ServerLevel end, int st) {
        PacketDistributor.sendToPlayersInDimension(end, new VfxPayload(VfxPayload.CINESKIP, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, st, 0));
    }

    // DPB mod 1.0.28: un jugador pidio saltar: se salta la cinematica en curso hasta su estado final / ejecutor: servidor (SkipPayload)
    // / forzar: mantener los dos clics en una cinematica
    public static void request(ServerPlayer p) {
        MinecraftServer s = p.getServer();
        if (s == null) return;
        ServerLevel end = s.getLevel(Level.END);
        if (end == null || p.level() != end) return;
        if (end.getGameTime() - lastSkip < 20) return;
        int st = state(end);
        if (st == 0) return;
        lastSkip = end.getGameTime();
        String fn = switch (st) {
            case 1 -> "si/skip";
            case 2 -> "p1s/skip_intro";
            case 3, 4 -> "compat/seq_all_skip";   // DPB mod 1.0.44: un salto se lleva TODA la intro de Prime (muerte, huevo, monologo e invocacion)
            default -> null;
        };
        if (st == 5) DeathBroadcast.skip(end);
        else s.getCommands().performPrefixedCommand(s.createCommandSourceStack().withSuppressedOutput().withPermission(4).withLevel(end), "function dke:" + fn);
        send(end, -1);
        last = -1;
        dpb.core.Dpb.LOG.info("[DPB] cinematica {} saltada por {}", st, p.getGameProfile().getName());
    }
}
