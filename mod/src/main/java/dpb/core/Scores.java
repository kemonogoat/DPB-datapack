package dpb.core;

import net.minecraft.server.MinecraftServer;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.scores.Objective;
import net.minecraft.world.scores.ReadOnlyScoreInfo;
import net.minecraft.world.scores.ScoreHolder;
import net.minecraft.world.scores.Scoreboard;
import net.minecraft.world.scores.criteria.ObjectiveCriteria;
import net.minecraft.network.chat.Component;

/**
 * Puente con el scoreboard de las funciones (objetivos dke.*). Lee y escribe sin crear objetivos que las funciones no tengan,
 * salvo {@link #set}, que crea el objetivo si falta (como hace load.mcfunction).
 */
public final class Scores {
    private Scores() {}

    /** Valor de un jugador falso ("$st") o de una entidad; {@code fallback} si no hay objetivo o puntuacion. */
    public static int get(MinecraftServer server, String holder, String objective, int fallback) {
        return get(server.getScoreboard(), ScoreHolder.forNameOnly(holder), objective, fallback);
    }

    public static int get(Entity entity, String objective, int fallback) {
        MinecraftServer server = entity.getServer();
        return server == null ? fallback : get(server.getScoreboard(), entity, objective, fallback);
    }

    private static int get(Scoreboard board, ScoreHolder holder, String objective, int fallback) {
        Objective obj = board.getObjective(objective);
        if (obj == null) return fallback;
        ReadOnlyScoreInfo info = board.getPlayerScoreInfo(holder, obj);
        return info == null ? fallback : info.value();
    }

    /** DPB mod 1.0.39: puntuacion de una entidad (crea el objetivo si falta) / ejecutor: servidor / forzar: lo usan DragonTick y EndCrystals. */
    public static void set(Entity entity, String objective, int value) {
        MinecraftServer server = entity.getServer();
        if (server == null) return;
        Scoreboard board = server.getScoreboard();
        Objective obj = board.getObjective(objective);
        if (obj == null) obj = board.addObjective(objective, ObjectiveCriteria.DUMMY, Component.literal(objective),
                ObjectiveCriteria.RenderType.INTEGER, false, null);
        board.getOrCreatePlayerScore(entity, obj).set(value);
    }

    public static void set(MinecraftServer server, String holder, String objective, int value) {
        Scoreboard board = server.getScoreboard();
        Objective obj = board.getObjective(objective);
        if (obj == null) {
            obj = board.addObjective(objective, ObjectiveCriteria.DUMMY, Component.literal(objective),
                    ObjectiveCriteria.RenderType.INTEGER, false, null);
        }
        board.getOrCreatePlayerScore(ScoreHolder.forNameOnly(holder), obj).set(value);
    }
}
