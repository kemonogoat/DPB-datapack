package dpb.ai.dragon;

import dpb.vfx.DragonAura;
import dpb.vfx.VfxPayload;
import net.minecraft.core.particles.ParticleTypes;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.sounds.SoundEvents;
import net.minecraft.sounds.SoundSource;
import net.minecraft.util.Mth;
import net.minecraft.world.effect.MobEffectInstance;
import net.minecraft.world.effect.MobEffects;
import net.minecraft.world.entity.boss.enderdragon.EnderDragon;
import net.minecraft.world.entity.boss.enderdragon.phases.EnderDragonPhase;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.network.PacketDistributor;

import java.util.Map;
import java.util.WeakHashMap;

/**
 * ENDERBITE (Prime, id 37): el dragon ruge y se encara (1 s), embiste al jugador a gran velocidad, lo agarra con la boca
 * (queda pegado, sin poder moverse), lo eleva mordiendolo 3 veces y lo suelta con caida lenta. Mientras dura el dragon lleva el
 * tag dke.ebt (el planificador p2/sched lo cuenta como ocupado). El movimiento lo pone DragonBrain.holdTick (steer) y el
 * tiempo, el agarre y los mordiscos {@link #postTick}, tras moverse el dragon.
 */
public final class EnderBite {
    public static final String TAG = "dke.ebt";
    private static final int WINDUP = 20, DASH_MAX = 90, HOLD = 50, BITE_EVERY = 15;
    private static final double SPEED = 3.0, GRAB_DIST = 5.0;
    private static final float BITE_DAMAGE = 6f;

    private static final class Bite { ServerPlayer p; int stage, t; }
    private static final Map<EnderDragon, Bite> BITES = new WeakHashMap<>();

    private EnderBite() {}

    /** Desde /dpbhook enderbite (ejecutor: dragon). */
    public static boolean begin(EnderDragon d) {
        if (BITES.containsKey(d) || !(d.level() instanceof ServerLevel l)) return false;
        ServerPlayer best = null;
        double bd = 120 * 120;
        for (ServerPlayer p : l.players()) {
            if (!p.isAlive() || p.isSpectator()) continue;
            double dd = p.distanceToSqr(d);
            if (dd < bd) { bd = dd; best = p; }
        }
        if (best == null) return false;
        Bite b = new Bite();
        b.p = best;
        BITES.put(d, b);
        d.addTag(TAG);
        d.getPhaseManager().setPhase(EnderDragonPhase.HOLDING_PATTERN);
        l.playSound(null, d.blockPosition(), SoundEvents.ENDER_DRAGON_GROWL, SoundSource.HOSTILE, 8f, 0.8f);
        return true;
    }

    public static boolean active(EnderDragon d) {
        return BITES.containsKey(d);
    }

    /** Boca: delante de la cabeza, en la direccion cuerpo -> cabeza. */
    private static Vec3 mouth(EnderDragon d) {
        Vec3 h = d.head.position().add(0, d.head.getBbHeight() * 0.5, 0);
        Vec3 fw = h.subtract(d.position()).multiply(1, 0, 1);
        return fw.lengthSqr() < 1e-4 ? h : h.add(fw.normalize().scale(1.6)).add(0, -0.6, 0);
    }

    static Vec3 target(EnderDragon d) {
        Bite b = BITES.get(d);
        if (b == null) return null;
        if (b.stage < 2) return b.p.position().add(0, b.p.getBbHeight() * 0.5, 0);
        Vec3 fw = Vec3.directionFromRotation(0, d.getYRot() + 180);
        return d.position().add(fw.scale(20)).add(0, 20, 0);
    }

    /** Llamado desde DragonBrain.holdTick: velocidad segun la etapa. */
    static void steer(EnderDragon d) {
        Bite b = BITES.get(d);
        if (b == null) return;
        Vec3 aim = b.p.position().add(0, b.p.getBbHeight() * 0.5, 0);
        switch (b.stage) {
            case 0 -> { d.setDeltaMovement(d.getDeltaMovement().scale(0.75)); face(d, aim.subtract(d.position()), 12f); }
            case 1 -> {
                Vec3 dir = aim.subtract(mouth(d)).normalize();
                d.setDeltaMovement(dir.scale(SPEED));
                face(d, dir, 25f);
            }
            default -> {
                Vec3 fw = Vec3.directionFromRotation(0, d.getYRot() + 180);
                d.setDeltaMovement(fw.scale(0.35).add(0, d.getY() < 150 ? 0.5 : 0, 0));
            }
        }
    }

    private static void face(EnderDragon d, Vec3 dir, float step) {
        float want = (float) (180.0 - Mth.atan2(dir.x, dir.z) * Mth.RAD_TO_DEG);
        d.setYRot(Mth.approachDegrees(d.getYRot(), want, step));
    }

    /** Cada tick tras moverse el dragon. */
    public static void postTick(EnderDragon d) {
        Bite b = BITES.get(d);
        if (b == null) return;
        ServerLevel l = (ServerLevel) d.level();
        ServerPlayer p = b.p;
        if (!d.isAlive() || p.isRemoved() || !p.isAlive() || p.isSpectator() || p.level() != l) { end(d); return; }
        b.t++;
        switch (b.stage) {
            case 0 -> {
                if (b.t >= WINDUP) {
                    b.stage = 1; b.t = 0;
                    l.playSound(null, d.blockPosition(), SoundEvents.PHANTOM_SWOOP, SoundSource.HOSTILE, 8f, 0.5f);
                    DragonAura.boost(d, 40);
                }
            }
            case 1 -> {
                if (mouth(d).distanceTo(p.position().add(0, p.getBbHeight() * 0.5, 0)) < GRAB_DIST) {
                    b.stage = 2; b.t = 0;
                    l.playSound(null, p.blockPosition(), SoundEvents.EVOKER_FANGS_ATTACK, SoundSource.HOSTILE, 3f, 0.6f);
                    l.playSound(null, p.blockPosition(), SoundEvents.ENDER_DRAGON_HURT, SoundSource.HOSTILE, 4f, 0.7f);
                    shake(p, 2.2f, 12);
                } else if (b.t > DASH_MAX) end(d);
            }
            default -> {
                Vec3 m = mouth(d);
                p.connection.teleport(m.x, m.y - p.getBbHeight() * 0.5, m.z, p.getYRot(), p.getXRot());
                p.setDeltaMovement(Vec3.ZERO);
                p.fallDistance = 0;
                if (b.t % BITE_EVERY == 0) {
                    p.hurt(d.damageSources().mobAttack(d), BITE_DAMAGE);
                    l.playSound(null, p.blockPosition(), SoundEvents.EVOKER_FANGS_ATTACK, SoundSource.HOSTILE, 3f, 0.8f);
                    l.playSound(null, p.blockPosition(), SoundEvents.PLAYER_HURT_SWEET_BERRY_BUSH, SoundSource.HOSTILE, 2f, 0.6f);
                    l.sendParticles(ParticleTypes.DAMAGE_INDICATOR, m.x, m.y, m.z, 8, 0.4, 0.4, 0.4, 0.2);
                    shake(p, 1.6f, 8);
                }
                if (b.t >= HOLD || d.getY() >= 150) {
                    p.addEffect(new MobEffectInstance(MobEffects.SLOW_FALLING, 70, 0, false, false, true));
                    p.setDeltaMovement(Vec3.directionFromRotation(0, d.getYRot() + 180).scale(0.6).add(0, 0.3, 0));
                    p.hurtMarked = true;
                    l.playSound(null, d.blockPosition(), SoundEvents.ENDER_DRAGON_GROWL, SoundSource.HOSTILE, 6f, 1.1f);
                    end(d);
                }
            }
        }
    }

    private static void shake(ServerPlayer p, float amp, int life) {
        PacketDistributor.sendToPlayer(p, new VfxPayload(VfxPayload.SHAKE, 0, 0, 0, 0, 0, 0, 0, 0, amp, life, 0, 0));
    }

    private static void end(EnderDragon d) {
        BITES.remove(d);
        d.removeTag(TAG);
    }
}
