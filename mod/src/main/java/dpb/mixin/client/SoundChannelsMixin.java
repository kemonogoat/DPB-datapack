package dpb.mixin.client;

import com.mojang.blaze3d.audio.Library;
import net.minecraft.util.Mth;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Redirect;

/**
 * Mas canales de streaming (vanilla: 8 como mucho). La musica de la pelea encadena pistas largas, intros y fundidos que se
 * solapan; al llenarse los 8 canales el juego no arrancaba la pista nueva (cortes y bucles que no volvian a sonar).
 */
@Mixin(Library.class)
public abstract class SoundChannelsMixin {
    @Redirect(method = "init", at = @At(value = "INVOKE", target = "Lnet/minecraft/util/Mth;clamp(III)I", ordinal = 0))
    private int dpb$streams(int value, int min, int max) {
        return Mth.clamp(value, min, 16);
    }
}
