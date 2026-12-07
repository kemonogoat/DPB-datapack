package dpb.mixin;

import dpb.island.IslandService;
import net.minecraft.core.BlockPos;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.world.level.dimension.end.EndDragonFight;
import org.spongepowered.asm.mixin.Final;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.Shadow;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;

/** ISLA: el portal de salida es el pincho central de Dragon Prime Battle (dpb.island.CenterSpike), no el podio vanilla. */
@Mixin(EndDragonFight.class)
public abstract class EndDragonFightMixin {
    @Shadow @Final private ServerLevel level;
    @Shadow private BlockPos portalLocation;

    @Inject(method = "spawnExitPortal", at = @At("HEAD"), cancellable = true)
    private void dpb$exitPortal(boolean active, CallbackInfo ci) {
        this.portalLocation = IslandService.placeExitPortal(this.level, active);
        ci.cancel();
    }
}
