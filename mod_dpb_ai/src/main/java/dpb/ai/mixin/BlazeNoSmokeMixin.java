package dpb.ai.mixin;

import net.minecraft.core.particles.ParticleOptions;
import net.minecraft.world.entity.monster.Blaze;
import net.minecraft.world.level.Level;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Redirect;

/** 3.1.0: los blazes ya no sueltan el humo vanilla (LARGE_SMOKE de Blaze.aiStep en el cliente) */
@Mixin(Blaze.class)
public abstract class BlazeNoSmokeMixin {
    @Redirect(method = "aiStep", require = 0, at = @At(value = "INVOKE",
            target = "Lnet/minecraft/world/level/Level;addParticle(Lnet/minecraft/core/particles/ParticleOptions;DDDDDD)V"))
    private void dpb$noSmoke(Level level, ParticleOptions p, double x, double y, double z, double vx, double vy, double vz) { }
}
