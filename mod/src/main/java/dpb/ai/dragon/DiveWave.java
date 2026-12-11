package dpb.ai.dragon;

import net.minecraft.core.registries.Registries;
import net.minecraft.resources.ResourceKey;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.damagesource.DamageSource;
import net.minecraft.world.damagesource.DamageType;
import net.minecraft.world.entity.boss.enderdragon.EnderDragon;
import net.minecraft.world.phys.Vec3;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.UUID;

/**
 * DPB mod 1.0.4: dano de la onda del dive del mod (/dpbvfx divewave grande). El frente avanza con la misma formula que
 * dibuja el cliente (ClientVfx.dwRadius) hasta el borde de la isla; golpea una vez a cada jugador que esta en el suelo
 * cuando le pasa por debajo: se esquiva saltando. Sustituye a las ondas de particulas (vertical y horizontal) de los dives.
 */
public final class DiveWave {
    private DiveWave() {}

    private static final class W { Vec3 c; double maxR; int age; float dmg; final Set<UUID> hit = new HashSet<>(); }
    private static final List<W> WAVES = new ArrayList<>();
    private static final ResourceKey<DamageType> PIERCE = ResourceKey.create(Registries.DAMAGE_TYPE,
            ResourceLocation.fromNamespaceAndPath("true_ending", "mob_attack_pierce_shield"));

    /** 1.0.4: onda nueva en c (mismo alcance que el dibujo: distancia al centro de la isla + 145). */
    public static void start(Vec3 c, float dmg) {
        W w = new W();
        w.c = c; w.dmg = dmg; w.maxR = Math.sqrt(c.x * c.x + c.z * c.z) + 145;
        if (WAVES.size() < 16) WAVES.add(w);
    }

    /** 1.0.4: radio del frente a los t ticks (igual que el cliente para las ondas grandes). */
    static double radius(double t, double maxR) {
        return Math.min(maxR, 0.8 * t + 9.6 * (1 - Math.exp(-t / 8.0)));
    }

    /** Dano de las ondas (true_ending:mob_attack_pierce_shield, del dragon). 1.0.16: tambien PlaneWave y MegaDive. */
    static DamageSource source(ServerLevel end) {
        EnderDragon src = end.getDragons().isEmpty() ? null : end.getDragons().get(0);
        DamageSource ds;
        try {
            var reg = end.registryAccess().registryOrThrow(Registries.DAMAGE_TYPE);
            var h = reg.getHolder(PIERCE).orElse(null);
            ds = h == null ? end.damageSources().mobAttack(src) : new DamageSource(h, src, src);
        } catch (Exception ex) { ds = src == null ? end.damageSources().magic() : end.damageSources().mobAttack(src); }
        return ds;
    }

    /** 1.0.4: avanza las ondas y golpea a los jugadores en el suelo que cruza el frente. */
    public static void tick(ServerLevel end) {
        if (WAVES.isEmpty()) return;
        DamageSource ds = source(end);
        for (var it = WAVES.iterator(); it.hasNext(); ) {
            W w = it.next();
            double r0 = radius(w.age, w.maxR) - 0.9, r1 = radius(w.age + 1, w.maxR) + 0.9;
            w.age++;
            for (ServerPlayer p : end.players()) {
                if (p.isSpectator() || p.isCreative() || w.hit.contains(p.getUUID())) continue;
                double dx = p.getX() - w.c.x, dz = p.getZ() - w.c.z, d = Math.sqrt(dx * dx + dz * dz);
                if (d < r0 || d > r1) continue;
                if (!p.onGround()) continue;   // saltando la esquiva
                w.hit.add(p.getUUID());
                if (p.hurt(ds, w.dmg) && d > 0.01)
                    p.push(dx / d * 0.6, 0.45, dz / d * 0.6);
                p.hurtMarked = true;
            }
            if (radius(w.age, w.maxR) >= w.maxR) it.remove();
        }
    }

    public static void clear() { WAVES.clear(); }
}
