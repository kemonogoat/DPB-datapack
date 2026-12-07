package dpb.mixin;

import dpb.ai.dragon.DragonBrain;
import net.minecraft.world.entity.boss.enderdragon.EnderDragon;
import net.minecraft.world.entity.boss.enderdragon.phases.AbstractDragonPhaseInstance;
import net.minecraft.world.entity.boss.enderdragon.phases.DragonLandingApproachPhase;
import net.minecraft.world.phys.Vec3;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfoReturnable;

/** IA DEL DRAGON: aproximacion para posarse en planeo hasta la punta del pincho (sin el tp al centro). */
@Mixin(DragonLandingApproachPhase.class)
public abstract class DragonLandingApproachMixin extends AbstractDragonPhaseInstance {
    private DragonLandingApproachMixin(EnderDragon dragon) {
        super(dragon);
    }

    @Inject(method = "begin", at = @At("HEAD"))
    private void dpb$begin(CallbackInfo ci) {
        DragonBrain.resetApproach(this.dragon);
    }

    @Inject(method = "doServerTick", at = @At("HEAD"), cancellable = true)
    private void dpb$tick(CallbackInfo ci) {
        if (DragonBrain.controls(this.dragon)) {
            DragonBrain.approachTick(this.dragon);
            ci.cancel();
        }
    }

    @Inject(method = "getFlyTargetLocation", at = @At("HEAD"), cancellable = true)
    private void dpb$target(CallbackInfoReturnable<Vec3> cir) {
        if (DragonBrain.controls(this.dragon)) cir.setReturnValue(DragonBrain.approachTarget(this.dragon));
    }
}
