package dpb.mixin.client;

import dpb.vfx.client.MusicLoops;
import net.minecraft.client.sounds.SoundManager;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.sounds.SoundSource;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;

/** DPB mod 1.0.14: MusicLoops se entera de cada stopsound (parar y relanzar un tema en el mismo tick ya no lo deja mudo). */
@Mixin(SoundManager.class)
public abstract class StopMusicMixin {
    @Inject(method = "stop(Lnet/minecraft/resources/ResourceLocation;Lnet/minecraft/sounds/SoundSource;)V", at = @At("HEAD"))
    private void dpb$stopped(ResourceLocation id, SoundSource src, CallbackInfo ci) {
        MusicLoops.stopped(id, src);
    }
}
