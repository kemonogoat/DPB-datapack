package dpb.mixin;

import dpb.island.IslandService;
import net.minecraft.core.BlockPos;
import net.minecraft.network.chat.Component;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.server.level.ServerBossEvent;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.world.level.dimension.end.EndDragonFight;
import org.spongepowered.asm.mixin.Final;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.Shadow;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;

/**
 * ISLA: el portal de salida es el pincho central de Dragon Prime Battle (dpb.island.CenterSpike), no el podio vanilla.
 * BARRA: la barra vanilla del dragon nace con el nombre en la fuente invisible dke:blank (antes salia un "Ender Dragon"
 * suelto hasta que las funciones le ponian nombre al dragon); la barra visible es dke:phase de las funciones.
 */
@Mixin(EndDragonFight.class)
public abstract class EndDragonFightMixin {
    @Shadow @Final private ServerLevel level;
    @Shadow private BlockPos portalLocation;
    @Shadow @Final private ServerBossEvent dragonEvent;

    @Inject(method = "<init>", at = @At("TAIL"))
    private void dpb$blankBar(CallbackInfo ci) {
        this.dragonEvent.setName(Component.literal("Ender Dragon")
                .withStyle(st -> st.withFont(ResourceLocation.fromNamespaceAndPath("dke", "blank"))));
    }

    @Inject(method = "spawnExitPortal", at = @At("HEAD"), cancellable = true)
    private void dpb$exitPortal(boolean active, CallbackInfo ci) {
        this.portalLocation = IslandService.placeExitPortal(this.level, active);
        ci.cancel();
    }
}
