package dpb.mixin.client;

import dpb.vfx.client.MusicLoops;
import net.minecraft.client.multiplayer.ClientLevel;
import net.minecraft.sounds.SoundEvent;
import net.minecraft.sounds.SoundSource;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;

/** Los temas en bucle de las funciones (playsound dke:music.*) los toca MusicLoops como bucle continuo. */
@Mixin(ClientLevel.class)
public abstract class LoopMusicMixin {
    @Inject(method = "playSound(DDDLnet/minecraft/sounds/SoundEvent;Lnet/minecraft/sounds/SoundSource;FFZJ)V", at = @At("HEAD"), cancellable = true)
    private void dpb$loop(double x, double y, double z, SoundEvent ev, SoundSource src, float vol, float pitch, boolean delay, long seed, CallbackInfo ci) {
        if (MusicLoops.play(ev, src, vol, pitch)) ci.cancel();
    }
}
