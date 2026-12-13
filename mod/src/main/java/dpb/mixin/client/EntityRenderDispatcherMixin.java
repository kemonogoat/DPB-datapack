package dpb.mixin.client;

import dpb.vfx.Atoms;
import net.minecraft.client.renderer.culling.Frustum;
import net.minecraft.client.renderer.entity.EntityRenderDispatcher;
import net.minecraft.world.entity.Entity;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfoReturnable;

/** DPB mod 1.0.16: no dibuja la carga ignea de los proyectiles que son un atomo (dpb.vfx.Atoms). */
@Mixin(EntityRenderDispatcher.class)
public abstract class EntityRenderDispatcherMixin {
    @Inject(method = "shouldRender", at = @At("HEAD"), cancellable = true)
    private void dpb$atom(Entity e, Frustum f, double x, double y, double z, CallbackInfoReturnable<Boolean> ci) {
        if (!Atoms.IDS.isEmpty() && Atoms.IDS.contains(e.getId())) ci.setReturnValue(false);
    }
}
