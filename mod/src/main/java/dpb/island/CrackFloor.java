package dpb.island;

import dpb.core.Scores;
import it.unimi.dsi.fastutil.longs.Long2IntOpenHashMap;
import net.minecraft.core.BlockPos;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.util.Mth;
import net.minecraft.world.entity.Mob;
import net.minecraft.world.phys.AABB;
import net.minecraft.world.phys.Vec3;

/**
 * DPB mod 1.0.22: SUELO INVISIBLE de las grietas para los mobs de la raid (tag dke.raider) durante Set of Fools ($p1s
 * dke.compat >= 1): si un mob esta sobre una columna de grieta (IslandData.cracks) a la altura del suelo original o hasta 3
 * bloques por debajo, se queda encima de ese suelo como si lo pisara (sin caer ni recibir dano de caida). No hay bloques: el
 * jugador cae igual. Ejecutor: servidor (tick del End, DragonPrimeBattle). Forzar: /dpbhook island damage 7 y una oleada.
 */
public final class CrackFloor {
    private CrackFloor() {}

    public static void tick(ServerLevel l) {
        if (Scores.get(l.getServer(), "$p1s", "dke.compat", 0) < 1) return;
        Long2IntOpenHashMap cracks = IslandData.get(l).cracks;
        if (cracks.isEmpty()) return;
        for (Mob m : l.getEntitiesOfClass(Mob.class, new AABB(-100, 0, -100, 100, 200, 100), e -> e.getTags().contains("dke.raider"))) {
            if (m.isNoGravity() || m.isPassenger()) continue;
            int g0 = cracks.getOrDefault(BlockPos.asLong(Mth.floor(m.getX()), 0, Mth.floor(m.getZ())), -1);
            if (g0 < 0) continue;
            double floor = g0 + 1;
            Vec3 v = m.getDeltaMovement();
            if (m.getY() > floor + 0.05 || m.getY() < floor - 3 || v.y > 0.05) continue;   // saltando o ya muy abajo: nada
            m.setPos(m.getX(), floor, m.getZ());
            m.setDeltaMovement(v.x, 0, v.z);
            m.setOnGround(true);
            m.resetFallDistance();
        }
    }
}
