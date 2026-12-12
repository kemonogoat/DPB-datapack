package dpb.vfx;

import dpb.core.Dpb;
import net.minecraft.network.RegistryFriendlyByteBuf;
import net.minecraft.network.codec.StreamCodec;
import net.minecraft.network.protocol.common.custom.CustomPacketPayload;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.world.phys.Vec3;

/**
 * DPB mod 1.0.17: rutas del DEATHSTRIKE (dpb.ai.dragon.DeathRoutes -> vfx.client.DeathVfx). kind 0 = marca completa del laser id
 * (0 rojo, 1 negro) con un punto por bloque; 1 = haz desde top hasta el punto progress de su ruta; 2 = quitar todo.
 */
public record RoutePayload(int kind, int id, float progress, Vec3[] pts) implements CustomPacketPayload {
    public static final Type<RoutePayload> TYPE = new Type<>(ResourceLocation.fromNamespaceAndPath(Dpb.VFX_NAMESPACE, "route"));
    public static final StreamCodec<RegistryFriendlyByteBuf, RoutePayload> CODEC = StreamCodec.ofMember(RoutePayload::write, RoutePayload::read);

    public static RoutePayload mark(int id, Vec3[] pts) { return new RoutePayload(0, id, 0, pts); }
    public static RoutePayload beam(int id, float progress, Vec3 top) { return new RoutePayload(1, id, progress, new Vec3[]{top}); }
    public static RoutePayload clear() { return new RoutePayload(2, 0, 0, new Vec3[0]); }

    private static RoutePayload read(RegistryFriendlyByteBuf b) {
        int kind = b.readByte(), id = b.readByte();
        float pr = b.readFloat();
        Vec3[] p = new Vec3[Math.min(1024, b.readVarInt())];
        for (int i = 0; i < p.length; i++) p[i] = new Vec3(b.readFloat(), b.readFloat(), b.readFloat());
        return new RoutePayload(kind, id, pr, p);
    }

    private void write(RegistryFriendlyByteBuf b) {
        b.writeByte(kind); b.writeByte(id); b.writeFloat(progress); b.writeVarInt(pts.length);
        for (Vec3 p : pts) { b.writeFloat((float) p.x); b.writeFloat((float) p.y); b.writeFloat((float) p.z); }
    }

    @Override
    public Type<? extends CustomPacketPayload> type() { return TYPE; }
}
