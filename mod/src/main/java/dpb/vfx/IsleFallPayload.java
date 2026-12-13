package dpb.vfx;

import dpb.core.Dpb;
import net.minecraft.network.RegistryFriendlyByteBuf;
import net.minecraft.network.codec.StreamCodec;
import net.minecraft.network.protocol.common.custom.CustomPacketPayload;
import net.minecraft.resources.ResourceLocation;

/**
 * DPB mod 1.0.27: pedazo del borde de la isla que se suelta en el Final Roar (IslandBreak.edge -> vfx.client.IsleFall). Solo
 * visual: los bloques ya se quitaron en el servidor. pivot = bisagra (lado de dentro, abajo); (ox, oz) = hacia fuera;
 * rel[i] = posicion del bloque respecto a la bisagra empaquetada ((dx+128)<<16 | (dy+128)<<8 | (dz+128)); state[i] = id del estado.
 * Forzar: /dpbhook island edgefall
 */
public record IsleFallPayload(int px, int py, int pz, float ox, float oz, int seed, int[] rel, int[] state) implements CustomPacketPayload {
    public static final Type<IsleFallPayload> TYPE = new Type<>(ResourceLocation.fromNamespaceAndPath(Dpb.VFX_NAMESPACE, "islefall"));
    public static final StreamCodec<RegistryFriendlyByteBuf, IsleFallPayload> CODEC = StreamCodec.ofMember(IsleFallPayload::write, IsleFallPayload::read);
    public static final int MAX = 900;

    public static int pack(int dx, int dy, int dz) { return ((dx + 128) << 16) | ((dy + 128) << 8) | (dz + 128); }

    private static IsleFallPayload read(RegistryFriendlyByteBuf b) {
        int px = b.readVarInt(), py = b.readVarInt(), pz = b.readVarInt();
        float ox = b.readFloat(), oz = b.readFloat();
        int seed = b.readInt(), n = Math.min(MAX, b.readVarInt());
        int[] rel = new int[n], st = new int[n];
        for (int i = 0; i < n; i++) { rel[i] = b.readVarInt(); st[i] = b.readVarInt(); }
        return new IsleFallPayload(px, py, pz, ox, oz, seed, rel, st);
    }

    private void write(RegistryFriendlyByteBuf b) {
        b.writeVarInt(px); b.writeVarInt(py); b.writeVarInt(pz);
        b.writeFloat(ox); b.writeFloat(oz);
        b.writeInt(seed);
        int n = Math.min(MAX, rel.length);
        b.writeVarInt(n);
        for (int i = 0; i < n; i++) { b.writeVarInt(rel[i]); b.writeVarInt(state[i]); }
    }

    @Override
    public Type<? extends CustomPacketPayload> type() { return TYPE; }
}
