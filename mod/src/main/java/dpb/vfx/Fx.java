package dpb.vfx;

import net.minecraft.server.level.ServerLevel;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.network.PacketDistributor;

import java.util.Map;

/**
 * DPB mod 1.0.16: efectos de combate (VfxPayload.BATTLEFX; los dibuja vfx.client.BattleFx). Desde el datapack:
 * /dpbvfx fx <nombre> <desde> <hasta> <color> <tamano> <vida>; con "execute as <entidad>" los de ENTITY la siguen.
 */
public final class Fx {
    private Fx() {}

    /** FLARE llamarada de grieta; WAVE anillos en el plano perpendicular a b; SONIC barrera del sonido delante de la entidad
     *  (b = direccion); ATOM atomo que sigue a un proyectil; CHARGE energia que converge; FLAME mata de fuego que sube;
     *  SEG tramo de linea en el suelo; MINE aura del ghast mina (b.y = suelo); MARK marca en el suelo; SLAM impacto. */
    public static final int FLARE = 0, WAVE = 1, SONIC = 2, ATOM = 3, CHARGE = 4, FLAME = 5, SEG = 6, MINE = 7, MARK = 8, SLAM = 9;

    public static final Map<String, Integer> NAMES = Map.of("wave", WAVE, "sonic", SONIC, "atom", ATOM, "charge", CHARGE,
            "flame", FLAME, "seg", SEG, "mine", MINE, "mark", MARK, "slam", SLAM);

    public static VfxPayload payload(int kind, int ent, Vec3 a, Vec3 b, int color, float size, int life) {
        return new VfxPayload(VfxPayload.BATTLEFX, ent, a.x, a.y, a.z, b.x, b.y, b.z, color, size, life, kind, 0f);
    }

    public static void send(ServerLevel l, int kind, Entity e, Vec3 a, Vec3 b, int color, float size, int life) {
        PacketDistributor.sendToPlayersInDimension(l, payload(kind, e == null ? 0 : e.getId(), a, b, color, size, life));
    }

    public static boolean follows(int kind) { return kind == SONIC || kind == ATOM || kind == MINE; }
}
