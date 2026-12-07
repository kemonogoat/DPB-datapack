package dpb.command;

import net.minecraft.ChatFormatting;
import net.minecraft.commands.CommandSourceStack;
import net.minecraft.network.chat.ClickEvent;
import net.minecraft.network.chat.Component;
import net.minecraft.network.chat.HoverEvent;
import net.minecraft.network.chat.MutableComponent;
import net.minecraft.network.chat.Style;

import java.util.List;

/** /dpb help: los comandos (pulsar uno lo escribe en el chat) y la lista de ataques. */
final class HelpBook {
    private record Entry(String cmd, String what) {}

    private static final List<Entry> ENTRIES = List.of(
            new Entry("/dpb summon", "Invocacion del dragon (perlas, intro y raid)"),
            new Entry("/dpb skip wave", "Salta la oleada o el descanso actual de la raid"),
            new Entry("/dpb skip raid", "Termina la raid de Set of Fools"),
            new Entry("/dpb skip towers", "Rompe los cristales de Set of Fools (pasa al ojo)"),
            new Entry("/dpb skip chaos", "Libera al dragon de Chaos Prison"),
            new Entry("/dpb skip monologue", "Lanza el monologo final"),
            new Entry("/dpb skip prime", "Salta a Ender Dragon Prime"),
            new Entry("/dpb skip roar", "Salta a The Final Roar"),
            new Entry("/dpb attack <ataque>", "Provoca un ataque (lista abajo)"),
            new Entry("/dpb stop", "Cancela los ataques provocados"),
            new Entry("/dpb test on|off", "Sin ataques automaticos (los provocados siguen)"),
            new Entry("/dpb reset", "Reinicia todo el End: pelea, Chimera, raid e isla"),
            new Entry("/dpb reset island", "Solo regenera la isla"));

    private HelpBook() {}

    static int show(CommandSourceStack src, List<String> attacks) {
        src.sendSystemMessage(Component.literal("── Dragon Prime Battle ──").withStyle(ChatFormatting.LIGHT_PURPLE, ChatFormatting.BOLD));
        for (Entry e : ENTRIES) {
            String base = e.cmd().split(" <")[0].split("\\|")[0];
            src.sendSystemMessage(Component.literal(e.cmd()).withStyle(Style.EMPTY.withColor(ChatFormatting.YELLOW)
                            .withClickEvent(new ClickEvent(ClickEvent.Action.SUGGEST_COMMAND, base + (e.cmd().contains("<") || e.cmd().contains("|") ? " " : "")))
                            .withHoverEvent(new HoverEvent(HoverEvent.Action.SHOW_TEXT, Component.literal("Clic para escribirlo"))))
                    .append(Component.literal("  " + e.what()).withStyle(ChatFormatting.GRAY)));
        }
        MutableComponent row = Component.literal("Ataques: ").withStyle(ChatFormatting.GOLD);
        for (String n : attacks) {
            row.append(Component.literal(n).withStyle(Style.EMPTY.withColor(ChatFormatting.YELLOW)
                    .withClickEvent(new ClickEvent(ClickEvent.Action.SUGGEST_COMMAND, "/dpb attack " + n))
                    .withHoverEvent(new HoverEvent(HoverEvent.Action.SHOW_TEXT, Component.literal("/dpb attack " + n)))));
            row.append(Component.literal(" "));
        }
        src.sendSystemMessage(row);
        return 1;
    }
}
