package com.yungnickyoung.minecraft.betterendisland.mixin;

import com.yungnickyoung.minecraft.betterendisland.world.DPBSpawn;
import net.minecraft.core.BlockPos;
import net.minecraft.world.level.block.EndPortalBlock;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Redirect;

/** DPB edition: players (and entities) arrive in the End at DPBSpawn.SPAWN instead of 100, 50, 0. */
@Mixin(EndPortalBlock.class)
public abstract class EndPortalBlockMixin {
    @Redirect(method = "getPortalDestination", at = @At(value = "FIELD", target = "Lnet/minecraft/server/level/ServerLevel;END_SPAWN_POINT:Lnet/minecraft/core/BlockPos;"))
    private BlockPos betterendisland_dpbSpawnPoint() {
        return DPBSpawn.SPAWN;
    }
}
