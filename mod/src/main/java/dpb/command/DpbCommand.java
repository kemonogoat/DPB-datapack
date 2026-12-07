package dpb.command;

import com.mojang.brigadier.CommandDispatcher;
import com.mojang.brigadier.arguments.IntegerArgumentType;
import com.mojang.brigadier.arguments.StringArgumentType;
import com.mojang.brigadier.builder.LiteralArgumentBuilder;
import com.mojang.brigadier.context.CommandContext;
import com.mojang.brigadier.suggestion.SuggestionProvider;
import dpb.core.DpbSettings;
import dpb.core.Scores;
import dpb.island.Garden;
import dpb.island.IslandData;
import dpb.island.IslandService;
import net.minecraft.ChatFormatting;
import net.minecraft.commands.CommandSourceStack;
import net.minecraft.commands.Commands;
import net.minecraft.commands.SharedSuggestionProvider;
import net.minecraft.network.chat.Component;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.level.ServerLevel;

import java.util.List;
import java.util.stream.Stream;

/**
 * /dpb: todos los comandos de Dragon Prime Battle en un sitio. Los que ya existian como funciones del datapack
 * (dke:force/*, dke:test/*, dke:bars/*...) se llaman igual que siempre por debajo; /dpb help los lista.
 * /end_island reset|dpb_summon se mantiene por compatibilidad con mundos y versiones del datapack anteriores.
 */
public final class DpbCommand {
    private DpbCommand() {}

    private static final SuggestionProvider<CommandSourceStack> FORCE = (c, b) ->
            SharedSuggestionProvider.suggest(functions(c.getSource().getServer(), "force/"), b);
    private static final SuggestionProvider<CommandSourceStack> DRAGON_TYPES = (c, b) ->
            SharedSuggestionProvider.suggest(functions(c.getSource().getServer(), "dragons/set_").stream()
                    .filter(n -> !n.equals("difficulty") && !n.equals("ominous_name") && !n.startsWith("difficulty/")).toList(), b);

    public static void register(CommandDispatcher<CommandSourceStack> d) {
        LiteralArgumentBuilder<CommandSourceStack> root = Commands.literal("dpb").requires(s -> s.hasPermission(2));
        root.executes(c -> HelpBook.show(c.getSource(), 1));
        root.then(Commands.literal("help").executes(c -> HelpBook.show(c.getSource(), 1))
                .then(Commands.literal("force").executes(c -> HelpBook.forceList(c.getSource(), functions(c.getSource().getServer(), "force/"))))
                .then(Commands.argument("page", IntegerArgumentType.integer(1, HelpBook.PAGES)).executes(c -> HelpBook.show(c.getSource(), IntegerArgumentType.getInteger(c, "page")))));

        // ---- pelea
        root.then(Commands.literal("force").then(Commands.argument("attack", StringArgumentType.greedyString()).suggests(FORCE)
                .executes(c -> fn(c, "force/" + StringArgumentType.getString(c, "attack")))));
        root.then(Commands.literal("stop").executes(c -> fn(c, "force/stop")));
        root.then(Commands.literal("summon").executes(c -> fn(c, "force/summon_intro"))
                .then(Commands.literal("now").executes(c -> { IslandService.summon(end(c)); return ok(c, "Dragon y pilares con cristales creados"); })));
        root.then(Commands.literal("prime").executes(c -> fn(c, "p2/skip")));
        root.then(Commands.literal("test")
                .then(Commands.literal("on").executes(c -> fn(c, "test/on")))
                .then(Commands.literal("off").executes(c -> fn(c, "test/off")))
                .then(Commands.literal("toggle").executes(c -> fn(c, "test/toggle"))));
        root.then(Commands.literal("bars")
                .then(Commands.literal("auto").executes(c -> fn(c, "bars/auto")))
                .then(Commands.literal("on").executes(c -> fn(c, "bars/on")))
                .then(Commands.literal("off").executes(c -> fn(c, "bars/off")))
                .then(Commands.literal("toggle").executes(c -> fn(c, "bars/toggle"))));
        root.then(Commands.literal("power")
                .then(Commands.literal("on").executes(c -> fn(c, "gate/on")))
                .then(Commands.literal("off").executes(c -> fn(c, "gate/off"))));
        root.then(Commands.literal("type").then(Commands.argument("type", StringArgumentType.word()).suggests(DRAGON_TYPES)
                .executes(c -> fn(c, "dragons/set_" + StringArgumentType.getString(c, "type")))));
        root.then(Commands.literal("uninstall").executes(c -> fn(c, "uninstall")));

        // ---- isla
        root.then(Commands.literal("island")
                .then(Commands.literal("reset").executes(c -> { IslandService.reset(end(c)); return 1; }))
                .then(Commands.literal("green").executes(c -> { Garden.start(end(c), Garden.Mode.GREEN, false); return ok(c, "Isla: vuelve el pasto"); }))
                .then(Commands.literal("barren").executes(c -> { Garden.start(end(c), Garden.Mode.BARREN, false); return ok(c, "Isla: vuelve el end stone"); }))
                .then(Commands.literal("sof").executes(c -> { Garden.setOfFools(end(c)); return ok(c, "Isla: modo Set of Fools"); }))
                .then(Commands.literal("river").executes(c -> ok(c, Garden.newRiver(end(c)))))
                .then(Commands.literal("cherry").executes(c -> ok(c, "Isla: " + Garden.cherries(end(c)) + " cerezos plantados")))
                .then(Commands.literal("status").executes(DpbCommand::islandStatus)));

        // ---- IA del dragon
        root.then(Commands.literal("ai")
                .then(Commands.literal("on").executes(c -> brain(c, true)))
                .then(Commands.literal("off").executes(c -> brain(c, false)))
                .then(Commands.literal("debug")
                        .then(Commands.literal("on").executes(c -> debug(c, true)))
                        .then(Commands.literal("off").executes(c -> debug(c, false))))
                .then(Commands.literal("status").executes(c -> ok(c, "IA del dragon: " + (DpbSettings.get(c.getSource().getServer()).dragonBrain() ? "encendida" : "apagada")))));

        d.register(root);

        // compatibilidad: comandos del mod BEI DPB que llamaban versiones anteriores del datapack
        d.register(Commands.literal("end_island").requires(s -> s.hasPermission(2))
                .then(Commands.literal("reset").executes(c -> { IslandService.reset(end(c)); return 1; }))
                .then(Commands.literal("dpb_summon").executes(c -> { IslandService.summon(end(c)); return 1; })));
    }

    // ============================================================================================ utilidades

    static ServerLevel end(CommandContext<CommandSourceStack> c) {
        return IslandService.end(c.getSource().getServer());
    }

    private static int ok(CommandContext<CommandSourceStack> c, String msg) {
        c.getSource().sendSuccess(() -> Component.literal(msg).withStyle(ChatFormatting.LIGHT_PURPLE), true);
        return 1;
    }

    /** Ejecuta dke:<path> como lo haria /function (mismo origen, mismos permisos). */
    private static int fn(CommandContext<CommandSourceStack> c, String path) {
        CommandSourceStack src = c.getSource();
        ResourceLocation id = ResourceLocation.fromNamespaceAndPath("dke", path);
        if (src.getServer().getFunctions().get(id).isEmpty()) {
            src.sendFailure(Component.literal("No existe la funcion " + id + " (mira /dpb help force)"));
            return 0;
        }
        src.getServer().getCommands().performPrefixedCommand(src, "function " + id);
        return 1;
    }

    /** Nombres (sin prefijo) de las funciones dke:<prefix>*. */
    static List<String> functions(MinecraftServer server, String prefix) {
        return java.util.stream.StreamSupport.stream(server.getFunctions().getFunctionNames().spliterator(), false)
                .filter(id -> id.getNamespace().equals("dke") && id.getPath().startsWith(prefix))
                .map(id -> id.getPath().substring(prefix.length()))
                .sorted().toList();
    }

    private static int brain(CommandContext<CommandSourceStack> c, boolean on) {
        MinecraftServer s = c.getSource().getServer();
        DpbSettings.get(s).setDragonBrain(on);
        Scores.set(s, "$brain", "dke.compat", on ? 1 : 0);
        return ok(c, "IA del dragon " + (on ? "encendida" : "apagada (vuelo de vanilla + empujones del datapack)"));
    }

    private static int debug(CommandContext<CommandSourceStack> c, boolean on) {
        DpbSettings.get(c.getSource().getServer()).setDragonDebug(on);
        return ok(c, "Avisos de la IA del dragon " + (on ? "encendidos" : "apagados"));
    }

    private static int islandStatus(CommandContext<CommandSourceStack> c) {
        ServerLevel end = end(c);
        IslandData d = IslandData.get(end);
        String s = "Isla: " + (d.green ? "verde" : "end stone") + (Garden.busy() ? " (cambiando)" : "")
                + " | portal y" + (d.hasPortal() ? d.portalY : "?") + " | estanques " + d.ponds.size()
                + " | rio " + (d.riverSeed != 0 ? "si" : "no") + " | adornos " + d.decor.size()
                + " | agua " + d.water.length + " bloques";
        return ok(c, s);
    }

    @SuppressWarnings("unused")
    private static Stream<String> none() { return Stream.empty(); }
}
