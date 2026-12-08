package dpb.island;

import dpb.core.Dpb;
import dpb.core.Scores;
import dpb.mixin.EndDragonFightAccess;
import net.minecraft.core.BlockPos;
import net.minecraft.network.chat.Component;
import net.minecraft.network.chat.Style;
import net.minecraft.ChatFormatting;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.world.entity.boss.enderdragon.EnderDragon;
import net.minecraft.world.level.Level;
import net.minecraft.world.level.dimension.end.EndDragonFight;

import java.util.ArrayList;

/**
 * Operaciones grandes de la isla (antes /end_island del mod BEI DPB + dke:isl/reset):
 * reiniciar la isla entera y crear el dragon con sus pilares al final de la invocacion.
 */
public final class IslandService {
    private IslandService() {}

    public static ServerLevel end(net.minecraft.server.MinecraftServer server) {
        return server.getLevel(Level.END);
    }

    /**
     * Reinicio completo (dke:isl/reset, force/end_reset y la primera entrada al End): quita el dragon, deja el combate
     * listo para la invocacion, pone el pincho con el portal apagado y rehace relieve, pilares enteros, llegada y jardin (Garden RESET).
     */
    public static void reset(ServerLevel end) {
        TempBlocks.restoreAll(end);   // 1.0.6: el magma/lava de los ataques no se queda tras el reset
        for (EnderDragon d : new ArrayList<>(end.getDragons())) d.discard();
        EndDragonFight fight = end.getDragonFight();
        if (fight != null) {
            EndDragonFightAccess acc = (EndDragonFightAccess) fight;
            acc.dpb$setDragonUUID(null);
            acc.dpb$setDragonKilled(true);
            acc.dpb$setPreviouslyKilled(true);   // 1.0.4: con false vanilla volvia a sacar su dragon al revisar el combate (y la pelea empezaba sin raid)
            acc.dpb$spawnExitPortal(false);
        } else {
            CenterSpike.place(end, portal(), false);
        }
        // pilares viejos fuera ya; los nuevos (enteros) y la llegada se ponen cuando el relieve este listo (Garden)
        TowerBloom.cancel();
        Pillars.clearAll(end, true);
        Scores.set(end.getServer(), "$init", "dke.isl", 4);
        Garden.start(end, Garden.Mode.RESET, true);
        end.getServer().getPlayerList().broadcastSystemMessage(
                Component.literal("Isla: reiniciando (unos 10 s)").withStyle(Style.EMPTY.withColor(ChatFormatting.LIGHT_PURPLE)), false);
        Dpb.LOG.info("[DPB] isla reiniciada");
    }

    /** 1.0.4: quita los dragones y marca el combate como terminado (sin portal nuevo ni huevo): espera a las perlas. */
    public static void noFight(ServerLevel end) {
        if (end == null) return;
        for (EnderDragon d : new ArrayList<>(end.getDragons())) d.discard();
        EndDragonFight fight = end.getDragonFight();
        if (fight == null) return;
        EndDragonFightAccess acc = (EndDragonFightAccess) fight;
        acc.dpb$setDragonUUID(null);
        acc.dpb$setDragonKilled(true);
        acc.dpb$setPreviouslyKilled(true);
    }

    /** Final de la invocacion (dke:si/finish): pilares rotos de YUNG con cristales y dragon nuevo del combate de vanilla. */
    public static void summon(ServerLevel end) {
        TowerBloom.cancel();
        Pillars.clearAll(end, false);
        Pillars.placeAll(end, false);
        EndDragonFight fight = end.getDragonFight();
        if (fight == null) return;
        EndDragonFightAccess acc = (EndDragonFightAccess) fight;
        for (EnderDragon d : new ArrayList<>(end.getDragons())) d.discard();
        acc.dpb$setDragonKilled(false);
        acc.dpb$spawnExitPortal(false);
        acc.dpb$createNewDragon();
    }

    /** Portal central: siempre en el centro a y64 (el relieve del reinicio deja el centro a esa altura). */
    public static BlockPos portal() {
        return new BlockPos(0, IslandLayout.CENTER_Y, 0);
    }

    /** Lo llama EndDragonFightMixin en vez del podio de vanilla. */
    public static BlockPos placeExitPortal(ServerLevel end, boolean active) {
        BlockPos p = portal();
        CenterSpike.place(end, p, active);
        return p;
    }
}
