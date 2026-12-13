package dpb.vfx;

import dpb.core.Dpb;
import net.minecraft.network.RegistryFriendlyByteBuf;
import net.minecraft.network.codec.StreamCodec;
import net.minecraft.network.protocol.common.custom.CustomPacketPayload;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.phys.Vec3;

import java.util.ArrayList;
import java.util.List;

/** DPB mod 1.0.18: trozos de bloque que salen volando, solo visuales (IslandBreak, Pillars -> vfx.client.Debris). */
public record DebrisPayload(List<Piece> pieces) implements CustomPacketPayload {
    public record Piece(Vec3 pos, Vec3 vel, BlockState state, float size, int life) {}

    public static final Type<DebrisPayload> TYPE = new Type<>(ResourceLocation.fromNamespaceAndPath(Dpb.VFX_NAMESPACE, "debris"));
    public static final StreamCodec<RegistryFriendlyByteBuf, DebrisPayload> CODEC = StreamCodec.ofMember(DebrisPayload::write, DebrisPayload::read);

    private static DebrisPayload read(RegistryFriendlyByteBuf b) {
        int n = Math.min(512, b.readVarInt());
        List<Piece> l = new ArrayList<>(n);
        for (int i = 0; i < n; i++)
            l.add(new Piece(new Vec3(b.readFloat(), b.readFloat(), b.readFloat()), new Vec3(b.readFloat(), b.readFloat(), b.readFloat()),
                    Block.stateById(b.readVarInt()), b.readFloat(), b.readVarInt()));
        return new DebrisPayload(l);
    }

    private void write(RegistryFriendlyByteBuf b) {
        b.writeVarInt(pieces.size());
        for (Piece p : pieces) {
            b.writeFloat((float) p.pos.x); b.writeFloat((float) p.pos.y); b.writeFloat((float) p.pos.z);
            b.writeFloat((float) p.vel.x); b.writeFloat((float) p.vel.y); b.writeFloat((float) p.vel.z);
            b.writeVarInt(Block.getId(p.state)); b.writeFloat(p.size); b.writeVarInt(p.life);
        }
    }

    @Override
    public Type<? extends CustomPacketPayload> type() { return TYPE; }
}
