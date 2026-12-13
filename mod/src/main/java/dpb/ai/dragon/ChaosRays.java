package dpb.ai.dragon;

import net.minecraft.server.level.ServerLevel;
import net.minecraft.util.Mth;
import net.minecraft.util.RandomSource;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.entity.boss.enderdragon.EnderDragon;

import java.util.HashMap;
import java.util.Map;
import java.util.UUID;

/**
 * Rayos de la Chaos Prison con el dragon liberado (tag dke.freed): dejan las 3 orbitas fijas del centro y vagan por la
 * isla en arcos redondos encadenados, cada uno con su centro y radio al azar. Al cambiar de arco el centro nuevo queda
 * en la normal del rayo (a un lado u otro), asi la curva sigue sin saltos y a veces gira al reves (forma de S).
 * Las funciones (hazards/arm) dejan de moverlos mientras el dragon esta libre.
 */
public final class ChaosRays {
    private static final double SPEED = 0.45, MAX_R = 74;
    private static final Map<UUID, Arc> ARCS = new HashMap<>();
    /** 1.0.2j: ticks desde que se libero el dragon (frenada y arranque suave de las rutas nuevas). */
    private static int freedAge;

    private ChaosRays() {}

    private static final class Arc {
        double cx, cz, r, ang, dir;
        int left;
    }

    public static void tick(ServerLevel end) {
        boolean freed = false;
        for (EnderDragon d : end.getDragons()) if (d.getTags().contains("dke.freed") && d.getTags().contains("dke.started")) freed = true;
        if (!freed) { ARCS.clear(); freedAge = 0; return; }
        freedAge++;
        // 1.0.2j: frenan (0.45 -> 0.12 en 20 ticks) y luego aceleran poco a poco por su ruta nueva (hasta 0.45 en 50 ticks)
        double speed = freedAge < 20 ? SPEED - (SPEED - 0.12) * freedAge / 20.0 : Math.min(SPEED, 0.12 + (SPEED - 0.12) * (freedAge - 20) / 50.0);
        RandomSource rnd = end.getRandom();
        java.util.Set<UUID> seen = new java.util.HashSet<>();
        // solo los item_display de rayo (antes recorria todas las entidades del End cada tick)
        for (Entity e : end.getEntities(net.minecraft.world.entity.EntityType.ITEM_DISPLAY,
                x -> x.getTags().contains("dke.hazard") && !x.getTags().contains("dke.hzg"))) {
            seen.add(e.getUUID());
            Arc a = ARCS.get(e.getUUID());
            if (a == null) {
                a = new Arc();
                a.dir = rnd.nextBoolean() ? 1 : -1;
                double heading = Math.atan2(e.getZ(), e.getX()) + Math.PI / 2;   // tangente de su orbita vieja
                newArc(a, e.getX(), e.getZ(), heading, rnd);
                ARCS.put(e.getUUID(), a);
            }
            a.ang += a.dir * speed / a.r;
            double x = a.cx + Math.cos(a.ang) * a.r, z = a.cz + Math.sin(a.ang) * a.r;
            if (--a.left <= 0 || x * x + z * z > MAX_R * MAX_R) {
                double heading = a.ang + a.dir * Math.PI / 2;
                if (x * x + z * z > MAX_R * MAX_R) heading = Math.atan2(-z, -x) + (rnd.nextDouble() - 0.5);   // vuelve hacia dentro
                newArc(a, x, z, heading, rnd);
            }
            e.teleportTo(x, e.getY(), z);
            // 1.0.2j: el pilar de luz y su fuego los mantiene el mod (en la pausa de la liberacion las funciones no corren y se apagaban)
            // DPB mod 1.0.33: pilar turquesa y estela carmesi (complementarios) en vez de morados / ejecutor: servidor / forzar: ataque de rayos de la Chaos Prison
            net.neoforged.neoforge.network.PacketDistributor.sendToPlayersInDimension(end, new dpb.vfx.VfxPayload(dpb.vfx.VfxPayload.PILLAR, e.getId(), x, e.getY(), z, 0, 0, 0, 0x2EFFD9, 0, 4, 0, 0));
            net.neoforged.neoforge.network.PacketDistributor.sendToPlayersInDimension(end, new dpb.vfx.VfxPayload(dpb.vfx.VfxPayload.FIRETRAIL, e.getId(), 0, 0, 0, 0, 0, 0, 0xFF2E4D, 3, 10, 0, 0));
        }
        ARCS.keySet().retainAll(seen);
    }

    /** Arco nuevo que pasa por (x, z) con rumbo "heading": radio 5-20, centro a la izquierda o a la derecha. */
    private static void newArc(Arc a, double x, double z, double heading, RandomSource rnd) {
        a.r = 5 + rnd.nextDouble() * 15;
        a.dir = rnd.nextBoolean() ? 1 : -1;
        double nx = Math.cos(heading + a.dir * Math.PI / 2), nz = Math.sin(heading + a.dir * Math.PI / 2);
        a.cx = x + nx * a.r;
        a.cz = z + nz * a.r;
        a.ang = Math.atan2(z - a.cz, x - a.cx);
        a.left = 30 + rnd.nextInt(90);
    }
}
