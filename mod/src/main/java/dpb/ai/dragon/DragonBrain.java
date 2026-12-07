package dpb.ai.dragon;

import dpb.core.DpbSettings;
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
 * IA DE VUELO DEL DRAGON. Sustituye el "empujar con tp cada tick" del datapack (compat/dragon_bounds, el tp al centro al
 * posarse) por objetivos de vuelo: el dragon sigue moviendose con la fisica de vanilla (alas, giro, inercia) y solo cambia
 * HACIA DONDE vuela.
 * <ul>
 *   <li>Vuelta de espera (HOLDING_PATTERN): circula entre radio 40 y 80 alrededor de la isla, a 16-34 bloques del suelo o de
 *       la punta de los pilares, cambia a veces de sentido y hace pasadas sobre los jugadores. Las decisiones de vanilla
 *       (posarse, ir a por un jugador) se toman con las mismas probabilidades, al acabar cada tramo.</li>
 *   <li>Aproximacion (LANDING_APPROACH): planeo recto hacia la punta del pincho central, sin el teletransporte de antes.</li>
 *   <li>Seguridad (todas las fases libres): mira 8-24 bloques por delante y sube antes de chocar con la isla o un pilar; si
 *       sale de la arena durante una carga, vuelve a la vuelta de espera.</li>
 * </ul>
 * No toca al dragon mientras un ataque lo controla: fases distintas de las anteriores, tags trueEnding_inattack / dke.ds.*,
 * secuencias (dke.seq), espejos de TRU.E, o si un comando lo acaba de teletransportar (cede 30 ticks).
 */
public final class DragonBrain {
    private static final Map<EnderDragon, State> STATES = new WeakHashMap<>();
    private static final double MAX_R = 150, MAX_Y = 175;

    private DragonBrain() {}

    private static final class State {
        Vec3 target;
        int age;
        int legs;
        boolean clockwise;
        int yield;
        Vec3 last;
        int approachStage;
        int approachAge;
    }

    private static State state(EnderDragon d) {
        return STATES.computeIfAbsent(d, k -> new State());
    }

    // ============================================================================================ cuando actua

    /** La pelea de DPB tiene a este dragon en vuelo libre y nada mas lo esta controlando. */
    public static boolean controls(EnderDragon d) {
        if (d.level().isClientSide() || d.level().dimension() != Level.END) return false;
        ServerLevel l = (ServerLevel) d.level();
        if (!DpbSettings.get(l.getServer()).dragonBrain()) return false;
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

    /** Sustituye DragonHoldingPatternPhase.doServerTick. */
    public static void holdTick(EnderDragon d) {
        State s = state(d);
        if (teleported(d, s)) return;
        avoidTerrain(d, s);
        s.age++;
        if (s.target == null || s.age > 240 || s.target.distanceToSqr(d.position()) < 144.0
                || d.horizontalCollision || d.verticalCollision) {
            decide(d, s);
        }
    }

    public static Vec3 holdTarget(EnderDragon d) {
        State s = state(d);
        return s.target != null ? s.target : d.position().add(d.getLookAngle().scale(20));
    }

    private static void decide(EnderDragon d, State s) {
        ServerLevel l = (ServerLevel) d.level();
        RandomSource r = d.getRandom();
        s.age = 0;
        s.legs++;
        if (s.legs >= 3) {
            EndDragonFight fight = d.getDragonFight();
            int crystals = fight == null ? 0 : fight.getCrystalsAlive();
            if (r.nextInt(crystals + 3) == 0) {
                s.legs = 0;
                debug(l, "se va a posar");
                d.getPhaseManager().setPhase(EnderDragonPhase.LANDING_APPROACH);
                return;
            }
            Player p = nearestFighter(l, d);
            if (p != null) {
                double far = Mth.square(p.getX()) + Mth.square(p.getZ());
                if (r.nextInt((int) (far / 512.0 + 2.0)) == 0 || r.nextInt(crystals + 2) == 0) {
                    s.legs = 0;
                    debug(l, "va a por " + p.getScoreboardName());
                    d.getPhaseManager().setPhase(EnderDragonPhase.STRAFE_PLAYER);
                    d.getPhaseManager().getPhase(EnderDragonPhase.STRAFE_PLAYER).setTarget(p);
                    return;
                }
            }
        }
        if (r.nextInt(8) == 0) s.clockwise = !s.clockwise;
        double x, z, y;
        Player swoop = r.nextInt(5) == 0 ? nearestFighter(l, d) : null;
        if (swoop != null) {
            double a = r.nextDouble() * Math.PI * 2, off = 6 + r.nextDouble() * 6;
            x = swoop.getX() + Math.cos(a) * off;
            z = swoop.getZ() + Math.sin(a) * off;
            y = Math.max(swoop.getY(), clearance(l, x, z)) + 10 + r.nextDouble() * 6;
            debug(l, "pasada sobre " + swoop.getScoreboardName());
        } else {
            double a0 = Math.atan2(d.getZ(), d.getX());
            double step = Math.toRadians(35 + r.nextDouble() * 30) * (s.clockwise ? -1 : 1);
            double rad = 40 + r.nextDouble() * 40;
            x = Math.cos(a0 + step) * rad;
            z = Math.sin(a0 + step) * rad;
            y = clearance(l, x, z) + 16 + r.nextDouble() * 18;
        }
        y = Mth.clamp(y, clearance(l, x, z) + 12, 140);
        s.target = new Vec3(x, y, z);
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
        if (Mth.square(d.getX()) + Mth.square(d.getZ()) > MAX_R * MAX_R || d.getY() > MAX_Y) {
            debug((ServerLevel) d.level(), "vuelve a la arena");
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

    private static void debug(ServerLevel l, String msg) {
        if (!DpbSettings.get(l.getServer()).dragonDebug()) return;
        Component c = Component.literal("[IA dragon] " + msg).withStyle(ChatFormatting.DARK_PURPLE);
        for (ServerPlayer p : l.players()) if (p.hasPermissions(2)) p.sendSystemMessage(c);
    }

    @SuppressWarnings("unused")
    private static final int RING = IslandLayout.PILLAR_RING;
}
