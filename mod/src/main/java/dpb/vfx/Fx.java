package dpb.vfx;

import net.minecraft.server.level.ServerLevel;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.network.PacketDistributor;

import java.util.Map;

/**
 * DPB mod 1.0.16: efectos de combate (VfxPayload.BATTLEFX; los dibuja vfx.client.BattleFx). Desde las funciones:
 * /dpbvfx fx <nombre> <desde> <hasta> <color> <tamano> <vida>; con "execute as <entidad>" los de ENTITY la siguen.
 */
public final class Fx {
    private Fx() {}

    /** FLARE llamarada de grieta; WAVE anillos en el plano perpendicular a b; SONIC barrera del sonido delante de la entidad
     *  (b = direccion); ATOM atomo que sigue a un proyectil; CHARGE energia que converge; FLAME mata de fuego que sube;
     *  SEG tramo de linea en el suelo; MINE aura del ghast mina (b.y = suelo); MARK marca en el suelo; SLAM impacto.
     *  1.0.17: SCULKMARK circulo de sculk que se dibuja en el suelo; SCULKBEAM laser hacia arriba con ondas del warden;
     *  PRISON liberacion de la Chaos Prison (b = direccion; size 1 = con el corte de las llaves, 2 = solo la rotura). */
    public static final int FLARE = 0, WAVE = 1, SONIC = 2, ATOM = 3, CHARGE = 4, FLAME = 5, SEG = 6, MINE = 7, MARK = 8, SLAM = 9,
            SCULKMARK = 10, SCULKBEAM = 11, PRISON = 12,
    /** DPB mod 1.0.20 (los dibuja vfx.client.ChestFx): SUMMON esfera de invocacion del cofre de ender (brillos rectangulares y
     *  bloom hacia el centro; size radio, life ticks); BOSSBOOM explosion del color del jefe; SWORD espada lanzada (a salida,
     *  b llegada, life ticks de vuelo; se queda clavada STUCK ticks); CLASER laser del cofre (a origen, b final; se renueva cada tick). */
            SUMMON = 13, BOSSBOOM = 14, SWORD = 15, CLASER = 16,
    /** DPB mod 1.0.23 (los dibuja vfx.client.AttackFx): SEAL sello en el suelo que gira y se cierra (b = lados, giro, giro/tick;
     *  size radio); ORB esfera de carga en la boca del dragon que ejecuta (size, life). */
            SEAL = 17, ORB = 18,
    /** DPB mod 1.0.23: CRACK grietas brillantes ramificadas en el suelo (size radio, life ticks; se encogen al final). */
            CRACK = 19,
    /** DPB mod 1.0.45 (los dibuja vfx.client.ChestFx): ITEM objeto que cae del RANDOM RAIN (a salida, b llegada, life ticks de
     *  vuelo, color = indice en ChestAttacks.RAIN_ITEMS; los ultimos 3 los recupera el cofre con una linea); TORNADO tornado del
     *  TORNADO HOLD (ent = clave, se renueva cada tick; size = altura); AXE hacha del BUMERANXE (a hacha, b cofre, color 1 =
     *  con el jugador enganchado; se renueva cada tick); SUPPORT zona del LITTLE SUPPORT (size radio, life ticks hasta curar). */
            ITEM = 40, TORNADO = 41, AXE = 42, SUPPORT = 43;
    public static final int STUCK = 100;

    public static final Map<String, Integer> NAMES = Map.ofEntries(Map.entry("wave", WAVE), Map.entry("sonic", SONIC),
            Map.entry("atom", ATOM), Map.entry("charge", CHARGE), Map.entry("flame", FLAME), Map.entry("seg", SEG), Map.entry("mine", MINE),
            Map.entry("mark", MARK), Map.entry("slam", SLAM), Map.entry("sculkmark", SCULKMARK), Map.entry("sculkbeam", SCULKBEAM),
            Map.entry("prison", PRISON), Map.entry("summon", SUMMON), Map.entry("bossboom", BOSSBOOM),
            Map.entry("seal", SEAL), Map.entry("orb", ORB), Map.entry("crack", CRACK));   // DPB mod 1.0.23

    public static VfxPayload payload(int kind, int ent, Vec3 a, Vec3 b, int color, float size, int life) {
        return new VfxPayload(VfxPayload.BATTLEFX, ent, a.x, a.y, a.z, b.x, b.y, b.z, color, size, life, kind, 0f);
    }

    public static void send(ServerLevel l, int kind, Entity e, Vec3 a, Vec3 b, int color, float size, int life) {
        PacketDistributor.sendToPlayersInDimension(l, payload(kind, e == null ? 0 : e.getId(), a, b, color, size, life));
    }

    public static boolean follows(int kind) { return kind == SONIC || kind == ATOM || kind == MINE || kind == ORB; }
}
