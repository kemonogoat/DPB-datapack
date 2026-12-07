package dpb.command;

import net.minecraft.ChatFormatting;
import net.minecraft.commands.CommandSourceStack;
import net.minecraft.network.chat.ClickEvent;
import net.minecraft.network.chat.Component;
import net.minecraft.network.chat.HoverEvent;
import net.minecraft.network.chat.MutableComponent;
import net.minecraft.network.chat.Style;

import java.util.List;

/** /dpb help: lista de comandos por paginas. Cada linea se puede pulsar para escribir el comando en el chat. */
final class HelpBook {
    static final int PAGES = 3;

    private record Entry(String cmd, String what) {}

    private static final List<List<Entry>> BOOK = List.of(
            List.of( // 1: pelea
                    new Entry("/dpb summon", "Invocacion con perlas e intro (como entrar al portal con perlas)"),
                    new Entry("/dpb summon now", "Dragon + pilares con cristales al instante (fin de la invocacion)"),
                    new Entry("/dpb force <ataque>", "Lanza un ataque o una parte de la pelea (dke:force/*). Lista: /dpb help force"),
                    new Entry("/dpb stop", "Cancela los ataques forzados y reinicia la secuencia"),
                    new Entry("/dpb prime", "Salta a Ender Dragon Prime"),
                    new Entry("/dpb test on|off|toggle", "Modo test: sin ataques automaticos (los force siguen)"),
                    new Entry("/dpb bars auto|on|off|toggle", "Barras de vida de la pelea"),
                    new Entry("/dpb type <tipo>", "Tipo de dragon de DKE (moss, thunder, frost...)"),
                    new Entry("/dpb power on|off", "Enciende o apaga el datapack (normalmente se enciende al entrar al End)")),
            List.of( // 2: isla
                    new Entry("/dpb island reset", "Reinicia la isla: pilares, portal, jardin y quita el dragon (~10 s)"),
                    new Entry("/dpb island green", "El pasto vuelve desde el centro"),
                    new Entry("/dpb island barren", "Todo vuelve a end stone desde el centro (Chaos Prison)"),
                    new Entry("/dpb island sof", "Set of Fools: animales fuera y agua a cristal azul"),
                    new Entry("/dpb island river", "Dibuja otro rio (solo con la isla verde)"),
                    new Entry("/dpb island cherry", "Planta 20 cerezos"),
                    new Entry("/dpb island status", "Estado de la isla"),
                    new Entry("/dpb force end_reset", "Reinicia todo el End (pelea, Chimera, Crystal Raid e isla)")),
            List.of( // 3: IA y efectos
                    new Entry("/dpb ai on|off", "IA de vuelo del dragon (off = vuelo de vanilla con los empujones del datapack)"),
                    new Entry("/dpb ai debug on|off", "Avisos en el chat de lo que decide la IA del dragon"),
                    new Entry("/dpbai <ent> roam|hover|off|goto|orbit|speed|box|impulse", "IA de vuelo de los jefes blaze (Chimera)"),
                    new Entry("/dpbvfx <efecto> ...", "Efectos visuales del mod (trail, beam, sprite, blastwave...)"),
                    new Entry("/dpb uninstall", "Deja el mundo limpio antes de quitar el mod"),
                    new Entry("/end_island reset|dpb_summon", "Nombres viejos (BEI DPB), siguen funcionando")));

    private HelpBook() {}

    static int show(CommandSourceStack src, int page) {
        String[] titles = {"Pelea", "Isla", "IA y efectos"};
        src.sendSystemMessage(Component.literal("── Dragon Prime Battle · " + titles[page - 1] + " (" + page + "/" + PAGES + ") ──")
                .withStyle(ChatFormatting.LIGHT_PURPLE, ChatFormatting.BOLD));
        for (Entry e : BOOK.get(page - 1)) src.sendSystemMessage(line(e.cmd(), e.what()));
        MutableComponent nav = Component.literal("");
        for (int p = 1; p <= PAGES; p++) {
            nav.append(Component.literal(" [" + p + "] ").withStyle(Style.EMPTY
                    .withColor(p == page ? ChatFormatting.WHITE : ChatFormatting.AQUA)
                    .withClickEvent(new ClickEvent(ClickEvent.Action.RUN_COMMAND, "/dpb help " + p))));
        }
        nav.append(Component.literal(" [ataques] ").withStyle(Style.EMPTY.withColor(ChatFormatting.GOLD)
                .withClickEvent(new ClickEvent(ClickEvent.Action.RUN_COMMAND, "/dpb help force"))));
        src.sendSystemMessage(nav);
        return 1;
    }

    static int forceList(CommandSourceStack src, List<String> names) {
        src.sendSystemMessage(Component.literal("── /dpb force <ataque> (" + names.size() + ") ──").withStyle(ChatFormatting.GOLD, ChatFormatting.BOLD));
        MutableComponent row = Component.literal("");
        for (String n : names) {
            row.append(Component.literal(n).withStyle(Style.EMPTY.withColor(ChatFormatting.YELLOW)
                    .withClickEvent(new ClickEvent(ClickEvent.Action.SUGGEST_COMMAND, "/dpb force " + n))
                    .withHoverEvent(new HoverEvent(HoverEvent.Action.SHOW_TEXT, Component.literal("/dpb force " + n)))));
            row.append(Component.literal("  "));
        }
        src.sendSystemMessage(row);
        return names.size();
    }

    private static Component line(String cmd, String what) {
        String base = cmd.split(" <")[0].split("\\|")[0];
        return Component.literal(cmd).withStyle(Style.EMPTY.withColor(ChatFormatting.YELLOW)
                        .withClickEvent(new ClickEvent(ClickEvent.Action.SUGGEST_COMMAND, base + " "))
                        .withHoverEvent(new HoverEvent(HoverEvent.Action.SHOW_TEXT, Component.literal("Clic para escribirlo"))))
                .append(Component.literal("  " + what).withStyle(ChatFormatting.GRAY));
    }
}
