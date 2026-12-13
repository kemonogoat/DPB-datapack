package dpb.island;

import dpb.core.Scores;
import dpb.vfx.VfxPayload;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.sounds.SoundEvents;
import net.minecraft.sounds.SoundSource;
import net.minecraft.world.entity.EntityType;
import net.minecraft.world.entity.LivingEntity;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.level.Level;
import net.minecraft.world.level.levelgen.Heightmap;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.network.PacketDistributor;

/**
 * DPB mod 1.0.34: orbe del jefe de las oleadas 5 (warden) y 7 (wither). Al empezar la oleada el cofre deja caer un punto del
 * color del jefe encima del pincho central; el alma de cada mob de la raid que muere vuela hasta el y lo hace mas grande y
 * brillante; muerta toda la oleada, raid/bs_sum lo hace estallar y suelta al jefe. Lo dibuja vfx.client.BossOrbFx
 * (VfxPayload.RAIDFX, count 4; life = modo: 0 fuera, 1 caida, 2 estado, 3 alma, 4 a punto de estallar).
 * DPB mod 1.0.42: en el modo 4 x2/y2/z2 = punto del suelo al que baja desde el pincho (land); alli estalla y sale el jefe.
 * Ejecutor: servidor (RaidChest.tick y LivingDeathEvent). Forzar: /dpb skip wave hasta la 5 o la 7.
 */
public final class BossOrb {
    private BossOrb() {}

    private static final int[] COLOR = {0, 0x1FC8C0, 0xB8A8FF};
    private static int kind, total, killed, age;
    private static Vec3 at = Vec3.ZERO, land = Vec3.ZERO;

    // DPB mod 1.0.34: cada tick de la raid: empieza al comenzar la oleada 5/7, manda el estado cada 10 ticks y se apaga
    // cuando el jefe ya esta invocado o se corta la raid / ejecutor: servidor (RaidChest.tick) / forzar: /dpb skip wave
    static void tick(ServerLevel end, Vec3 chest, boolean raid) {
        int rbs = raid ? Scores.get(end.getServer(), "$rbs", "dke.raid", 0) : 0;
        int rt = Scores.get(end.getServer(), "$rt", "dke.raid", 0);
        if (kind != 0 && rbs != kind) { send(end, 0, Vec3.ZERO, 0); kind = 0; return; }
        if (kind == 0) {
            if (rbs <= 0 || rt != -1) return;
            kind = rbs; killed = 0; age = 0;
            total = Math.max(1, Scores.get(end.getServer(), "$rq", "dke.raid", 0) + Scores.get(end.getServer(), "$ra", "dke.raid", 0));
            int h = end.getHeight(Heightmap.Types.MOTION_BLOCKING_NO_LEAVES, 0, 0);
            at = new Vec3(0.5, h + (kind == 1 ? 1.2 : 2.5), 0.5);
            send(end, 1, chest, 0);
            end.playSound(null, chest.x, chest.y, chest.z, SoundEvents.ENDER_EYE_LAUNCH, SoundSource.HOSTILE, 3, 0.6f);
        }
        age++;
        int rbt = Scores.get(end.getServer(), "$rbt", "dke.raid", 0);
        if (rbt == 1) { land(end); send(end, 4, land, 30); }
        else if (age % 10 == 0) send(end, 2, Vec3.ZERO, 0);
    }

    // DPB mod 1.0.42: punto del suelo donde cae el orbe (10 bloques del pincho, hacia el jugador mas cercano) y marcador dke.rbland
    // para raid/bs_sum (explosion y jefe alli) / ejecutor: servidor (tick, $rbt 1) / forzar: /dpb skip wave hasta la 5 o la 7 y matar la oleada
    private static void land(ServerLevel end) {
        Player p = end.getNearestPlayer(0.5, at.y, 0.5, 200, false);
        Vec3 d = p == null ? new Vec3(1, 0, 0) : new Vec3(p.getX(), 0, p.getZ());
        d = d.lengthSqr() < 1 ? new Vec3(1, 0, 0) : d.normalize();
        double x = 0.5 + d.x * 10, z = 0.5 + d.z * 10;
        land = new Vec3(x, end.getHeight(Heightmap.Types.MOTION_BLOCKING_NO_LEAVES, (int) Math.floor(x), (int) Math.floor(z)), z);
        end.getEntitiesOfClass(net.minecraft.world.entity.Marker.class, new net.minecraft.world.phys.AABB(-200, -64, -200, 200, 400, 200),
                m -> m.getTags().contains("dke.rbland")).forEach(net.minecraft.world.entity.Entity::discard);
        var m = EntityType.MARKER.create(end);
        if (m == null) return;
        m.setPos(land);
        m.addTag("dke.rbland");
        end.addFreshEntity(m);
    }

    // DPB mod 1.0.34: un mob de la raid (dke.raider) muere: su alma vuela al orbe / ejecutor: servidor (LivingDeathEvent) / forzar: matar un mob en la oleada 5 o 7
    public static void onDeath(LivingEntity e) {
        if (kind == 0 || !(e.level() instanceof ServerLevel l) || l.dimension() != Level.END || !e.getTags().contains("dke.raider")) return;
        killed++;
        send(l, 3, e.position().add(0, e.getBbHeight() * 0.6, 0), 0);
        l.playSound(null, e.getX(), e.getY(), e.getZ(), SoundEvents.SOUL_ESCAPE.value(), SoundSource.HOSTILE, 2, 0.8f + l.random.nextFloat() * 0.4f);
    }

    private static void send(ServerLevel end, int mode, Vec3 from, int life2) {
        float fill = Math.min(1f, killed / (float) Math.max(total, 1));
        PacketDistributor.sendToPlayersInDimension(end, new VfxPayload(VfxPayload.RAIDFX, 0, at.x, at.y, at.z,
                from.x, from.y, from.z, COLOR[Math.min(kind, 2)], fill, mode, 4, 0, life2, ""));
    }
}
