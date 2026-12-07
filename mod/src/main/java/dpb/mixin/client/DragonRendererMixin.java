package dpb.mixin.client;

import com.mojang.blaze3d.vertex.PoseStack;
import dpb.vfx.client.DragonSkins;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.client.renderer.entity.EnderDragonRenderer;
import net.minecraft.world.entity.boss.enderdragon.EnderDragon;
import org.spongepowered.asm.mixin.Final;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.Shadow;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;

/** Modelo y textura del dragon segun la fase (DragonSkins), sin ETF/EMF. */
@Mixin(EnderDragonRenderer.class)
public abstract class DragonRendererMixin {
    @Shadow @Final private EnderDragonRenderer.DragonModel model;

    @Inject(method = "render(Lnet/minecraft/world/entity/boss/enderdragon/EnderDragon;FFLcom/mojang/blaze3d/vertex/PoseStack;Lnet/minecraft/client/renderer/MultiBufferSource;I)V",
            at = @At("HEAD"), cancellable = true)
    private void dpb$skin(EnderDragon d, float yaw, float pt, PoseStack ps, MultiBufferSource buf, int light, CallbackInfo ci) {
        if (DragonSkins.render(d, model, pt, ps, buf, light)) ci.cancel();
    }
}
