package dpb.mixin;

import dpb.ai.dragon.DragonBrain;
import net.minecraft.world.entity.boss.enderdragon.EnderDragon;
import net.minecraft.world.entity.boss.enderdragon.phases.AbstractDragonPhaseInstance;
import net.minecraft.world.entity.boss.enderdragon.phases.DragonHoldingPatternPhase;
import net.minecraft.world.phys.Vec3;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfoReturnable;

/** IA DEL DRAGON: la vuelta de espera la decide DragonBrain cuando la pelea de DPB controla al dragon. */
@Mixin(DragonHoldingPatternPhase.class)
public abstract class DragonHoldingPatternMixin extends AbstractDragonPhaseInstance {
    private DragonHoldingPatternMixin(EnderDragon dragon) {
        super(dragon);
    }

    @Inject(method = "doServerTick", at = @At("HEAD"), cancellable = true)
    private void dpb$tick(CallbackInfo ci) {
        if (DragonBrain.controls(this.dragon)) {
            DragonBrain.holdTick(this.dragon);
            ci.cancel();
        }
    }

    @Inject(method = "getFlyTargetLocation", at = @At("HEAD"), cancellable = true)
    private void dpb$target(CallbackInfoReturnable<Vec3> cir) {
        if (DragonBrain.controls(this.dragon)) cir.setReturnValue(DragonBrain.holdTarget(this.dragon));
    }
}
