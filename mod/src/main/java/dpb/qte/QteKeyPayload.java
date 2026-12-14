package dpb.qte;

import dpb.core.Dpb;
import net.minecraft.network.FriendlyByteBuf;
import net.minecraft.network.codec.StreamCodec;
import net.minecraft.network.protocol.common.custom.CustomPacketPayload;
import net.minecraft.resources.ResourceLocation;

/**
 * DPB mod 1.0.31: cliente -> servidor: teclas del QTE. down = mascara de Qte.KEYS pulsadas ahora; pressed = indice de la tecla
 * que se acaba de pulsar (-1 si solo cambio la mascara). Solo se manda con un QTE en curso; el servidor decide el resultado.
 * Forzar: pulsar teclas durante /dpbqte play.
 */
public record QteKeyPayload(int down, int pressed) implements CustomPacketPayload {
    public static final Type<QteKeyPayload> TYPE = new Type<>(ResourceLocation.fromNamespaceAndPath(Dpb.VFX_NAMESPACE, "qte_key"));
    public static final StreamCodec<FriendlyByteBuf, QteKeyPayload> CODEC = StreamCodec.of(
            (b, p) -> { b.writeVarInt(p.down); b.writeVarInt(p.pressed + 1); },
            b -> new QteKeyPayload(b.readVarInt(), b.readVarInt() - 1));

    @Override
    public Type<? extends CustomPacketPayload> type() { return TYPE; }
}
