package com.yungnickyoung.minecraft.betterendisland.world;

import net.minecraft.commands.CommandSourceStack;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.world.phys.Vec3;

/**
 * DPB edition: calls functions of the Dragon Prime Battle datapack during the crystal summoning
 * animation (dke:sm/*). If the datapack is not installed the command fails silently.
 */
public final class DPBHooks {
    private DPBHooks() {}

    public static void run(ServerLevel level, String command) {
        MinecraftServer server = level.getServer();
        if (server.getFunctions().get(net.minecraft.resources.ResourceLocation.parse(command.split(" ")[1])).isEmpty()) return;
        CommandSourceStack source = server.createCommandSourceStack()
                .withLevel(level)
                .withPosition(new Vec3(0.5, 64, 0.5))
                .withPermission(4)
                .withSuppressedOutput();
        server.getCommands().performPrefixedCommand(source, command);
    }

    /** First tick of a spike: the next tower to activate (index i of n, crystal position x y z). */
    public static void spikeStart(ServerLevel level, int i, int n, int x, int y, int z) {
        run(level, "function dke:sm/next {i:" + i + ",n:" + n + ",x:" + x + ",y:" + y + ",z:" + z + "}");
    }

    /** Last tick of a spike: the tower is placed with its crystal (active). */
    public static void spikeDone(ServerLevel level, int i, int x, int y, int z) {
        run(level, "function dke:sm/on {i:" + i + ",x:" + x + ",y:" + y + ",z:" + z + "}");
    }

    /** All spikes summoned. */
    public static void end(ServerLevel level) {
        run(level, "function dke:sm/end");
    }
}
