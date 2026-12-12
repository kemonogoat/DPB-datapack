package dpb.ai.dragon;

import dpb.vfx.VfxPayload;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.sounds.SoundEvents;
import net.minecraft.sounds.SoundSource;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.network.PacketDistributor;

import java.util.HashMap;
import java.util.Map;
import java.util.UUID;

/**
 * DPB mod 1.0.6: AGUJERO NEGRO (sustituye al tornado). Lo lleva el nucleo tornado_core de las funciones: cada tick llama a
 * {@code /dpbhook blackhole} en su posicion con su edad (tornado_t): 1..70 se forma (aviso), 71..370 activo, despues se
 * cierra. 1.0.16: mas grande, atrae desde 30 bloques y, activo, persigue a 1 bloque por segundo al jugador mas cercano. El dibujo y la atraccion los hace el cliente (ClientVfx: disco de acrecion morado, particulas de portal que
 * vienen desde lejos, tiro cada vez mas fuerte cuanto mas cerca); aqui el servidor sincroniza el estado y, si un
 * jugador cruza el horizonte, lo manda a y 200 sobre el agujero y lo deja caer.
 */
public final class BlackHole {
    private BlackHole() {}

    /** Edad en la que empieza a atraer y tragar; total de ticks de vida (como tornado:core/tick). */
    public static final int WARN = 70, LIFE = 370;
    /** Radio del horizonte (traga) y altura del centro sobre el suelo. */
    public static final double HORIZON = 4.6, LIFT = 5.0, SPEED = 0.05;

    private static final Map<UUID, Long> IMMUNE = new HashMap<>();

    /** 1.0.16: 1 bloque/s hacia el jugador mas cercano, pegado al suelo (la altura cambia despacio; sobre el vacio la mantiene). */
    private static void chase(ServerLevel lv, net.minecraft.world.entity.Entity core) {
        ServerPlayer best = null;
        double bd = Double.MAX_VALUE;
        for (ServerPlayer p : lv.players()) {
            if (p.isSpectator() || !p.isAlive() || p.getY() > core.getY() + 60) continue;   // el que acaba de tragarse cae desde y 200
            double dd = p.distanceToSqr(core);
            if (dd < bd) { bd = dd; best = p; }
        }
        if (best == null) return;
        double dx = best.getX() - core.getX(), dz = best.getZ() - core.getZ(), h = Math.sqrt(dx * dx + dz * dz);
        double st = Math.min(SPEED, h), x = core.getX() + (h < 1e-3 ? 0 : dx / h * st), z = core.getZ() + (h < 1e-3 ? 0 : dz / h * st);
        int top = lv.getHeight(net.minecraft.world.level.levelgen.Heightmap.Types.MOTION_BLOCKING_NO_LEAVES, net.minecraft.util.Mth.floor(x), net.minecraft.util.Mth.floor(z));
        double y = core.getY();
        if (top > lv.getMinBuildHeight() + 1 && Math.abs(top - y) < 12) y += net.minecraft.util.Mth.clamp(top - y, -0.2, 0.2);
        core.setPos(x, y, z);
    }

    /** Un tick del agujero: core = nucleo en el suelo (el centro se eleva LIFT) y edad age. */
    public static void tick(ServerLevel lv, net.minecraft.world.entity.Entity core, int age) {
        if (age > WARN && age < LIFE - 20) chase(lv, core);
        Vec3 ground = core.position();
        Vec3 c = ground.add(0, LIFT, 0);
        long now = lv.getGameTime();
        if (age == 1 || age > WARN || age % 10 == 0)   // 1.0.16: cada tick mientras se mueve
            PacketDistributor.sendToPlayersInDimension(lv, new VfxPayload(VfxPayload.BLACKHOLE, core.getId(), c.x, c.y, c.z, 0, 0, 0,
                    // DPB mod 1.0.33: colores complementarios (ambar y azul) en vez de morado/rosa / ejecutor: servidor / forzar: /dpbhook blackhole
                    0xFFA62E, 1f, LIFE, age, 0f));
        if (age == WARN + 1) {
            lv.playSound(null, c.x, c.y, c.z, SoundEvents.WARDEN_SONIC_BOOM, SoundSource.HOSTILE, 4f, 0.5f);
            lv.playSound(null, c.x, c.y, c.z, SoundEvents.END_PORTAL_SPAWN, SoundSource.HOSTILE, 3f, 0.6f);
        }
        if (age % 40 == 5 && age > WARN) lv.playSound(null, c.x, c.y, c.z, SoundEvents.BEACON_AMBIENT, SoundSource.HOSTILE, 4f, 0.5f);
        if (age <= WARN || age > LIFE) return;
        IMMUNE.values().removeIf(t -> t < now);
        for (ServerPlayer p : lv.players()) {
            if (p.isSpectator() || IMMUNE.containsKey(p.getUUID())) continue;   // 1.0.6: tambien creativo
            Vec3 b = p.position().add(0, p.getBbHeight() * 0.5, 0);
            if (b.distanceTo(c) > HORIZON) continue;
            swallow(lv, p, c);
            IMMUNE.put(p.getUUID(), now + 60);
        }
    }

    /**
     * 1.0.6: cruzo el horizonte: oscuridad (darkness + ceguera corta) y, a oscuras, aparece en y 200 sobre un punto al azar
     * de la isla con suelo firme (nunca sobre el vacio); un poco de caida lenta mientras dura la ceguera, y cuando vuelve la
     * vista ya esta cayendo.
     */
    private static void swallow(ServerLevel lv, ServerPlayer p, Vec3 c) {
        lv.playSound(null, p.getX(), p.getY(), p.getZ(), SoundEvents.ENDERMAN_TELEPORT, SoundSource.HOSTILE, 3f, 0.5f);
        lv.playSound(null, p.getX(), p.getY(), p.getZ(), SoundEvents.WARDEN_SONIC_BOOM, SoundSource.HOSTILE, 2f, 1.6f);
        PacketDistributor.sendToPlayersInDimension(lv, new VfxPayload(VfxPayload.FLASH, 0, c.x, c.y, c.z, 0, 0, 0, 0x2E9BFF, 9f, 10, 0, 0f));
        p.addEffect(new net.minecraft.world.effect.MobEffectInstance(net.minecraft.world.effect.MobEffects.DARKNESS, 70, 0, false, false));
        p.addEffect(new net.minecraft.world.effect.MobEffectInstance(net.minecraft.world.effect.MobEffects.BLINDNESS, 30, 0, false, false));
        p.addEffect(new net.minecraft.world.effect.MobEffectInstance(net.minecraft.world.effect.MobEffects.SLOW_FALLING, 30, 0, false, false));
        net.minecraft.core.BlockPos at = null;
        for (int k = 0; k < 12 && at == null; k++)
            at = dpb.vfx.DeathBroadcast.safeSpot(lv, lv.random.nextDouble() * Math.PI * 2, 14 + lv.random.nextDouble() * 56);
        double x = at != null ? at.getX() + 0.5 : 0.5 + 30, z = at != null ? at.getZ() + 0.5 : 0.5;
        p.teleportTo(lv, x, 200, z, p.getYRot(), p.getXRot());
        p.setDeltaMovement(Vec3.ZERO);
        p.fallDistance = 0;
        p.hurtMarked = true;
        lv.playSound(null, x, 200, z, SoundEvents.ENDERMAN_TELEPORT, SoundSource.HOSTILE, 2f, 0.7f);
    }
}
