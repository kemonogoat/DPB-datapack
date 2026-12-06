package com.yungnickyoung.minecraft.betterendisland.mixin;

import net.minecraft.server.level.ServerBossEvent;
import net.minecraft.world.entity.EntityType;
import net.minecraft.world.entity.boss.wither.WitherBoss;
import net.minecraft.world.entity.monster.Monster;
import net.minecraft.world.level.Level;
import org.spongepowered.asm.mixin.Final;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.Shadow;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;

/**
 * DPB edition: the withers of the Dragon Prime Battle datapack (tags "dke.rbt" = Set of Fools raid,
 * "dke.p1wt" = Chaos Prison intro) have no boss health bar. Other withers are vanilla.
 */
@Mixin(WitherBoss.class)
public abstract class WitherBossMixin extends Monster {
    @Shadow @Final private ServerBossEvent bossEvent;

    protected WitherBossMixin(EntityType<? extends Monster> type, Level level) {
        super(type, level);
    }

    @Inject(method = "customServerAiStep", at = @At("TAIL"))
    private void betterendisland_dpbHideBar(CallbackInfo ci) {
        if (this.getTags().contains("dke.rbt") || this.getTags().contains("dke.p1wt")) {
            this.bossEvent.setVisible(false);
            this.bossEvent.removeAllPlayers();
        }
    }
}
