package dpb.mixin;

import net.minecraft.world.entity.Display;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.gen.Invoker;

/** Para suavizar los item_display de las funciones que se mueven con tp cada tick (DragonPrimeBattle.onJoin). */
@Mixin(Display.class)
public interface DisplayAccess {
    @Invoker("setPosRotInterpolationDuration")
    void dpb$setTeleportDuration(int ticks);

    @Invoker("getPosRotInterpolationDuration")
    int dpb$getTeleportDuration();
}
