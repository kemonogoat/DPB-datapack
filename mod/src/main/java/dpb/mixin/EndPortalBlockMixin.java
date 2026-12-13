package dpb.mixin;

import dpb.island.ArrivalPlatform;
import net.minecraft.core.BlockPos;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.level.Level;
import net.minecraft.world.level.ServerLevelAccessor;
import net.minecraft.world.level.block.EndPortalBlock;
import net.minecraft.world.level.levelgen.feature.EndPlatformFeature;
import net.minecraft.world.level.portal.DimensionTransition;
import net.minecraft.world.phys.Vec3;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.Redirect;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfoReturnable;

/** ISLA: al entrar al End se llega a la plataforma con puente (dpb.island.ArrivalPlatform) y no a la de obsidiana. */
@Mixin(EndPortalBlock.class)
public abstract class EndPortalBlockMixin {
    @Redirect(method = "getPortalDestination", at = @At(value = "INVOKE",
            target = "Lnet/minecraft/world/level/levelgen/feature/EndPlatformFeature;createEndPlatform(Lnet/minecraft/world/level/ServerLevelAccessor;Lnet/minecraft/core/BlockPos;Z)V"))
    private void dpb$noObsidianPlatform(ServerLevelAccessor level, BlockPos pos, boolean drops) {
        // la plataforma propia se construye en dpb$arrival
    }

    @Inject(method = "getPortalDestination", at = @At("RETURN"), cancellable = true)
    private void dpb$arrival(ServerLevel from, Entity entity, BlockPos portal, CallbackInfoReturnable<DimensionTransition> cir) {
        DimensionTransition t = cir.getReturnValue();
        if (t == null || t.newLevel().dimension() != Level.END) return;
        Vec3 pos = ArrivalPlatform.spawn(t.newLevel());
        cir.setReturnValue(new DimensionTransition(t.newLevel(), pos, Vec3.ZERO, 90f, 0f, t.missingRespawnBlock(), t.postDimensionTransition()));
    }

    // DPB mod 1.0.45: sin el humo vanilla (SMOKE) que sueltan los bloques de portal del centro de la isla en el End (parecia
    // viento) / ejecutor: cliente (animateTick) / forzar: mirar el portal del centro (CenterSpike) en Set of Fools
    @Inject(method = "animateTick", at = @At("HEAD"), cancellable = true)
    private void dpb$noSmoke(net.minecraft.world.level.block.state.BlockState st, Level level, BlockPos pos, net.minecraft.util.RandomSource r, CallbackInfo ci) {
        if (level.dimension() == Level.END) ci.cancel();
    }
}
