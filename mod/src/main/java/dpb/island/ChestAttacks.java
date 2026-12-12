package dpb.island;

import dpb.vfx.Fx;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.sounds.SoundEvent;
import net.minecraft.sounds.SoundEvents;
import net.minecraft.sounds.SoundSource;
import net.minecraft.util.Mth;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.level.ClipContext;
import net.minecraft.world.level.levelgen.Heightmap;
import net.minecraft.world.phys.BlockHitResult;
import net.minecraft.world.phys.HitResult;
import net.minecraft.world.phys.Vec3;
import net.minecraft.world.phys.shapes.CollisionContext;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import java.util.UUID;

/**
 * DPB mod 1.0.20: ataques propios del cofre de ender de la raid (dpb.island.RaidChest), solo contra jugadores (nunca contra
 * los mobs de la raid):
 *  - LASER: el mismo laser de barrido que la torre que invoca un cristal (f1/lc_*), pero desde el cofre: se da la vuelta con
 *    la boca abierta hacia abajo, carga 1 s y el haz sube de 90 grados (abajo) hasta -10 (un poco por encima del horizonte)
 *    hacia donde estaba el jugador; dano 16 (f1/cph) en el haz y 4,5 bloques alrededor del impacto (sin fuego de bloque: no quema a los mobs).
 *  - ESPADAS: 5 espadas de luz lanzadas en parabola hacia el jugador (la primera justo a el, las demas alrededor); 10 de dano
 *    (minecraft:player_attack) al tocarlo y se quedan clavadas 5 s (Fx.STUCK).
 * Todo lo dibuja vfx.client.ChestFx (Fx.CLASER y Fx.SWORD). Ejecutor: servidor (RaidChest.tick).
 * DPB mod 1.0.21: el laser se llama CHEST BEAM: verde, mucho mas grueso, barre de abajo hasta casi la vertical hacia arriba
 * (90 a -80 grados) sin cortarse fuera de la isla, y el cofre se queda quieto mientras dispara. Las espadas se llaman SPIKES:
 * 10, una cada 2 s, mas lentas (vuelo de 2 s), dibujadas con la espada de oro del juego.
 * Forzar: /dpbhook chest laser|spikes|eye|feye
 */
public final class ChestAttacks {
    private ChestAttacks() {}

    /** Gravedad de las espadas (bloques/tick^2): la misma en vfx.client.ChestFx. */
    public static final double G = 0.06;
    public static final int LASER_CHARGE = 20, SPIKES = 10, SPIKE_EVERY = 40, SWORDS_TIME = 8 + (SPIKES - 1) * SPIKE_EVERY + 2;
    private static final int LASER_COLOR = 0x4CFF2C, SWORD_COLOR = 0xFFC830;   // 1.0.21: beam verde, spikes de oro
    private static final float BEAM_SPEED = 1.25f, BEAM_END = -80;

    private static final class Sword { Vec3 a, v, b; int t, flight; final Set<UUID> hit = new HashSet<>(); }
    private static final List<Sword> SWORDS = new ArrayList<>();

    private static float yaw, pitch;

    /** Giro y elevacion del laser (grados de Minecraft) para dibujar el cofre mirando por donde dispara. */
    public static float laserYaw() { return yaw; }
    public static float laserPitch() { return pitch; }

    public static void clear() { SWORDS.clear(); }

    // ------------------------------------------------------------------ laser

    /** Un tick del laser (t desde 0). false = terminado. */
    public static boolean laser(ServerLevel l, Entity chest, Vec3 c, int t) {
        ServerPlayer p = nearest(l, c);
        if (t == 0) {
            pitch = 90;
            if (p != null) yaw = yawTo(c, p.position());
            Fx.send(l, Fx.CHARGE, null, c.add(0, -0.6, 0), c.add(0, -0.6, 0), LASER_COLOR, 2.2f, LASER_CHARGE);
            sound(l, c, SoundEvents.BELL_RESONATE, 5, 1.2f);
            sound(l, c, SoundEvents.ENDER_CHEST_OPEN, 3, 0.6f);
        }
        if (t == 2) sound(l, c, SoundEvents.ILLUSIONER_PREPARE_BLINDNESS, 5, 1.6f);
        if (t == 12) sound(l, c, SoundEvents.ILLUSIONER_PREPARE_BLINDNESS, 5, 1.1f);
        if (t < LASER_CHARGE) {
            if (p != null) yaw = yawTo(c, p.position());   // mientras carga sigue al jugador; al disparar se queda fija
            return true;
        }
        if (t == LASER_CHARGE) {
            sound(l, c, SoundEvents.EVOKER_PREPARE_SUMMON, 5, 0.5f);
            sound(l, c, SoundEvents.ENDERMAN_STARE, 5, 1.5f);
            sound(l, c, SoundEvents.ENDER_DRAGON_GROWL, 5, 0.5f);
        }
        pitch = 90 - BEAM_SPEED * (t - LASER_CHARGE);   // 1.0.21: hasta casi la vertical hacia arriba
        if (pitch < BEAM_END) return false;
        Vec3 d = Vec3.directionFromRotation(pitch, yaw), o = c.add(d.scale(1.3)), far = o.add(d.scale(230));
        BlockHitResult hit = l.clip(new ClipContext(o, far, ClipContext.Block.COLLIDER, ClipContext.Fluid.NONE, CollisionContext.empty()));
        boolean on = hit.getType() != HitResult.Type.MISS;
        Vec3 end = on ? hit.getLocation() : far;
        Fx.send(l, Fx.CLASER, chest, o, end, LASER_COLOR, 1.0f, 3);   // 1.0.21: mas grueso
        for (ServerPlayer pl : l.players()) {
            if (pl.isSpectator() || pl.distanceToSqr(c) > 250 * 250) continue;
            Vec3 body = pl.position().add(0, 0.9, 0);
            if (segDist(o, end, body) <= 2.3 || on && body.distanceTo(end) <= 4.5)
                cmd(l, "execute as " + pl.getStringUUID() + " at @s run function dke:f1/cph {d:16}");
        }
        if (on) {
            if (t % 5 == 0) l.playSound(null, end.x, end.y, end.z, SoundEvents.FIRECHARGE_USE, SoundSource.HOSTILE, 1.4f, 0.6f);
        }
        if (t % 8 == 0) sound(l, c, SoundEvents.BEACON_AMBIENT, 3, 1.8f);
        return true;
    }

    // ------------------------------------------------------------------ espadas

    /** DPB mod 1.0.21: un tick de SPIKES (t desde 0): 10 espadas, una cada 2 s. false = terminado (las espadas siguen solas). */
    public static boolean swords(ServerLevel l, Vec3 c, int t) {
        if (t == 0) sound(l, c, SoundEvents.ENDER_CHEST_OPEN, 3, 1.1f);
        if (t >= 8 && (t - 8) % SPIKE_EVERY == 0 && (t - 8) / SPIKE_EVERY < SPIKES) {
            ServerPlayer p = nearest(l, c);
            if (p != null) throwSword(l, c, p.position(), (t - 8) / SPIKE_EVERY);
        }
        return t < SWORDS_TIME;
    }

    private static void throwSword(ServerLevel l, Vec3 c, Vec3 at, int i) {
        double tx = at.x, tz = at.z;
        if (i % 3 == 2) {                                  // 1.0.21: casi todas a el; alguna cae cerca
            double an = l.random.nextDouble() * Math.PI * 2, r = 1.5 + 2.5 * l.random.nextDouble();
            tx += Math.cos(an) * r; tz += Math.sin(an) * r;
        }
        int h = l.getHeight(Heightmap.Types.MOTION_BLOCKING, Mth.floor(tx), Mth.floor(tz));
        double ty = h <= l.getMinBuildHeight() + 1 ? at.y : h;
        Sword s = new Sword();
        s.a = c.add(0, 0.6, 0);
        s.b = new Vec3(tx, ty + 0.05, tz);
        s.flight = 38 + l.random.nextInt(8);               // 1.0.21: mas lentas
        s.v = s.b.subtract(s.a).scale(1.0 / s.flight).add(0, 0.5 * G * s.flight, 0);
        SWORDS.add(s);
        Fx.send(l, Fx.SWORD, null, s.a, s.b, SWORD_COLOR, 1, s.flight);
        sound(l, c, SoundEvents.TRIDENT_THROW.value(), 2.5f, 0.7f + (i % 5) * 0.08f);
        sound(l, c, SoundEvents.PLAYER_ATTACK_SWEEP, 2, 1.3f);
    }

    private static Vec3 at(Sword s, double t) {
        return s.a.add(s.v.scale(t)).add(0, -0.5 * G * t * t, 0);
    }

    /** Vuelo, golpe y clavado de las espadas. Ejecutor: servidor (RaidChest.tick, con la raid en curso). */
    public static void tick(ServerLevel l) {
        for (Iterator<Sword> it = SWORDS.iterator(); it.hasNext(); ) {
            Sword s = it.next();
            s.t++;
            if (s.t <= s.flight) {
                Vec3 a = at(s, s.t - 1), b = at(s, s.t);
                for (ServerPlayer p : l.players()) {
                    if (p.isSpectator() || s.hit.contains(p.getUUID())) continue;
                    var box = p.getBoundingBox().inflate(0.35);
                    if (box.contains(b) || box.clip(a, b).isPresent() || s.t == s.flight && p.position().distanceTo(s.b) < 1.6) hurt(l, s, p);
                }
                if (s.t == s.flight) {
                    l.playSound(null, s.b.x, s.b.y, s.b.z, SoundEvents.TRIDENT_HIT_GROUND, SoundSource.HOSTILE, 2, 0.7f);
                    l.playSound(null, s.b.x, s.b.y, s.b.z, SoundEvents.ANVIL_LAND, SoundSource.HOSTILE, 0.6f, 1.8f);
                }
            } else if (s.t > s.flight + Fx.STUCK) it.remove();
        }
    }

    private static void hurt(ServerLevel l, Sword s, ServerPlayer p) {
        s.hit.add(p.getUUID());
        cmd(l, "damage " + p.getStringUUID() + " 10 minecraft:player_attack");
        l.playSound(null, p.getX(), p.getY(), p.getZ(), SoundEvents.PLAYER_ATTACK_STRONG, SoundSource.HOSTILE, 1.5f, 0.8f);
    }

    // ------------------------------------------------------------------ comun

    static ServerPlayer nearest(ServerLevel l, Vec3 c) {
        ServerPlayer best = null;
        double bd = 120 * 120;
        for (ServerPlayer p : l.players()) {
            if (p.isSpectator()) continue;
            double d = p.distanceToSqr(c);
            if (d < bd) { bd = d; best = p; }
        }
        return best;
    }

    private static float yawTo(Vec3 c, Vec3 t) {
        return (float) Math.toDegrees(Math.atan2(-(t.x - c.x), t.z - c.z));
    }

    private static double segDist(Vec3 a, Vec3 b, Vec3 p) {
        Vec3 ab = b.subtract(a);
        double k = ab.lengthSqr() < 1e-6 ? 0 : Mth.clamp(p.subtract(a).dot(ab) / ab.lengthSqr(), 0, 1);
        return a.add(ab.scale(k)).distanceTo(p);
    }

    static void cmd(ServerLevel l, String s) {
        l.getServer().getCommands().performPrefixedCommand(l.getServer().createCommandSourceStack().withLevel(l).withSuppressedOutput(), s);
    }

    private static void sound(ServerLevel l, Vec3 c, SoundEvent s, float vol, float pitch) {
        l.playSound(null, c.x, c.y, c.z, s, SoundSource.HOSTILE, vol, pitch);
    }
}
