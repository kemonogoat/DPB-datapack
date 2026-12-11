package dpb.vfx.client;

import com.mojang.blaze3d.shaders.FogShape;
import com.mojang.blaze3d.systems.RenderSystem;
import dpb.block.DpbFluids;
import net.minecraft.client.Camera;
import net.minecraft.client.multiplayer.ClientLevel;
import net.minecraft.client.renderer.FogRenderer;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.world.effect.MobEffects;
import net.minecraft.world.entity.LivingEntity;
import net.neoforged.bus.api.IEventBus;
import net.neoforged.neoforge.client.extensions.common.IClientFluidTypeExtensions;
import net.neoforged.neoforge.client.extensions.common.RegisterClientExtensionsEvent;
import org.joml.Vector3f;

/**
 * DPB mod 1.0.2g: lava morada como fluido en el cliente: textura quieta (16 px) y corriendo (32 px, encaja por los bordes:
 * se ve como una sola superficie) y, con la camara dentro, niebla morada muy cerrada como la lava normal.
 */
public final class ClientFluids {
    private static final ResourceLocation STILL = ResourceLocation.fromNamespaceAndPath("dpb", "block/purple_lava");
    private static final ResourceLocation FLOW = ResourceLocation.fromNamespaceAndPath("dpb", "block/purple_lava_flow");

    private ClientFluids() {}

    public static void init(IEventBus modBus) {
        modBus.addListener(ClientFluids::onExtensions);
    }

    /** 1.0.2g: texturas + niebla de inmersion (color y distancia de la lava vanilla, en morado). */
    private static void onExtensions(RegisterClientExtensionsEvent e) {
        e.registerFluidType(new IClientFluidTypeExtensions() {
            @Override public ResourceLocation getStillTexture() { return STILL; }
            @Override public ResourceLocation getFlowingTexture() { return FLOW; }

            // 1.0.2g: dentro de la lava morada todo se ve morado
            @Override public Vector3f modifyFogColor(Camera cam, float pt, ClientLevel lv, int dist, float dark, Vector3f col) {
                return new Vector3f(0.42f, 0.08f, 0.62f);
            }

            // 1.0.2g: niebla cerrada como la lava (algo mas abierta con resistencia al fuego o en espectador)
            @Override public void modifyFogRender(Camera cam, FogRenderer.FogMode mode, float far, float pt, float near, float farD, FogShape shape) {
                float s = 0.25f, f = 1.0f;
                if (cam.getEntity().isSpectator()) { s = -8f; f = far * 0.5f; }
                else if (cam.getEntity() instanceof LivingEntity le && le.hasEffect(MobEffects.FIRE_RESISTANCE)) { s = 0f; f = 5f; }
                RenderSystem.setShaderFogStart(s);
                RenderSystem.setShaderFogEnd(f);
                RenderSystem.setShaderFogShape(FogShape.SPHERE);
            }
        }, DpbFluids.DRAGON_BLOOD_TYPE.get());
    }
}
