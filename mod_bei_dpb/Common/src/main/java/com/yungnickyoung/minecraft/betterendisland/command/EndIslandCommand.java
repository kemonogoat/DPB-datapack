package com.yungnickyoung.minecraft.betterendisland.command;

import com.mojang.brigadier.CommandDispatcher;
import com.mojang.brigadier.arguments.BoolArgumentType;
import com.yungnickyoung.minecraft.betterendisland.world.IBetterDragonFight;
import net.minecraft.commands.CommandBuildContext;
import net.minecraft.commands.CommandSourceStack;
import net.minecraft.commands.Commands;
import net.minecraft.network.chat.Component;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.world.level.Level;

public class EndIslandCommand {
    public static void register(CommandDispatcher<CommandSourceStack> dispatcher, CommandBuildContext ctx, Commands.CommandSelection selection) {
        dispatcher.register(Commands.literal("end_island")
                .requires((source) -> source.hasPermission(2))
                .then(Commands.literal("reset")
                        .executes(context -> executeReset(context.getSource(), false))
                        .then(Commands.argument("forceNewPortalPos", BoolArgumentType.bool())
                                .executes(context -> executeReset(context.getSource(), BoolArgumentType.getBool(context, "forceNewPortalPos")))))
                .then(Commands.literal("dpb_summon")
                        .executes(context -> executeDpbSummon(context.getSource())))
        );
    }

    /** Dragon Prime Battle edition: instant dragon summon (pillars + crystals + dragon), used by the datapack. */
    public static int executeDpbSummon(CommandSourceStack commandSource) {
        ServerLevel serverLevel = commandSource.getServer().getLevel(Level.END);
        if (serverLevel == null || serverLevel.getDragonFight() == null) {
            commandSource.sendFailure(Component.literal("Could not find the dragon fight."));
            return 0;
        }
        boolean ok = ((IBetterDragonFight) serverLevel.getDragonFight()).dpbInstantSummon();
        if (!ok) {
            commandSource.sendFailure(Component.literal("The dragon can't be summoned now."));
            return 0;
        }
        commandSource.sendSuccess(() -> Component.literal("Ender Dragon summoned."), false);
        return 1;
    }

    public static int executeReset(CommandSourceStack commandSource, boolean forcePortalPosReset) {
        ServerLevel serverLevel = commandSource.getServer().getLevel(Level.END);
        if (serverLevel == null) {
            commandSource.sendFailure(Component.literal("Could not find the End dimension."));
            return -1;
        }
        if (serverLevel.getDragonFight() == null) {
            commandSource.sendFailure(Component.literal("Could not find the dragon fight."));
            return -1;
        }
        IBetterDragonFight dragonFight = (IBetterDragonFight) serverLevel.getDragonFight(); // Cast to custom interface
        dragonFight.reset(forcePortalPosReset);
        commandSource.sendSuccess(() -> Component.literal("Ender Dragon fight has been reset."), false);
        return 1;
    }
}
