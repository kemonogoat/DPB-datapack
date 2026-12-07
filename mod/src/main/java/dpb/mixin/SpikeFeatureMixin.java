package dpb.mixin;

import dpb.island.Pillars;
import net.minecraft.server.level.WorldGenRegion;
import net.minecraft.util.RandomSource;
import net.minecraft.world.level.ServerLevelAccessor;
import net.minecraft.world.level.WorldGenLevel;
import net.minecraft.world.level.levelgen.feature.SpikeFeature;
import net.minecraft.world.level.levelgen.feature.configurations.SpikeConfiguration;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfoReturnable;

import java.util.List;

/**
 * ISLA: pilares de YUNG a radio 64 en todo el juego. Al generar el mundo, enteros y sin cristal; cuando el combate los
 * vuelve a poner (reaparicion), rotos con cristal. Prioridad alta: va antes que el SpikeFeatureMixin de BetterEnd.
 */
@Mixin(value = SpikeFeature.class, priority = 2000)
public abstract class SpikeFeatureMixin {
    @Inject(method = "getSpikesForLevel", at = @At("HEAD"), cancellable = true)
    private static void dpb$spikes(WorldGenLevel level, CallbackInfoReturnable<List<SpikeFeature.EndSpike>> cir) {
        cir.setReturnValue(Pillars.spikesFor(Pillars.keyFor(level.getSeed())));
    }

    @Inject(method = "placeSpike", at = @At("HEAD"), cancellable = true)
    private void dpb$place(ServerLevelAccessor level, RandomSource random, SpikeConfiguration config, SpikeFeature.EndSpike spike, CallbackInfo ci) {
        Pillars.place(level, random, spike, level instanceof WorldGenRegion, config.getCrystalBeamTarget(), config.isCrystalInvulnerable());
        ci.cancel();
    }
}
