package dpb.mixin.client;

import net.minecraft.client.Camera;
import net.minecraft.world.phys.Vec3;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.gen.Invoker;

/** DPB mod 1.0.2: mover la camara a mano (camara cinematografica de la invocacion, dpb.vfx.client.Cinema). */
@Mixin(Camera.class)
public interface CameraAccess {
    @Invoker("setPosition")
    void dpb$setPosition(Vec3 pos);
}
