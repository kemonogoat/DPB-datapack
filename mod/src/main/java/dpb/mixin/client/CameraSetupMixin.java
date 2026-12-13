package dpb.mixin.client;

import net.minecraft.client.Camera;
import net.minecraft.world.level.BlockGetter;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.phys.Vec3;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.Shadow;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;

/**
 * DPB mod 1.0.2c: NeoForge lanza ComputeCameraAngles al principio de Camera.setup, antes de que vanilla ponga la camara
 * en los ojos del jugador: la posicion de la camara cinematografica (Cinema) se aplica aqui, al final de setup.
 */
@Mixin(Camera.class)
public abstract class CameraSetupMixin {
    @Shadow protected abstract void setPosition(Vec3 pos);

    @Inject(method = "setup", at = @At("TAIL"))
    private void dpb$cinemaPos(BlockGetter level, Entity entity, boolean detached, boolean mirror, float pt, CallbackInfo ci) {
        Vec3 p = dpb.vfx.client.Cinema.overridePos(pt);   // DPB mod 1.0.27: con el tiempo del frame
        if (p != null) setPosition(p);
    }
}
