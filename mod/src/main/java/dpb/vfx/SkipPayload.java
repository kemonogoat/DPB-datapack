package dpb.vfx;

import dpb.core.Dpb;
import io.netty.buffer.ByteBuf;
import net.minecraft.network.codec.StreamCodec;
import net.minecraft.network.protocol.common.custom.CustomPacketPayload;
import net.minecraft.resources.ResourceLocation;

/**
 * DPB mod 1.0.28: cliente -> servidor: el jugador mantuvo los dos clics para saltar la cinematica en curso (lo atiende CineSkip).
 * Forzar: durante una cinematica, mantener clic izquierdo + derecho.
 */
public record SkipPayload() implements CustomPacketPayload {
    public static final SkipPayload INSTANCE = new SkipPayload();
    public static final Type<SkipPayload> TYPE = new Type<>(ResourceLocation.fromNamespaceAndPath(Dpb.VFX_NAMESPACE, "cineskip"));
    public static final StreamCodec<ByteBuf, SkipPayload> CODEC = StreamCodec.unit(INSTANCE);

    @Override
    public Type<? extends CustomPacketPayload> type() { return TYPE; }
}
