package dpb.command;

import dpb.core.Scores;
import net.minecraft.commands.CommandSourceStack;
import net.minecraft.network.chat.Component;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.world.entity.boss.enderdragon.EnderDragon;
import net.minecraft.world.level.Level;

import java.util.List;

/**
 * DPB mod 1.0.53: /dpb goto <fase>: salta etapa a etapa (una cada segundo, esperando a que cada salto surta efecto) hasta la fase
 * pedida, empezando desde donde este la pelea (incluso sin dragon). Etapas: NONE (sin pelea) -> INVOC (invocacion) -> RAID (Set of
 * Fools) -> EYE (ojo del centro) -> INTRO (intro de la Chaos Prison) -> CHAOS -> FREE (liberado) -> MONO (monologo) -> PRIME -> ROAR.
 * Destinos: raid, eye, chaos, free, monologue, prime, roar. Si una etapa no avanza en 30 s se para y avisa.
 * Ejecutor: servidor (DragonPrimeBattle.onServerTick). Forzar: /dpb goto chaos (o /dpb goto stop).
 */
public final class SkipTo {
    private SkipTo() {}

    enum St { NONE, INVOC, RAID, EYE, INTRO, CHAOS, FREE, MONO, PRIME, ROAR }
    static final List<String> TARGETS = List.of("raid", "eye", "chaos", "free", "monologue", "prime", "roar");

    private static St target;
    private static St lastSt;
    private static int wait, stuck;
    private static CommandSourceStack src;

    // DPB mod 1.0.53: empieza un salto encadenado / ejecutor: jugador (/dpb goto) / forzar: /dpb goto <fase>
    static int start(CommandSourceStack s, String name) {
        St t = switch (name) {
            case "raid" -> St.RAID; case "eye" -> St.EYE; case "chaos" -> St.CHAOS; case "free" -> St.FREE;
            case "monologue" -> St.MONO; case "prime" -> St.PRIME; case "roar" -> St.ROAR; default -> null;
        };
        if (t == null) { target = null; s.sendSuccess(() -> Component.literal("[DPB] goto parado"), false); return 1; }
        target = t; src = s.withSuppressedOutput().withPermission(4); wait = 0; stuck = 0; lastSt = null;
        s.sendSuccess(() -> Component.literal("[DPB] goto " + name + ": saltando..."), false);
        return 1;
    }

    // DPB mod 1.0.53: etapa actual de la pelea / ejecutor: servidor / forzar: -
    static St state(ServerLevel end) {
        MinecraftServer s = end.getServer();
        if (Scores.get(s, "$si", "dke.si", 0) == 1) return St.INVOC;
        int p1s = Scores.get(s, "$p1s", "dke.compat", 0);
        if (p1s == 1) return St.RAID;
        if (p1s == 2) return St.EYE;
        if (p1s == 3) return St.INTRO;
        if (Scores.get(s, "$seq", "dke.compat", 0) == 1) return St.MONO;
        EnderDragon d = null;
        for (EnderDragon e : end.getDragons()) if (e.isAlive() && e.getTags().contains("dke.started") && !e.getTags().contains("trueEnding_mirrordragon")) { d = e; break; }
        if (d == null) return St.NONE;
        int ph = Scores.get(d, "dke.phase", 0);
        if (ph >= 4) return St.ROAR;
        if (ph >= 2) return St.PRIME;
        return d.getTags().contains("dke.freed") ? St.FREE : St.CHAOS;
    }

    // DPB mod 1.0.53: cada segundo mira la etapa y lanza el salto que toca (atajos: a prime/roar/monologo directo desde la Chaos Prison) /
    // ejecutor: servidor / forzar: /dpb goto <fase>
    public static void tick(MinecraftServer server) {
        if (target == null) return;
        ServerLevel end = server.getLevel(Level.END);
        if (end == null || ++wait < 20) return;
        wait = 0;
        St st = state(end);
        if (st == lastSt) {
            if (++stuck > 30) { say("[DPB] goto: se quedo en " + st + " (30 s sin avanzar)"); target = null; return; }
        } else stuck = 0;
        lastSt = st;
        if (st.ordinal() >= target.ordinal()) { say("[DPB] goto: listo (" + st + ")"); target = null; return; }
        if (stuck > 0 && stuck % 5 != 0) return;   // el salto anterior aun se esta aplicando: se repite cada 5 s
        String fn = switch (st) {
            case NONE -> "force/summon_intro";
            case INVOC -> "si/skip";
            case RAID -> "force/raid_skip";
            case EYE -> "p1s/eye_go";
            case INTRO -> "p1s/skip_intro";
            case CHAOS, FREE -> target == St.PRIME ? "p2/skip" : target == St.ROAR ? "force/roar_skip"
                    : target == St.MONO || st == St.FREE ? "force/monologue" : "force/free_dragon";
            case MONO -> target == St.ROAR ? "force/roar_skip" : "compat/seq_all_skip";
            case PRIME -> "force/roar_skip";
            default -> null;
        };
        if (fn == null) { target = null; return; }
        server.getCommands().performPrefixedCommand(src.withLevel(end).withPosition(new net.minecraft.world.phys.Vec3(0.5, 70, 0.5)), "function dke:" + fn);
        dpb.core.Dpb.LOG.info("[DPB] goto {}: {} -> {}", target, st, fn);
    }

    private static void say(String m) {
        if (src != null) src.getServer().getPlayerList().broadcastSystemMessage(Component.literal(m), false);
        dpb.core.Dpb.LOG.info(m);
    }
}
