package dpb.mixin;

import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.entity.boss.wither.WitherBoss;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;

/**
 * Los withers de la pelea (cualquier tag dke.*: raid, intro de Set of Fools) no muestran barra de jefe ni su nombre: nunca
 * se anade a nadie a su barra. Va en startSeenByPlayer porque estos withers tienen NoAI y su IA no corre.
 */
@Mixin(WitherBoss.class)
public abstract class WitherBossMixin {
    @Inject(method = "startSeenByPlayer", at = @At("HEAD"), cancellable = true)
    private void dpb$noBar(ServerPlayer player, CallbackInfo ci) {
        for (String t : ((WitherBoss) (Object) this).getTags()) {
            if (t.startsWith("dke.")) {
                ci.cancel();
                return;
            }
        }
    }
}
