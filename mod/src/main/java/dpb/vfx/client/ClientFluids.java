package dpb.vfx.client;

import dpb.block.DpbFluids;
import net.minecraft.resources.ResourceLocation;
import net.neoforged.bus.api.IEventBus;
import net.neoforged.neoforge.client.extensions.common.IClientFluidTypeExtensions;
import net.neoforged.neoforge.client.extensions.common.RegisterClientExtensionsEvent;

/** DPB mod 1.0.2g: texturas de la lava morada como fluido (la misma textura animada quieta y corriendo). */
public final class ClientFluids {
    private static final ResourceLocation TEX = ResourceLocation.fromNamespaceAndPath("dpb", "block/purple_lava");

    private ClientFluids() {}

    public static void init(IEventBus modBus) {
        modBus.addListener(ClientFluids::onExtensions);
    }

    private static void onExtensions(RegisterClientExtensionsEvent e) {
        e.registerFluidType(new IClientFluidTypeExtensions() {
            @Override public ResourceLocation getStillTexture() { return TEX; }
            @Override public ResourceLocation getFlowingTexture() { return TEX; }
        }, DpbFluids.PURPLE_LAVA_TYPE.get());
    }
}
