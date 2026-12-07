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
     * listo para la invocacion, pone pilares sin cristales y el pincho con el portal apagado, y rehace el jardin.
     */
    public static void reset(ServerLevel end) {
        for (EnderDragon d : new ArrayList<>(end.getDragons())) d.discard();
        EndDragonFight fight = end.getDragonFight();
        if (fight != null) {
            EndDragonFightAccess acc = (EndDragonFightAccess) fight;
            acc.dpb$setDragonUUID(null);
            acc.dpb$setDragonKilled(true);
            acc.dpb$setPreviouslyKilled(false);
            acc.dpb$spawnExitPortal(false);
        } else {
            CenterSpike.place(end, portal(end), false);
        }
        Pillars.clearAll(end);
        Pillars.rebuildAll(end, false);
        ArrivalPlatform.build(end);
        Scores.set(end.getServer(), "$init", "dke.isl", 4);
        Garden.start(end, Garden.Mode.RESET, true);
        end.getServer().getPlayerList().broadcastSystemMessage(
                Component.literal("Isla: reiniciando (unos 10 s)").withStyle(Style.EMPTY.withColor(ChatFormatting.LIGHT_PURPLE)), false);
        Dpb.LOG.info("[DPB] isla reiniciada");
    }

    /** Final de la invocacion (dke:si/finish): pilares con cristales y dragon nuevo del combate de vanilla. */
    public static void summon(ServerLevel end) {
        Pillars.clearAll(end);
        Pillars.rebuildAll(end, true);
        EndDragonFight fight = end.getDragonFight();
        if (fight == null) return;
        EndDragonFightAccess acc = (EndDragonFightAccess) fight;
        for (EnderDragon d : new ArrayList<>(end.getDragons())) d.discard();
        acc.dpb$setDragonKilled(false);
        acc.dpb$spawnExitPortal(false);
        acc.dpb$createNewDragon();
    }

    /** Nivel del portal: el guardado, el del combate o el suelo natural del centro. */
    public static BlockPos portal(ServerLevel end) {
        IslandData d = IslandData.get(end);
        if (d.hasPortal()) return new BlockPos(0, d.portalY, 0);
        EndDragonFight fight = end.getDragonFight();
        if (fight != null) {
            BlockPos p = ((EndDragonFightAccess) fight).dpb$portalLocation();
            if (p != null) return p;
        }
        return new BlockPos(0, CenterSpike.findPortalY(end), 0);
    }

    /** Lo llama EndDragonFightMixin en vez del podio de vanilla. */
    public static BlockPos placeExitPortal(ServerLevel end, boolean active) {
        BlockPos p = portal(end);
        CenterSpike.place(end, p, active);
        IslandData d = IslandData.get(end);
        d.portalY = p.getY();
        d.setDirty();
        return p;
    }
}
