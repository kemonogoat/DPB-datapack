package dpb.command;

import dpb.core.Scores;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.level.Level;

/**
 * DPB mod 1.0.54: traza de la invocacion en logs/latest.log ("[DPB] invocacion ..."): al empezar, cada 25 ticks de $t dke.si y al
 * acabar o cancelarse; dice si existen el marcador del centro (dke.si.c), el huevo (dke.si.e), las alas y cuantos jugadores hay en el
 * End. Sirve para encontrar por que la invocacion se queda en los dragones. Ejecutor: servidor (DragonPrimeBattle.onServerTick).
 * Forzar: coger las 4 perlas o /dpb summon.
 */
public final class IntroTrace {
    private IntroTrace() {}
    private static int lastSi, lastT = -999;

    public static void tick(MinecraftServer s) {
        ServerLevel end = s.getLevel(Level.END);
        if (end == null) return;
        int si = Scores.get(s, "$si", "dke.si", 0), t = Scores.get(s, "$t", "dke.si", 0);
        if (si != lastSi) { log(end, si == 1 ? "empieza" : "termina (ultimo t)", si == 1 ? t : lastT); lastSi = si; lastT = t; return; }
        if (si != 1) return;
        if (t != lastT && (t % 25 == 0 || t == 42 || t == 230 || t == 327 || t == 341)) log(end, "t", t);
        else if (t == lastT && s.getTickCount() % 40 == 0) log(end, "PARADA", t);
        lastT = t;
    }

    private static void log(ServerLevel end, String what, int t) {
        int c = 0, e = 0, all = 0;
        for (Entity en : end.getAllEntities()) {
            if (!en.getTags().contains("dke.si")) continue;
            all++;
            if (en.getTags().contains("dke.si.c")) c++;
            if (en.getTags().contains("dke.si.e")) e++;
        }
        dpb.core.Dpb.LOG.info("[DPB] invocacion {} t={} centro={} huevo={} entidades={} jugadores={} dragones={} pz={}", what, t, c, e, all,
                end.players().size(), end.getDragons().size(), Scores.get(end.getServer(), "$pz", "dke.compat", 0));
    }
}
