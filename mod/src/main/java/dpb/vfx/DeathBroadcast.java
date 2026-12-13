package dpb.vfx;

import net.minecraft.core.BlockPos;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.entity.boss.enderdragon.EnderDragon;
import net.minecraft.world.level.levelgen.Heightmap;
import net.neoforged.neoforge.network.PacketDistributor;

import java.util.HashSet;
import java.util.List;
import java.util.Set;

/**
 * DPB mod 1.0.2h: cuando el dragon empieza a morir (dragonDeathTime 1) todos los jugadores del End ven la misma muerte
 * cinematografica (paquete DEATHCINE, aunque esten lejos) y se colocan repartidos en un anillo a 25 bloques de la fuente
 * central, mirando al centro (antes podian quedar todos encima de la fuente).
 */
public final class DeathBroadcast {
    private static final Set<Integer> SENT = new HashSet<>();
    private static final double RING = 25;
    /**
     * DPB mod 1.0.27: guion de la cinematica de muerte (ticks desde que empieza a morir), comun a servidor y cliente: las 4 primeras
     * torres revientan cada una en su plano (TOWER_AT) y el resto en el plano lejano; END = la camara vuelve (pantalla ya blanca).
     * DPB mod 1.0.29: guion de 20 s: 2 torres en plano y las demas en el plano lejano y el cenital; COLLAPSE = el dragon se
     * desploma en el agujero negro (el servidor lo retiene en dragonDeathTime 140 hasta ahi y luego lo acaba de matar).
     */
    public static final int[] TOWER_AT = {50, 70, 92, 100, 108, 118, 142, 154, 166, 178};
    public static final int[] TOWER_KIND = {2, 1, 2, 1, 0, 0, 0, 0, 1, 1};
    public static final int END = 400, COLLAPSE = 218;
    private static long cineStart = -1;

    private DeathBroadcast() {}

    /** 1.0.2i: lluvia de experiencia: empieza cuando ya se fue el fogonazo (jugadores en el suelo). */
    private static long rainAt = -1;
    private static int rainLeft;
    /** Puntos de experiencia de 500 niveles (formula de vanilla: 4.5 n^2 - 162.5 n + 2220). */
    private static final int XP_500 = (int) (4.5 * 500 * 500 - 162.5 * 500 + 2220);
    private static final int ORBS = 1000;

    /** 1.0.3: sitio fijo de cada jugador en el anillo mientras dura la camara de muerte (y el fogonazo); hasta holdUntil. */
    private static final java.util.Map<java.util.UUID, net.minecraft.world.phys.Vec3> SPOTS = new java.util.HashMap<>();
    private static long holdUntil = -1;

    public static void tick(ServerLevel end) {
        rain(end);
        hold(end);
        guard(end);
        // 1.0.6: getDragons() solo da dragones VIVOS (vida > 0): el moribundo nunca salia y no habia tp ni cinematica
        for (EnderDragon d : end.getEntities(net.minecraft.world.entity.EntityType.ENDER_DRAGON, e -> !e.isRemoved())) {
            if (d.dragonDeathTime <= 0) { SENT.remove(d.getId()); continue; }
            // DPB mod 1.0.29: el dragon sigue en el aire (muerte retenida en 140, sin experiencia vanilla) hasta que se desploma en el
            // agujero negro (COLLAPSE); entonces acaba de morir / ejecutor: servidor / forzar: matar al dragon
            if (cineStart >= 0) {
                long a = end.getGameTime() - cineStart;
                if (a < COLLAPSE) { if (d.dragonDeathTime > 140) d.dragonDeathTime = 140; }
                else if (a < COLLAPSE + 10 && d.dragonDeathTime < 199) d.dragonDeathTime = 199;
                else if (a >= COLLAPSE + 10) cineStart = -1;
            }
            if (!SENT.add(d.getId())) continue;
            cineStart = end.getGameTime();
            // DPB mod 1.0.27: el paquete lleva la tirada de las torres (count = clave de los pilares, -1 sin torres; color = orden)
            boolean mirror = d.getTags().contains("trueEnding_mirrordragon");
            int seed = end.random.nextInt(), key = mirror ? -1 : (int) dpb.island.Pillars.keyFor(end.getSeed());
            PacketDistributor.sendToPlayersInDimension(end, new VfxPayload(VfxPayload.DEATHCINE, d.getId(), d.getX(), d.getY() + 2.5, d.getZ(),
                    0, 0, 0, seed, 0, 0, key, 0));   // 1.0.18: antes que el tp: la camara ya esta junto al dragon en el primer frame
            spread(end);
            // DPB mod 1.0.27: al empezar la camara de muerte la isla vuelve entera (sin grietas ni Dragon Blood) y las torres
            // revientan una a una segun el guion (TOWER_AT) / ejecutor: servidor / forzar: matar al dragon (/dpb skip roar y golpearlo)
            if (!mirror) {
                dpb.island.Garden.startFast(end);
                dpb.island.Pillars.wreckPlan(end, seed, TOWER_AT, TOWER_KIND);
            }
            groundAt = end.getGameTime() + END - 2;   // 1.0.27: con la pantalla ya blanca, al suelo mirando al cielo
            holdUntil = end.getGameTime() + END + 120;   // quietos hasta que se va casi todo el blanco
            guardUntil = holdUntil + 1200;   // 1.0.6: y 60 s mas sin poder caer al portal
            rainAt = end.getGameTime() + END + 100;   // ya estan en el suelo
            rainLeft = ORBS;
        }
    }

    /** DPB mod 1.0.28: esta en curso la camara de muerte (hasta que todos pasan al suelo) / ejecutor: servidor (CineSkip) / forzar: matar al dragon */
    public static boolean dying(ServerLevel end) { return groundAt >= 0 && end.getGameTime() < groundAt; }

    /**
     * DPB mod 1.0.28: se salta la camara de muerte: el dragon acaba de morir ya, las torres que falten revientan seguidas, los
     * jugadores pasan al suelo y la lluvia de experiencia empieza enseguida / ejecutor: servidor (CineSkip) / forzar: mantener los
     * dos clics durante la muerte
     */
    static void skip(ServerLevel end) {
        long now = end.getGameTime();
        cineStart = -1;
        for (EnderDragon d : end.getEntities(net.minecraft.world.entity.EntityType.ENDER_DRAGON, e -> !e.isRemoved()))
            if (d.dragonDeathTime > 0 && d.dragonDeathTime < 195) d.dragonDeathTime = 195;
        dpb.island.Pillars.wreckRush();
        groundAt = now + 1;
        holdUntil = now + 40;
        guardUntil = holdUntil + 1200;
        rainAt = now + 30;
    }

    /** 1.0.6: hasta cuando se protege la fuente (nadie entra al portal de salida justo al acabar). */
    private static long guardUntil = -1;

    /**
     * 1.0.6: tras la muerte, si un jugador se acerca a la fuente (radio 10) o cae hacia el portal, se le saca a 30 bloques
     * en su lado, sobre suelo firme. Asi nadie cae al portal (creditos) al acabar la pelea.
     */
    private static void guard(ServerLevel end) {
        if (guardUntil < 0) return;
        if (end.getGameTime() > guardUntil) { guardUntil = -1; return; }
        if (holdUntil >= 0) return;
        for (ServerPlayer p : end.players()) {
            if (p.isSpectator() || p.isCreative()) continue;
            if (p.getX() * p.getX() + p.getZ() * p.getZ() > 100) continue;
            double a = Math.atan2(p.getZ(), p.getX());
            if (p.getX() * p.getX() + p.getZ() * p.getZ() < 1) a = end.random.nextDouble() * Math.PI * 2;
            BlockPos at = safeSpot(end, a, 30);
            if (at == null) continue;
            p.fallDistance = 0;
            p.setDeltaMovement(0, 0, 0);
            p.teleportTo(end, at.getX() + 0.5, at.getY(), at.getZ() + 0.5, java.util.Set.of(), p.getYRot(), p.getXRot());
        }
    }

    /** 1.0.2i: 5 orbes por tick desde el cielo (y 150) repartidos por toda la isla (radio 75), hasta 500 niveles en total. */
    private static void rain(ServerLevel end) {
        if (rainLeft <= 0 || end.getGameTime() < rainAt) return;
        var r = end.random;
        for (int i = 0; i < 5 && rainLeft > 0; i++, rainLeft--) {
            double a = r.nextDouble() * Math.PI * 2, d = Math.sqrt(r.nextDouble()) * 75;
            net.minecraft.world.entity.ExperienceOrb o = new net.minecraft.world.entity.ExperienceOrb(end, Math.cos(a) * d, 150 + r.nextDouble() * 20, Math.sin(a) * d, XP_500 / ORBS);
            o.setDeltaMovement(0, -0.3, 0);
            end.addFreshEntity(o);
        }
    }

    /** 1.0.2h: reparte a los jugadores (no espectadores) en un anillo de 25 bloques alrededor de (0, 0), en el suelo. */
    private static void spread(ServerLevel end) {
        List<ServerPlayer> ps = end.players().stream().filter(p -> !p.isSpectator()).toList();
        int n = ps.size();
        if (n == 0) return;
        double base = Math.atan2(ps.get(0).getZ(), ps.get(0).getX());   // el primero se queda de su lado; el resto repartido
        for (int i = 0; i < n; i++) {
            ServerPlayer p = ps.get(i);
            double a = base + i * Math.PI * 2 / n;
            double x = Math.cos(a) * RING, z = Math.sin(a) * RING;
            int y = end.getHeight(Heightmap.Types.MOTION_BLOCKING_NO_LEAVES, (int) Math.floor(x), (int) Math.floor(z));
            if (y <= end.getMinBuildHeight() + 1) y = 70;
            float yaw = (float) Math.toDegrees(Math.atan2(-x, z)) + 180f;
            p.fallDistance = 0;
            p.setDeltaMovement(0, 0, 0);
            p.teleportTo(end, x, y + 0.1, z, java.util.Set.of(), yaw, 0f);
            SPOTS.put(p.getUUID(), new net.minecraft.world.phys.Vec3(x, y + 0.1, z));
        }
    }

    private static long groundAt = -1;

    /**
     * DPB mod 1.0.18: con la pantalla en blanco cada jugador pasa a un sitio firme a 40 bloques de la fuente, tumbado mirando
     * al cielo; ahi se queda hasta que se va el blanco (hold) / ejecutor: servidor / forzar: matar al dragon
     */
    private static void toGround(ServerLevel end) {
        for (ServerPlayer p : end.players()) {
            if (p.isSpectator()) continue;
            double a = Math.atan2(p.getZ(), p.getX());
            if (p.getX() * p.getX() + p.getZ() * p.getZ() < 1) a = end.random.nextDouble() * Math.PI * 2;
            BlockPos at = safeSpot(end, a, 40);
            if (at == null) continue;
            float yaw = (float) Math.toDegrees(Math.atan2(at.getX(), -at.getZ()));
            p.fallDistance = 0;
            p.setDeltaMovement(0, 0, 0);
            p.teleportTo(end, at.getX() + 0.5, at.getY(), at.getZ() + 0.5, java.util.Set.of(), yaw, -88f);
            SPOTS.put(p.getUUID(), new net.minecraft.world.phys.Vec3(at.getX() + 0.5, at.getY(), at.getZ() + 0.5));
        }
    }

    /** 1.0.5: primer sitio con suelo firme y 2 de aire encima a "r" bloques del centro, probando angulos alrededor de "a". */
    public static BlockPos safeSpot(ServerLevel end, double a, double r) {
        for (int k = 0; k < 24; k++) {
            double aa = a + (k % 2 == 0 ? 1 : -1) * (k / 2) * Math.PI / 12;
            int x = (int) Math.floor(Math.cos(aa) * r), z = (int) Math.floor(Math.sin(aa) * r);
            int y = end.getHeight(Heightmap.Types.MOTION_BLOCKING_NO_LEAVES, x, z);
            if (y <= end.getMinBuildHeight() + 1 || y > 120) continue;
            BlockPos fl = new BlockPos(x, y - 1, z);
            var st = end.getBlockState(fl);
            if (!st.isSolidRender(end, fl) || st.is(dpb.block.DpbBlocks.DRAGON_BLOOD.get())) continue;
            return new BlockPos(x, y, z);
        }
        return null;
    }

    /**
     * 1.0.3: mientras dura la muerte cada jugador queda clavado en su sitio del anillo de 25 bloques (si se mueve, cae o le
     * empujan, vuelve al instante; puede mirar alrededor); asi al irse la pantalla blanca nadie esta cerca del portal.
     * Un jugador que llegue tarde se pone en el anillo por su lado.
     */
    private static void hold(ServerLevel end) {
        if (holdUntil < 0) return;
        if (groundAt >= 0 && end.getGameTime() >= groundAt) { groundAt = -1; toGround(end); }
        if (end.getGameTime() > holdUntil) { holdUntil = -1; SPOTS.clear(); return; }   // 1.0.18: ya estan en su sitio del suelo
        for (ServerPlayer p : end.players()) {
            if (p.isSpectator()) continue;
            net.minecraft.world.phys.Vec3 at = SPOTS.get(p.getUUID());
            if (at == null) {
                double a = Math.atan2(p.getZ(), p.getX());
                double x = Math.cos(a) * RING, z = Math.sin(a) * RING;
                int y = end.getHeight(Heightmap.Types.MOTION_BLOCKING_NO_LEAVES, (int) Math.floor(x), (int) Math.floor(z));
                if (y <= end.getMinBuildHeight() + 1) y = 70;
                at = new net.minecraft.world.phys.Vec3(x, y + 0.1, z);
                SPOTS.put(p.getUUID(), at);
            }
            p.fallDistance = 0;
            p.setDeltaMovement(0, 0, 0);
            if (p.position().distanceToSqr(at) > 0.0025) p.teleportTo(end, at.x, at.y, at.z, java.util.Set.of(), p.getYRot(), p.getXRot());
        }
    }
}
