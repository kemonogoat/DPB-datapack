package dpb.island;

import net.minecraft.core.particles.ParticleTypes;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.entity.projectile.AbstractHurtingProjectile;
import net.minecraft.world.entity.projectile.ShulkerBullet;
import net.minecraft.world.entity.projectile.ThrowableProjectile;
import net.minecraft.world.phys.Vec3;

import java.util.HashMap;
import java.util.Map;
import java.util.UUID;

/**
 * DPB mod 1.0.2h: quita los proyectiles que se quedan quietos en el aire (bolas de fuego, del dragon, calaveras, balas de
 * shulker, proyectiles lanzados): si un proyectil con mas de 10 s de vida no se ha movido nada en 5 s, desaparece con
 * un poco de humo. Las flechas no se tocan (clavadas tambien estan quietas). Cada segundo, solo en el End.
 */
public final class ProjectileSweep {
    private static final Map<UUID, Vec3> LAST = new HashMap<>();
    private static final Map<UUID, Integer> STILL = new HashMap<>();

    private ProjectileSweep() {}

    public static void tick(ServerLevel end) {
        Map<UUID, Vec3> seen = new HashMap<>();
        for (Entity e : end.getAllEntities()) {
            if (!(e instanceof AbstractHurtingProjectile || e instanceof ShulkerBullet || e instanceof ThrowableProjectile)) continue;
            UUID id = e.getUUID();
            Vec3 p = e.position(), o = LAST.get(id);
            seen.put(id, p);
            int st = o != null && o.distanceToSqr(p) < 0.0025 ? STILL.getOrDefault(id, 0) + 1 : 0;
            STILL.put(id, st);
            if (st >= 5 && e.tickCount > 200) {
                end.sendParticles(ParticleTypes.SMOKE, p.x, p.y, p.z, 6, .2, .2, .2, .02);
                e.discard();
                seen.remove(id);
                STILL.remove(id);
            }
        }
        LAST.clear();
        LAST.putAll(seen);
        STILL.keySet().retainAll(seen.keySet());
    }
}
