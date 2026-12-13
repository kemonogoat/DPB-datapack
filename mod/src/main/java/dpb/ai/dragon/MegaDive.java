package dpb.ai.dragon;

import dpb.vfx.DragonAura;
import dpb.vfx.Fx;
import dpb.vfx.VfxPayload;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.sounds.SoundEvent;
import net.minecraft.sounds.SoundEvents;
import net.minecraft.sounds.SoundSource;
import net.minecraft.util.Mth;
import net.minecraft.world.entity.boss.enderdragon.EnderDragon;
import net.minecraft.world.entity.boss.enderdragon.phases.EnderDragonPhase;
import net.minecraft.world.level.levelgen.Heightmap;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.network.PacketDistributor;

import java.util.Map;
import java.util.WeakHashMap;

/**
 * DPB mod 1.0.16: MEGADIVE (Prime, id 38): sube muy alto sobre el jugador, 2 s preparandose (marca en el suelo que se cierra,
 * energia que converge en el dragon), cae en vertical a gran velocidad con la barrera del sonido delante y, al tocar suelo, onda
 * expansiva con dano, explosion y temblor. Mientras dura, el dragon lleva el tag dke.mgd (p2/sched lo cuenta como ocupado). Lo mueve
 * DragonBrain.holdTick (steer) y el tiempo lo lleva {@link #postTick}. Forzar: /function dke:force/megadive
 */
public final class MegaDive {
    public static final String TAG = "dke.mgd";
    private static final int RISE_MAX = 110, PREP = 40, AIM = 28, FALL_MAX = 60, OUT = 24;
    private static final double TOP = 95, RISE = 2.2, FALL = 4.2, BLAST = 11;
    private static final float DAMAGE = 24f, WAVE = 16f;

    private static final class Dive { ServerPlayer p; int stage, t; Vec3 spot; }
    private static final Map<EnderDragon, Dive> DIVES = new WeakHashMap<>();

    private MegaDive() {}

    /** Desde /dpbhook megadive (ejecutor: dragon). */
    public static boolean begin(EnderDragon d) {
        if (DIVES.containsKey(d) || EnderBite.active(d) || !(d.level() instanceof ServerLevel l)) return false;
        ServerPlayer best = null;
        double bd = 140 * 140;
        for (ServerPlayer p : l.players()) {
            if (!p.isAlive() || p.isSpectator()) continue;
            double dd = p.distanceToSqr(d);
            if (dd < bd) { bd = dd; best = p; }
        }
        if (best == null) return false;
        Dive b = new Dive();
        b.p = best;
        b.spot = ground(l, best.getX(), best.getZ(), null);
        if (b.spot == null) b.spot = ground(l, 0.5, 0.5, new Vec3(0.5, 60, 0.5));
        DIVES.put(d, b);
        d.addTag(TAG);
        d.getPhaseManager().setPhase(EnderDragonPhase.HOLDING_PATTERN);
        sound(l, d, SoundEvents.ENDER_DRAGON_GROWL, 1f, 0.6f);
        sound(l, d, SoundEvents.ENDER_DRAGON_FLAP, 1f, 0.7f);
        DragonAura.boost(d, RISE_MAX);
        return true;
    }

    public static boolean active(EnderDragon d) { return DIVES.containsKey(d); }

    /** Suelo firme de esa columna; si es vacio, other. */
    private static Vec3 ground(ServerLevel l, double x, double z, Vec3 other) {
        int h = l.getHeight(Heightmap.Types.MOTION_BLOCKING, Mth.floor(x), Mth.floor(z));
        return h <= l.getMinBuildHeight() + 1 ? other : new Vec3(x, h, z);
    }

    private static void sound(ServerLevel l, EnderDragon d, SoundEvent s, float vol, float pitch) { DragonBrain.near(l, d, s, vol, pitch); }

    private static void dke(ServerLevel l, EnderDragon d, String id, float vol, float pitch) {
        sound(l, d, SoundEvent.createVariableRangeEvent(ResourceLocation.fromNamespaceAndPath("dke", id)), vol, pitch);
    }

    static Vec3 target(EnderDragon d) {
        Dive b = DIVES.get(d);
        if (b == null) return null;
        return b.stage == 0 ? new Vec3(b.spot.x, b.spot.y + TOP + 20, b.spot.z) : b.stage < 3 ? b.spot : d.position().add(0, 30, 0);
    }

    static void steer(EnderDragon d) {
        Dive b = DIVES.get(d);
        if (b == null) return;
        Vec3 to = new Vec3(b.spot.x - d.getX(), 0, b.spot.z - d.getZ());
        double flat = to.length();
        switch (b.stage) {
            case 0 -> {
                // sube en diagonal hasta ponerse encima: mas vertical cuanto mas cerca del eje
                Vec3 h = flat < 0.5 ? Vec3.ZERO : to.scale(Math.min(1.9, flat * 0.09) / flat);
                double dy = b.spot.y + TOP - d.getY();
                d.setDeltaMovement(h.add(0, Mth.clamp(dy * 0.12, -1, RISE), 0));
            }
            case 1 -> d.setDeltaMovement(to.scale(0.2).add(0, 0.12 * Mth.sin(b.t * 0.3f), 0));
            case 2 -> d.setDeltaMovement(new Vec3(to.x * 0.4, -FALL, to.z * 0.4));
            default -> d.setDeltaMovement(0, 1.1, 0);
        }
        Vec3 look = b.p.position().subtract(d.position());
        if (b.stage < 2 && look.horizontalDistanceSqr() > 9)
            d.setYRot(Mth.approachDegrees(d.getYRot(), (float) (180.0 - Mth.atan2(look.x, look.z) * Mth.RAD_TO_DEG), 8f));
    }

    static void postTick(EnderDragon d) {
        Dive b = DIVES.get(d);
        if (b == null) {   // el tag se guarda en el mundo: si se cerro a mitad del ataque, quitarlo para no bloquear p2/sched
            if (d.getTags().contains(TAG)) d.removeTag(TAG);
            return;
        }
        ServerLevel l = (ServerLevel) d.level();
        if (!d.isAlive() || d.getPhaseManager().getCurrentPhase().getPhase() == EnderDragonPhase.DYING) { end(d); return; }
        boolean alive = b.p.isAlive() && !b.p.isRemoved() && !b.p.isSpectator() && b.p.level() == l;
        b.t++;
        switch (b.stage) {
            case 0 -> {
                if (alive) b.spot = ground(l, b.p.getX(), b.p.getZ(), b.spot);
                boolean above = Mth.square(d.getX() - b.spot.x) + Mth.square(d.getZ() - b.spot.z) < 16 && d.getY() > b.spot.y + TOP - 6;
                if (b.t % 12 == 0) sound(l, d, SoundEvents.ENDER_DRAGON_FLAP, 0.8f, 0.8f);
                if (above || b.t >= RISE_MAX) {
                    b.stage = 1; b.t = 0;
                    // DPB mod 1.0.33: colores complementarios (amarillo y azul) en vez de morados / ejecutor: servidor / forzar: /dpb attack megadive
                    Fx.send(l, Fx.CHARGE, null, d.position().add(0, 2, 0), Vec3.ZERO, 0xFFE14D, 7f, PREP);
                    dke(l, d, "fx.dive.charge", 1f, 1f);
                    dke(l, d, "fx.dive.warn", 1f, 1f);
                }
            }
            case 1 -> {
                // los primeros ticks la marca todavia sigue al jugador; despues queda fija y da tiempo a salir
                if (b.t <= AIM && alive) b.spot = ground(l, b.p.getX(), b.p.getZ(), b.spot);
                if (b.t < AIM) { if (b.t % 4 == 1) Fx.send(l, Fx.MARK, null, b.spot, Vec3.ZERO, 0xFFE14D, (float) BLAST, 7); }
                else if (b.t == AIM) Fx.send(l, Fx.MARK, null, b.spot, Vec3.ZERO, 0x4D6BFF, (float) BLAST, PREP - AIM + fallTicks(d, b));
                if (b.t >= PREP) {
                    b.stage = 2; b.t = 0;
                    Fx.send(l, Fx.SONIC, d, d.position(), new Vec3(0, -1, 0), 0x8FA2FF, 9f, fallTicks(d, b) + 4);
                    DragonAura.boost(d, 40);
                    dke(l, d, "fx.dive.fall", 1f, 1f);
                    sound(l, d, SoundEvents.ENDER_DRAGON_GROWL, 1f, 0.8f);
                }
            }
            case 2 -> {
                if (d.getY() <= b.spot.y + 4 || b.t >= FALL_MAX) {
                    impact(l, d, b);
                    b.stage = 3; b.t = 0;
                }
            }
            default -> { if (b.t >= OUT) end(d); }
        }
    }

    private static int fallTicks(EnderDragon d, Dive b) { return Mth.clamp((int) Math.ceil((d.getY() - b.spot.y - 4) / FALL), 2, FALL_MAX); }

    private static void impact(ServerLevel l, EnderDragon d, Dive b) {
        Vec3 c = b.spot;
        Fx.send(l, Fx.SLAM, null, c, Vec3.ZERO, 0xFFE14D, 11f, 46);
        PacketDistributor.sendToPlayersInDimension(l, new VfxPayload(VfxPayload.SHAKE, 0, 0, 0, 0, 0, 0, 0, 0, 3.2f, 34, 0, 0));
        dke(l, d, "fx.dive.slam", 1f, 0.9f);
        sound(l, d, SoundEvents.GENERIC_EXPLODE.value(), 1f, 0.6f);
        sound(l, d, SoundEvents.MACE_SMASH_GROUND_HEAVY, 1f, 0.6f);
        var ds = DiveWave.source(l);
        for (ServerPlayer p : l.players()) {
            if (p.isSpectator() || p.isCreative()) continue;
            Vec3 k = p.position().subtract(c);
            double r = k.length();
            if (r > BLAST) continue;
            p.hurt(ds, DAMAGE);
            Vec3 h = new Vec3(k.x, 0, k.z);
            h = h.lengthSqr() < 0.01 ? new Vec3(1, 0, 0) : h.normalize();
            p.setDeltaMovement(h.x * 1.6, 0.9, h.z * 1.6);
            p.hurtMarked = true;
        }
        // la misma onda de todos los dives: recorre el suelo y se esquiva saltando
        l.getServer().getCommands().performPrefixedCommand(l.getServer().createCommandSourceStack().withEntity(d).withPosition(c).withLevel(l)
                .withPermission(4).withSuppressedOutput(), "dpbvfx divewave ~ ~ ~ d45cff 16 30 " + (int) WAVE);
    }

    private static void end(EnderDragon d) {
        DIVES.remove(d);
        d.removeTag(TAG);
    }
}
