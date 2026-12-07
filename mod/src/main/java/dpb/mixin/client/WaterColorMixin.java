package dpb.mixin.client;

import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.BiomeColors;
import net.minecraft.core.BlockPos;
import net.minecraft.world.level.BlockAndTintGetter;
import net.minecraft.world.level.Level;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfoReturnable;

/** El agua del End (estanques del jardin) es morada. */
@Mixin(BiomeColors.class)
public abstract class WaterColorMixin {
    @Inject(method = "getAverageWaterColor", at = @At("HEAD"), cancellable = true)
    private static void dpb$purple(BlockAndTintGetter g, BlockPos pos, CallbackInfoReturnable<Integer> cir) {
        var l = Minecraft.getInstance().level;
        if (l != null && l.dimension() == Level.END) cir.setReturnValue(0x9B3FE0);
    }
}
