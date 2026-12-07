package dpb.mixin;

import net.minecraft.server.level.ServerBossEvent;
import net.minecraft.world.entity.boss.wither.WitherBoss;
import org.spongepowered.asm.mixin.Final;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.Shadow;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;

/** RAID: los withers de Set of Fools (tags dke.rbt y dke.p1wt) no muestran su barra de jefe. */
@Mixin(WitherBoss.class)
public abstract class WitherBossMixin {
    @Shadow @Final private ServerBossEvent bossEvent;

    @Inject(method = "customServerAiStep", at = @At("TAIL"))
    private void dpb$hideBar(CallbackInfo ci) {
        var tags = ((WitherBoss) (Object) this).getTags();
        if (tags.contains("dke.rbt") || tags.contains("dke.p1wt")) this.bossEvent.setVisible(false);
    }
}
