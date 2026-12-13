package dpb.mixin.client;

import com.mojang.blaze3d.vertex.PoseStack;
import com.mojang.blaze3d.vertex.VertexConsumer;
import net.minecraft.client.renderer.entity.EnderDragonRenderer;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.gen.Invoker;

/** DPB mod 1.0.44: acceso a los rayos vanilla de la muerte del dragon (EnderDragonRenderer.renderRays, privado) / ejecutor: cliente
 *  (DragonSkins, muerte de Chaos Prison) / forzar: /dpbhook cpdeath start. */
@Mixin(EnderDragonRenderer.class)
public interface DragonRaysAccess {
    @Invoker("renderRays")
    static void dpb$rays(PoseStack ps, float f, VertexConsumer vc) { throw new AssertionError(); }
}
