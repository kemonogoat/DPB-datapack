package dpb.vfx;

import dpb.core.Dpb;
import net.minecraft.network.RegistryFriendlyByteBuf;
import net.minecraft.network.codec.StreamCodec;
import net.minecraft.network.protocol.common.custom.CustomPacketPayload;
import net.minecraft.resources.ResourceLocation;

/**
 * DPB mod 1.0.24: figura de VFX de un golpe (/dpbvfx shape -> vfx.client.AttackFx.shape): muchos puntos con el mismo estilo, color y
 * tamano en un solo paquete. data = 8 floats por punto (x y z absolutos, dx dy dz, velocidad, cantidad), como "particle".
 */
public record ShapePayload(int style, int color, float size, float[] data) implements CustomPacketPayload {
    public static final Type<ShapePayload> TYPE = new Type<>(ResourceLocation.fromNamespaceAndPath(Dpb.VFX_NAMESPACE, "shape"));
    public static final StreamCodec<RegistryFriendlyByteBuf, ShapePayload> CODEC = StreamCodec.ofMember(ShapePayload::write, ShapePayload::read);

    private static ShapePayload read(RegistryFriendlyByteBuf b) {
        int st = b.readByte(), col = b.readInt();
        float sz = b.readFloat();
        float[] d = new float[Math.min(4096, b.readVarInt()) * 8];
        for (int i = 0; i < d.length; i++) d[i] = b.readFloat();
        return new ShapePayload(st, col, sz, d);
    }

    private void write(RegistryFriendlyByteBuf b) {
        b.writeByte(style); b.writeInt(color); b.writeFloat(size);
        b.writeVarInt(data.length / 8);
        for (float v : data) b.writeFloat(v);
    }

    @Override
    public Type<? extends CustomPacketPayload> type() { return TYPE; }
}
