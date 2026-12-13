package dpb.mixin.client;

import com.llamalad7.mixinextras.injector.ModifyExpressionValue;
import dpb.vfx.Atoms;
import net.minecraft.core.particles.ParticleOptions;
import net.minecraft.world.entity.projectile.AbstractHurtingProjectile;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;

/** DPB mod 1.0.16: los proyectiles atomo no sueltan humo ni aliento de dragon (dpb.vfx.Atoms). */
@Mixin(AbstractHurtingProjectile.class)
public abstract class HurtingProjectileMixin {
    @ModifyExpressionValue(method = "tick", at = @At(value = "INVOKE",
            target = "Lnet/minecraft/world/entity/projectile/AbstractHurtingProjectile;getTrailParticle()Lnet/minecraft/core/particles/ParticleOptions;"))
    private ParticleOptions dpb$atom(ParticleOptions p) {
        AbstractHurtingProjectile self = (AbstractHurtingProjectile) (Object) this;
        return self.level().isClientSide && Atoms.IDS.contains(self.getId()) ? null : p;
    }
}
