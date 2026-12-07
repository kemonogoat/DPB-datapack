package dpb.mixin;

import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.Pseudo;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfoReturnable;

/**
 * Compatibilidad con BetterEnd (si esta instalado): la isla central es de DPB. Sin pilares, portal, spawn ni plataforma
 * de obsidiana de BetterEnd, y altura de los pilares la de su definicion (no la guardada por BetterEnd).
 */
@Pseudo
@Mixin(targets = "org.betterx.betterend.world.generator.GeneratorOptions", remap = false)
public abstract class BetterEndOptionsMixin {
    @Inject(method = "replacePillars", at = @At("HEAD"), cancellable = true, require = 0, remap = false)
    private static void dpb$pillars(CallbackInfoReturnable<Boolean> cir) { cir.setReturnValue(false); }

    @Inject(method = "replacePortal", at = @At("HEAD"), cancellable = true, require = 0, remap = false)
    private static void dpb$portal(CallbackInfoReturnable<Boolean> cir) { cir.setReturnValue(false); }

    @Inject(method = "changeSpawn", at = @At("HEAD"), cancellable = true, require = 0, remap = false)
    private static void dpb$spawn(CallbackInfoReturnable<Boolean> cir) { cir.setReturnValue(false); }

    @Inject(method = "generateObsidianPlatform", at = @At("HEAD"), cancellable = true, require = 0, remap = false)
    private static void dpb$platform(CallbackInfoReturnable<Boolean> cir) { cir.setReturnValue(false); }

    @Inject(method = "isDirectSpikeHeight", at = @At("HEAD"), cancellable = true, require = 0, remap = false)
    private static void dpb$height(CallbackInfoReturnable<Boolean> cir) { cir.setReturnValue(true); }
}
