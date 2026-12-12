package dpb.ai.dragon;

import dpb.core.Scores;
import dpb.island.IslandLayout;
import dpb.island.Pillars;
import net.minecraft.ChatFormatting;
import net.minecraft.core.BlockPos;
import net.minecraft.network.chat.Component;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.util.Mth;
import net.minecraft.util.RandomSource;
import net.minecraft.world.entity.boss.enderdragon.EnderDragon;
import net.minecraft.world.entity.boss.enderdragon.phases.DragonPhaseInstance;
import net.minecraft.world.entity.boss.enderdragon.phases.EnderDragonPhase;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.level.Level;
import net.minecraft.world.level.dimension.end.EndDragonFight;
import net.minecraft.world.level.levelgen.Heightmap;
import net.minecraft.world.level.levelgen.feature.SpikeFeature.EndSpike;
import net.minecraft.world.phys.Vec3;

import java.util.List;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * IA DE VUELO DEL DRAGON. Sustituye el "empujar con tp cada tick" de las funciones (compat/dragon_bounds, el tp al centro al
 * posarse) por objetivos de vuelo: el dragon sigue moviendose con la fisica de vanilla (alas, giro, inercia) y solo cambia
 * HACIA DONDE vuela.
 * <ul>
 *   <li>Vuelta de espera (HOLDING_PATTERN): orbita continua entre radio 40 y 80 alrededor de la isla, a 16-34 bloques del suelo o
 *       de la punta de los pilares; cambia a veces de sentido, hace pasadas sobre los jugadores y tandas de embestidas. Las decisiones de vanilla
 *       (posarse, ir a por un jugador) se toman con las mismas probabilidades, al acabar cada tramo.</li>
 *   <li>Aproximacion (LANDING_APPROACH): planeo recto hacia la punta del pincho central, sin el teletransporte de antes.</li>
 *   <li>Prime (fase 3): ronda dentro del anillo de torres (orbita 30-56, embestidas 34-58, nunca mas de 76 del centro) y cambia
 *       de sentido mas a menudo.</li>
 *   <li>Seguridad (todas las fases libres): mira 8-24 bloques por delante y sube antes de chocar con la isla o un pilar; si
 *       sale de la arena durante una carga, vuelve a la vuelta de espera.</li>
 * </ul>
 * No toca al dragon mientras un ataque lo controla: fases distintas de las anteriores, tags trueEnding_inattack / dke.ds.*,
 * secuencias (dke.seq), espejos de TRU.E, o si un comando lo acaba de teletransportar (cede 30 ticks).
 */
public final class DragonBrain {
    private static final Map<EnderDragon, State> STATES = new WeakHashMap<>();
    private static final double MAX_R = IslandLayout.PILLAR_RING + 22, MAX_Y = 175;   // 1.0.6: antes 150 (se iba muy lejos)
    /** Prime: radio maximo (un poco por fuera de las torres, que estan a 64) */
    private static final double PRIME_R = IslandLayout.PILLAR_RING + 12;

    private DragonBrain() {}

    private static final class State {
        Vec3 target;
        int age, nextDecision;
        /** orbita: radio actual y deseado, altura sobre el suelo actual y deseada, y del objetivo suavizada */
        double orbitR, orbitGoal, alt, altGoal, ty;
        Vec3 swoop;
        /** 1.0.16: altura que gana antes de la pasada en picado (0 = ya esta bajando) */
        double climb;
        /** embestidas que faltan, ticks del tramo actual, su duracion y direccion */
        int dashes, dashT, dashLen;
        Vec3 dashDir;
        int legs;
        boolean clockwise;
        int yield;
        Vec3 last;
        int approachStage;
        int approachAge;
        /** 1.0.6: dano reciente (ventana que se olvida sola), espera entre rabias, rabia en curso y subida vertical */
        float lastHp = -1;
        double hurt;
        int rageCd, vert;
        boolean rage;
        /** 1.0.6: EMBESTIDA a un jugador: ticks que faltan (carga + carrera), objetivo, direccion y si ya golpeo */
        int ram;
        ServerPlayer ramTgt;
        Vec3 ramDir;
        boolean ramHit;
    }

    private static boolean prime(EnderDragon d) {
        return Scores.get(d, "dke.phase", -1) == 3;
    }

    /** Radio de orbita en [lo, hi]: en Prime el anillo de torres, si no el normal. */
    private static double orbitClamp(EnderDragon d, double r) {
        return prime(d) ? Mth.clamp(r, 30, 56) : Mth.clamp(r, 36, 62);   // 1.0.6: antes 40-80
    }

    private static State state(EnderDragon d) {
        return STATES.computeIfAbsent(d, k -> new State());
    }

    // ============================================================================================ cuando actua

    /** La pelea de DPB tiene a este dragon en vuelo libre y nada mas lo esta controlando. */
    public static boolean controls(EnderDragon d) {
        if (d.level().isClientSide() || d.level().dimension() != Level.END) return false;
        ServerLevel l = (ServerLevel) d.level();
        var tags = d.getTags();
        if (!tags.contains("dke.started") || tags.contains("trueEnding_mirrordragon") || tags.contains("trueEnding_inattack")
                || tags.contains("trueEnding_inattack_doubledive") || tags.contains("dke.ds.mark") || tags.contains("dke.ds.pm")) return false;
        int phase = Scores.get(d, "dke.phase", -1);
        boolean free = phase == 3 || (phase == 1 && tags.contains("dke.freed"));
        if (!free) return false;
        if (Scores.get(d, "dke.seq", 0) != 0) return false;
        return state(d).yield <= 0;
    }

    /** Cada tick tras moverse el dragon (EntityTickEvent.Post): detecta teletransportes de comandos y aplica la seguridad. */
    public static void postTick(EnderDragon d) {
        if (d.level().isClientSide()) return;
        State s = state(d);
        if (s.yield > 0) s.yield--;
        s.last = d.position();
        // 1.0.6: dano recibido en los ultimos ~3 s (para la rabia de embestidas)
        float hp = d.getHealth();
        if (s.lastHp > 0 && hp < s.lastHp) s.hurt += s.lastHp - hp;
        s.hurt *= 0.985;
        s.lastHp = hp;
        if (s.rageCd > 0) s.rageCd--;
        EnderBite.postTick(d);
        MegaDive.postTick(d);   // 1.0.16
    }

    /** Antes de decidir (inicio de la fase): si alguien movio al dragon de golpe desde el tick anterior, cede el control. */
    private static boolean teleported(EnderDragon d, State s) {
        if (s.last != null && s.last.distanceToSqr(d.position()) > 16.0) {
            s.yield = 30;
            s.target = null;
            s.last = d.position();
            return true;
        }
        return false;
    }

    // ============================================================================================ vuelta de espera

    /**
     * Sustituye DragonHoldingPatternPhase.doServerTick. Orbita continua: el objetivo va siempre ~32 grados por delante en
     * el circulo, con radio y altura que cambian despacio (sin los giros bruscos de ir de punto en punto, que lo hacian
     * tambalearse). Cada 5-10 s decide: posarse, cargar, pasada sobre un jugador o una tanda de embestidas.
     */
    public static void holdTick(EnderDragon d) {
        State s = state(d);
        if (EnderBite.active(d)) {
            EnderBite.steer(d);
            s.target = EnderBite.target(d);
            return;
        }
        if (MegaDive.active(d)) {   // 1.0.16
            MegaDive.steer(d);
            s.target = MegaDive.target(d);
            s.swoop = null;
            s.dashes = s.ram = s.vert = 0;
            s.ty = Math.min(d.getY(), 140);
            return;
        }
        if (teleported(d, s)) return;
        ServerLevel l = (ServerLevel) d.level();
        s.age++;
        if (s.orbitR <= 0) {
            s.orbitR = s.orbitGoal = orbitClamp(d, Math.sqrt(d.getX() * d.getX() + d.getZ() * d.getZ()));
            s.alt = s.altGoal = 24;
            s.ty = d.getY();
            s.nextDecision = 120;
        }
        // 1.0.6: RABIA: si en Prime recibe mucho dano seguido, hace 3-4 embestidas rapidas seguidas, sube en vertical y
        // remata con un mega picado (SUPER DIVE de las funciones, dke:sdv/start)
        if (prime(d) && s.dashes == 0 && s.vert == 0 && s.ram == 0 && s.rageCd == 0 && s.hurt > Math.max(40, d.getMaxHealth() * 0.045)) {
            s.rage = true;
            s.dashes = 3 + d.getRandom().nextInt(2);
            s.dashT = 0;
            s.swoop = null;
            s.hurt = 0;
            s.rageCd = 700;
            l.playSound(null, d.blockPosition(), net.minecraft.sounds.SoundEvents.ENDER_DRAGON_GROWL, net.minecraft.sounds.SoundSource.HOSTILE, 8f, 0.7f);
        }
        if (s.ram > 0) {
            ramTick(l, d, s);
        } else if (s.vert > 0) {
            vertTick(l, d, s);
        } else if (s.dashes > 0) {
            dashTick(l, d, s);
        } else if (s.swoop != null) {
            swoopTick(l, d, s);
        } else {
            s.orbitR += (s.orbitGoal - s.orbitR) * 0.01;
            s.alt += (s.altGoal - s.alt) * 0.02;
            double a = Math.atan2(d.getZ(), d.getX()) + (s.clockwise ? -1 : 1) * 0.56;
            double x = Math.cos(a) * s.orbitR, z = Math.sin(a) * s.orbitR;
            s.ty += (Mth.clamp(clearance(l, x, z) + s.alt, 0, 140) - s.ty) * (prime(d) ? 0.08 : 0.03);   // 1.0.2h: Chaos Prison mas suave
            s.target = new Vec3(x, s.ty, z);
        }
        avoidTerrain(d, s);
        if (s.dashes == 0 && s.vert == 0 && s.ram == 0 && s.swoop == null && (s.age >= s.nextDecision || d.horizontalCollision)) decide(d, s);
    }

    public static Vec3 holdTarget(EnderDragon d) {
        State s = state(d);
        return s.target != null ? s.target : d.position().add(d.getLookAngle().scale(20));
    }

    private static void decide(EnderDragon d, State s) {
        ServerLevel l = (ServerLevel) d.level();
        RandomSource r = d.getRandom();
        s.age = 0;
        s.nextDecision = 100 + r.nextInt(100);
        s.legs++;
        boolean pr = prime(d);
        // 1.0.2h: en Chaos Prison (liberado) la IA es sencilla: solo vueltas, ataques (strafe) y posarse, sin embestidas ni
        // pasadas en picado; decide antes (cada 2 tramos) para que ataque y se pose a menudo
        if (s.legs >= (pr ? 3 : 2)) {
            EndDragonFight fight = d.getDragonFight();
            int crystals = fight == null ? 0 : fight.getCrystalsAlive();
            if (r.nextInt(crystals + 3) == 0) {
                s.legs = 0;
                d.getPhaseManager().setPhase(EnderDragonPhase.LANDING_APPROACH);
                return;
            }
            Player p = nearestFighter(l, d);
            if (p != null) {
                double far = Mth.square(p.getX()) + Mth.square(p.getZ());
                if (r.nextInt((int) (far / 512.0 + 2.0)) == 0 || r.nextInt(crystals + 2) == 0) {
                    s.legs = 0;
                    d.getPhaseManager().setPhase(EnderDragonPhase.STRAFE_PLAYER);
                    d.getPhaseManager().getPhase(EnderDragonPhase.STRAFE_PLAYER).setTarget(p);
                    return;
                }
            }
        }
        if (r.nextInt(pr ? 3 : 6) == 0) s.clockwise = !s.clockwise;
        s.orbitGoal = pr ? 30 + r.nextDouble() * 26 : 36 + r.nextDouble() * 26;   // 1.0.6: antes 40-80
        s.altGoal = pr ? 16 + r.nextDouble() * 18 : 20 + r.nextDouble() * 8;   // 1.0.2h: Chaos Prison sin subidas/bajadas bruscas
        if (!pr) return;
        int roll = r.nextInt(10);
        if (roll < 3) {
            s.dashes = 2 + r.nextInt(3);
            s.dashT = 0;
        } else if (roll < 5 && nearestFighter(l, d) instanceof ServerPlayer rp && rp.distanceToSqr(d) < 80 * 80) {
            // 1.0.6: EMBESTIDA: elige a un jugador, se para a cargar y va directo a por el para empujarlo
            s.ram = RAM_WIND + RAM_RUN;
            s.ramTgt = rp;
            s.ramHit = false;
            s.ramDir = null;
            l.playSound(null, d.blockPosition(), net.minecraft.sounds.SoundEvents.ENDER_DRAGON_GROWL, net.minecraft.sounds.SoundSource.HOSTILE, 8f, 1.2f);
        } else if (roll < 7) {
            Player swoop = nearestFighter(l, d);
            if (swoop != null) {
                double a = r.nextDouble() * Math.PI * 2, off = 6 + r.nextDouble() * 6;
                double x = swoop.getX() + Math.cos(a) * off, z = swoop.getZ() + Math.sin(a) * off, sr = Math.sqrt(x * x + z * z);
                if (pr && sr > PRIME_R - 10) { x *= (PRIME_R - 10) / sr; z *= (PRIME_R - 10) / sr; }
                s.swoop = new Vec3(x, Mth.clamp(Math.max(swoop.getY(), clearance(l, x, z)) + 10 + r.nextDouble() * 6, clearance(l, x, z) + 12, 140), z);
                s.climb = Math.min(Math.max(d.getY(), s.swoop.y) + 26, 165);   // 1.0.16: primero gana altura
                near(l, d, net.minecraft.sounds.SoundEvents.ENDER_DRAGON_FLAP, 0.8f, 0.8f);
            }
        }
    }

    /** 1.0.16: pasada en picado: sube con fuerza hasta climb y desde ahi se lanza en picado hacia el punto junto al jugador. */
    private static void swoopTick(ServerLevel l, EnderDragon d, State s) {
        if (s.climb > 0) {
            Vec3 h = d.getDeltaMovement().multiply(0.9, 0, 0.9);
            d.setDeltaMovement(h.x, Math.min(1.5, Math.max(0.25, d.getDeltaMovement().y + 0.12)), h.z);
            s.target = new Vec3(s.swoop.x, d.getY() + 20, s.swoop.z);
            if (d.getY() >= s.climb || s.age > 50) {
                s.climb = 0;
                s.age = 0;
                dpb.vfx.DragonAura.boost(d, 30);
                near(l, d, net.minecraft.sounds.SoundEvents.PHANTOM_SWOOP, 1f, 0.6f);
                near(l, d, net.minecraft.sounds.SoundEvents.ENDER_DRAGON_GROWL, 0.6f, 1.2f);
            }
            return;
        }
        Vec3 to = s.swoop.subtract(d.position());
        Vec3 dir = to.normalize();
        s.target = s.swoop;
        d.setDeltaMovement(d.getDeltaMovement().scale(0.7).add(dir.scale(0.6)));   // hasta 2 b/tick
        d.setYRot(Mth.approachDegrees(d.getYRot(), (float) (180.0 - Mth.atan2(dir.x, dir.z) * Mth.RAD_TO_DEG), 14f));
        if (to.lengthSqr() < 100 || s.age > 70) {
            s.swoop = null;
            s.ty = d.getY();
        }
    }

    /**
     * 1.0.16: sonido del dragon en vuelo rapido. playSound lo dejaba en el punto de salida mientras el dragon se alejaba a ~48
     * bloques por segundo y casi no se oia: ahora suena para cada jugador del End en la direccion del dragon, a 12 bloques como mucho.
     */
    static void near(ServerLevel l, EnderDragon d, net.minecraft.sounds.SoundEvent snd, float vol, float pitch) {
        var h = net.minecraft.core.registries.BuiltInRegistries.SOUND_EVENT.wrapAsHolder(snd);
        long seed = l.random.nextLong();
        for (ServerPlayer p : l.players()) {
            Vec3 ear = p.getEyePosition(), to = d.position().subtract(ear);
            double r = to.length();
            Vec3 at = r <= 12 ? d.position() : ear.add(to.scale(12 / r));
            p.connection.send(new net.minecraft.network.protocol.game.ClientboundSoundPacket(h, net.minecraft.sounds.SoundSource.HOSTILE, at.x, at.y, at.z, Math.max(1f, vol * 2f), pitch, seed));
        }
    }

    /** 1.0.16: sonido de una embestida. DPB mod 1.0.22: sin la onda de viento (barrera del sonido): esa es la del DODGE
     *  (dodgeFx). Ejecutor: servidor (vuelo del dragon). Forzar: embestidas del vuelo normal. */
    private static void dashFx(ServerLevel l, EnderDragon d, Vec3 dir, int ticks, float pitch) {
        near(l, d, net.minecraft.sounds.SoundEvents.TRIDENT_RIPTIDE_3.value(), 1f, 0.7f * pitch);
        near(l, d, net.minecraft.sounds.SoundEvents.PHANTOM_SWOOP, 1f, 0.5f * pitch);
        near(l, d, net.minecraft.sounds.SoundEvents.ENDER_DRAGON_FLAP, 1f, 1.2f * pitch);
    }

    /** DPB mod 1.0.22: onda de viento (barrera del sonido, Fx.SONIC) del DODGE, en la direccion en que se mueve el dragon
     *  (si apenas se mueve, hacia donde mira). Ejecutor: dragon (/dpbhook dodge, desde dke:dg/go). Forzar: /function dke:force/dodge */
    public static int dodgeFx(EnderDragon d) {
        if (!(d.level() instanceof ServerLevel l)) return 0;
        Vec3 dir = d.getDeltaMovement();
        if (dir.lengthSqr() < 1e-3) dir = Vec3.directionFromRotation(0, d.getYRot() + 180f);
        dpb.vfx.Fx.send(l, dpb.vfx.Fx.SONIC, d, d.position(), dir.normalize(), 0xC68CFF, 6.5f, 14);
        return 1;
    }

    /** Embestidas: tramos rectos y muy rapidos de 60-85 grados de circulo, con una breve pausa de planeo entre uno y otro. */
    private static final double DASH_SPEED = 2.4;
    private static final int DASH_GLIDE = 8;

    private static void dashTick(ServerLevel l, EnderDragon d, State s) {
        if (s.dashT <= 0) {
            double a0 = Math.atan2(d.getZ(), d.getX()), a1 = a0 + (s.clockwise ? -1 : 1) * Math.toRadians(60 + d.getRandom().nextDouble() * 25);
            double hr = Math.sqrt(d.getX() * d.getX() + d.getZ() * d.getZ());
            double rad = prime(d) ? Mth.clamp(hr, 34, 58) : Mth.clamp(hr, 40, 62);   // 1.0.6: antes 45-85
            double x = Math.cos(a1) * rad, z = Math.sin(a1) * rad;
            Vec3 end = new Vec3(x, Mth.clamp(clearance(l, x, z) + 18, 0, 140), z);
            Vec3 delta = end.subtract(d.position());
            s.dashDir = delta.normalize();
            double sp = s.rage ? DASH_SPEED * 1.3 : DASH_SPEED;
            s.dashLen = Mth.clamp((int) Math.ceil(delta.length() / sp), 6, 32);
            s.dashT = s.dashLen + (s.rage ? 3 : DASH_GLIDE);
            s.target = end;
            dpb.vfx.DragonAura.boost(d, s.dashLen + 4);
            dashFx(l, d, s.dashDir, s.dashLen + 2, 1f);   // 1.0.16
        }
        s.dashT--;
        int glide = s.rage ? 3 : DASH_GLIDE;
        if (s.dashT >= glide) {
            d.setDeltaMovement(s.dashDir.scale(s.rage ? DASH_SPEED * 1.3 : DASH_SPEED));
            float want = (float) (180.0 - Mth.atan2(s.dashDir.x, s.dashDir.z) * Mth.RAD_TO_DEG);
            d.setYRot(Mth.approachDegrees(d.getYRot(), want, 20f));
        }
        if (s.dashT == 0) {
            s.dashes--;
            if (s.dashes == 0 && s.rage) {   // 1.0.6: fin de la rabia: embestida vertical
                s.rage = false;
                s.vert = 18;
                dpb.vfx.DragonAura.boost(d, 30);
                dashFx(l, d, new Vec3(0, 1, 0), 18, 0.9f);   // 1.0.16
                near(l, d, net.minecraft.sounds.SoundEvents.WARDEN_SONIC_CHARGE, 1f, 0.7f);
            }
            if (s.dashes == 0) {
                s.ty = d.getY();
                s.orbitR = orbitClamp(d, Math.sqrt(d.getX() * d.getX() + d.getZ() * d.getZ()));
                s.age = 0;
            }
        }
    }

    private static final int RAM_WIND = 22, RAM_RUN = 34;
    private static final double RAM_SPEED = 2.9;

    /**
     * 1.0.6: EMBESTIDA: 22 ticks frenando y mirando al jugador (rugido, linea de aviso del mod hacia el), luego carrera recta
     * a donde estara (posicion + velocidad x 8) a 2.9 b/tick; si lo toca: empujon fuerte (2.6 horizontal, 0.9 hacia arriba)
     * y 8 de dano. Acaba al pasar de largo, al tocar suelo o a los 34 ticks.
     */
    private static void ramTick(ServerLevel l, EnderDragon d, State s) {
        s.ram--;
        ServerPlayer p = s.ramTgt;
        if (p == null || !p.isAlive() || p.isSpectator() || p.level() != l) { s.ram = 0; endRam(d, s); return; }
        if (s.ram >= RAM_RUN) {   // carga
            d.setDeltaMovement(d.getDeltaMovement().scale(0.8));
            Vec3 to = p.position().subtract(d.position());
            s.target = p.position().add(0, 2, 0);
            float want = (float) (180.0 - Mth.atan2(to.x, to.z) * Mth.RAD_TO_DEG);
            d.setYRot(Mth.approachDegrees(d.getYRot(), want, 12f));
            if (s.ram % 4 == 0)
                net.neoforged.neoforge.network.PacketDistributor.sendToPlayersInDimension(l, new dpb.vfx.VfxPayload(dpb.vfx.VfxPayload.BEAM, 0,
                        d.getX(), d.getY() + 2, d.getZ(), p.getX(), p.getY() + 1, p.getZ(), 0xFF3B6B, 0.18f, 5, 0, 0f));
            if (s.ram == RAM_RUN) {
                Vec3 aim = p.position().add(p.getDeltaMovement().multiply(8, 0, 8)).add(0, 1, 0);
                s.ramDir = aim.subtract(d.position()).normalize();
                dpb.vfx.DragonAura.boost(d, RAM_RUN);
                dashFx(l, d, s.ramDir, RAM_RUN, 1.1f);   // 1.0.16
            }
            return;
        }
        d.setDeltaMovement(s.ramDir.scale(RAM_SPEED));
        s.target = d.position().add(s.ramDir.scale(20));
        float want = (float) (180.0 - Mth.atan2(s.ramDir.x, s.ramDir.z) * Mth.RAD_TO_DEG);
        d.setYRot(Mth.approachDegrees(d.getYRot(), want, 20f));
        if (!s.ramHit && d.getBoundingBox().inflate(3).intersects(p.getBoundingBox())) {
            s.ramHit = true;
            Vec3 k = new Vec3(s.ramDir.x, 0, s.ramDir.z).normalize().scale(2.6);
            p.hurt(d.damageSources().mobAttack(d), 8f);
            p.setDeltaMovement(k.x, 0.9, k.z);
            p.hurtMarked = true;
            l.playSound(null, p.blockPosition(), net.minecraft.sounds.SoundEvents.PLAYER_ATTACK_KNOCKBACK, net.minecraft.sounds.SoundSource.HOSTILE, 4f, 0.6f);
            l.playSound(null, p.blockPosition(), net.minecraft.sounds.SoundEvents.MACE_SMASH_GROUND_HEAVY, net.minecraft.sounds.SoundSource.HOSTILE, 3f, 0.8f);
            net.neoforged.neoforge.network.PacketDistributor.sendToPlayersInDimension(l, new dpb.vfx.VfxPayload(dpb.vfx.VfxPayload.FLASH, 0,
                    p.getX(), p.getY() + 1, p.getZ(), 0, 0, 0, 0xFF3B6B, 5f, 8, 0, 0f));
        }
        boolean past = s.ramDir.dot(p.position().subtract(d.position())) < -14;
        if (s.ram <= 0 || past || d.getY() < clearance(l, d.getX(), d.getZ()) + 3) { s.ram = 0; endRam(d, s); }
    }

    private static void endRam(EnderDragon d, State s) {
        s.ramTgt = null;
        s.ty = d.getY();
        s.orbitR = orbitClamp(d, Math.sqrt(d.getX() * d.getX() + d.getZ() * d.getZ()));
        s.age = 0;
    }

    /** 1.0.6: embestida vertical de la rabia (sube recto ~40 bloques) y al acabar lanza el mega picado (SUPER DIVE). */
    private static void vertTick(ServerLevel l, EnderDragon d, State s) {
        s.vert--;
        d.setDeltaMovement(d.getDeltaMovement().multiply(0.3, 0, 0.3).add(0, 2.3, 0));
        s.target = d.position().add(d.getLookAngle().multiply(1, 0, 1).scale(10)).add(0, 20, 0);
        if (d.getY() > 150) s.vert = Math.min(s.vert, 1);
        if (s.vert == 0) {
            s.ty = d.getY();
            s.age = 0;
            var src = l.getServer().createCommandSourceStack().withEntity(d).withPosition(d.position()).withLevel(l)
                    .withPermission(4).withSuppressedOutput();
            l.getServer().getCommands().performPrefixedCommand(src, "function dke:sdv/start");
        }
    }

    private static Player nearestFighter(ServerLevel l, EnderDragon d) {
        Player best = null;
        double bd = Double.MAX_VALUE;
        for (ServerPlayer p : l.players()) {
            if (!p.isAlive() || p.isSpectator() || p.isCreative()) continue;
            if (Mth.square(p.getX()) + Mth.square(p.getZ()) > 160 * 160) continue;
            double dd = p.distanceToSqr(d);
            if (dd < bd) { bd = dd; best = p; }
        }
        return best;
    }

    // ============================================================================================ aproximacion

    /** Sustituye DragonLandingApproachPhase.doServerTick: planeo hasta la punta del pincho central. */
    public static void approachTick(EnderDragon d) {
        State s = state(d);
        if (teleported(d, s)) return;
        ServerLevel l = (ServerLevel) d.level();
        BlockPos podium = l.getHeightmapPos(Heightmap.Types.MOTION_BLOCKING_NO_LEAVES, BlockPos.ZERO);
        s.approachAge++;
        double hx = d.getX(), hz = d.getZ();
        double hd = Math.sqrt(hx * hx + hz * hz);
        if (s.approachStage == 0) {
            double nx = hd < 1 ? 1 : hx / hd, nz = hd < 1 ? 0 : hz / hd;
            s.target = new Vec3(nx * 28, podium.getY() + 14, nz * 28);
            if (s.target.distanceToSqr(d.position()) < 100 || s.approachAge > 200) s.approachStage = 1;
        } else {
            s.target = new Vec3(0.5, podium.getY() + 4, 0.5);
        }
        avoidTerrain(d, s);
        if ((s.approachStage == 1 && hd < 5 && Math.abs(d.getY() - podium.getY()) < 9) || s.approachAge > 400) {
            s.approachStage = 0;
            s.approachAge = 0;
            s.target = null;
            d.getPhaseManager().setPhase(EnderDragonPhase.LANDING);
        }
    }

    public static Vec3 approachTarget(EnderDragon d) {
        return holdTarget(d);
    }

    /** Al salir de la aproximacion por otra via (ataque, golpe) se reinicia. */
    public static void resetApproach(EnderDragon d) {
        State s = state(d);
        s.approachStage = 0;
        s.approachAge = 0;
    }

    // ============================================================================================ seguridad

    /** Fases libres de vanilla (carga, ataque en picado): si sale de la arena, vuelta de espera. */
    public static void safety(EnderDragon d) {
        DragonPhaseInstance ph = d.getPhaseManager().getCurrentPhase();
        EnderDragonPhase<?> type = ph.getPhase();
        if (type != EnderDragonPhase.STRAFE_PLAYER && type != EnderDragonPhase.CHARGING_PLAYER) return;
        double lim = prime(d) ? PRIME_R : MAX_R;
        if (Mth.square(d.getX()) + Mth.square(d.getZ()) > lim * lim || d.getY() > MAX_Y) {
            d.getPhaseManager().setPhase(EnderDragonPhase.HOLDING_PATTERN);
        }
    }

    /** Mira por delante y, si va a chocar con la isla o un pilar, sube el objetivo y da un empujon de ala hacia arriba. */
    private static void avoidTerrain(EnderDragon d, State s) {
        ServerLevel l = (ServerLevel) d.level();
        Vec3 v = d.getDeltaMovement();
        Vec3 dir = v.horizontalDistanceSqr() > 1.0E-4 ? new Vec3(v.x, 0, v.z).normalize() : d.getLookAngle().multiply(1, 0, 1).normalize();
        double need = Double.NEGATIVE_INFINITY;
        for (int k = 8; k <= 24; k += 8) {
            Vec3 p = d.position().add(dir.scale(k));
            need = Math.max(need, clearance(l, p.x, p.z) + 10);
        }
        if (d.getY() < need) {
            d.setDeltaMovement(v.add(0, Math.min(0.08, (need - d.getY()) * 0.01), 0));
            if (s.target != null && s.target.y < need + 8) s.target = new Vec3(s.target.x, need + 8, s.target.z);
        }
    }

    /** Altura minima segura en (x, z): el suelo o, cerca de un pilar, su punta. */
    private static double clearance(ServerLevel l, double x, double z) {
        int bx = Mth.floor(x), bz = Mth.floor(z);
        double h = l.hasChunk(bx >> 4, bz >> 4) ? l.getHeight(Heightmap.Types.MOTION_BLOCKING, bx, bz) : 60;
        if (h <= l.getMinBuildHeight() + 1) h = 50; // fuera de la isla: vacio
        List<EndSpike> spikes = Pillars.spikes(l);
        for (EndSpike sp : spikes) {
            double dx = x - sp.getCenterX(), dz = z - sp.getCenterZ();
            if (dx * dx + dz * dz < Mth.square(IslandLayout.PILLAR_FOOTPRINT + 7)) h = Math.max(h, Pillars.crystalY(sp) + 5);
        }
        return h;
    }

}
