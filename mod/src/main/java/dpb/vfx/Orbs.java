package dpb.vfx;

import net.minecraft.server.level.ServerLevel;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.network.PacketDistributor;

import java.util.Map;

/**
 * DPB mod 1.0.42: lado del servidor de los orbes (VfxPayload.ORBFX, los dibuja vfx.client.OrbFx). Ejecutor: servidor (RaidChest,
 * island.Relics, /dpbvfx orb). Forzar: /dpbvfx orb <clave> <estilo> <pos> <color> <tamano> <vida> <intensidad>.
 */
public final class Orbs {
    private Orbs() {}

    public static final int STAR = 1, BUBBLE = 2, VORTEX = 3, WISP = 4, RING = 5, HALO = 6, BURST = 10, SPARK = 11;
    // DPB mod 1.0.44: estilos ring (orbe 17), halo (orbe 2) y spark (orbe 16, explosion) / ejecutor: servidor / forzar: /dpbvfx orb
    public static final Map<String, Integer> STYLES = Map.of("star", STAR, "bubble", BUBBLE, "vortex", VORTEX, "wisp", WISP, "ring", RING,
            "halo", HALO, "burst", BURST, "spark", SPARK, "off", 0);

    // DPB mod 1.0.42: crea o mueve el orbe "key" (follow != null: lo sigue, a pos.y - su y de altura); life < 0 = hasta apagarlo / ejecutor: servidor
    public static void send(ServerLevel l, String key, Entity follow, Vec3 pos, int style, int color, float size, int life, float k) {
        float lift = follow == null ? 0 : (float) (pos.y - follow.getY());
        PacketDistributor.sendToPlayersInDimension(l, new VfxPayload(VfxPayload.ORBFX, follow == null ? -1 : follow.getId(), pos.x, pos.y, pos.z,
                0, 0, 0, color, size, life, style, k, lift, key));
    }

    // DPB mod 1.0.42: apaga el orbe "key" (se desvanece en 10 ticks) / ejecutor: servidor
    public static void off(ServerLevel l, String key) {
        PacketDistributor.sendToPlayersInDimension(l, new VfxPayload(VfxPayload.ORBFX, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, key));
    }
}
