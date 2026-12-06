package com.yungnickyoung.minecraft.betterendisland;

import com.yungnickyoung.minecraft.betterendisland.dpb.RaidWardenSonicBoom;
import com.yungnickyoung.minecraft.betterendisland.module.ConfigModuleNeoForge;
import net.neoforged.bus.api.IEventBus;
import net.neoforged.fml.ModContainer;
import net.neoforged.fml.common.Mod;
import net.neoforged.neoforge.common.NeoForge;

@Mod(BetterEndIslandCommon.MOD_ID)
public class BetterEndIslandNeoForge {
    public static IEventBus loadingContextEventBus;

    public BetterEndIslandNeoForge(IEventBus eventBus, ModContainer container) {
        BetterEndIslandNeoForge.loadingContextEventBus = eventBus;

        BetterEndIslandCommon.init();
        ConfigModuleNeoForge.init(container);
        NeoForge.EVENT_BUS.register(RaidWardenSonicBoom.class);
    }
}