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
 * DPB mod 1.0.6: AGUJERO NEGRO (sustituye al tornado). Lo lleva el nucleo tornado_core del datapack: cada tick llama a
 * {@code /dpbhook blackhole} en su posicion con su edad (tornado_t): 1..40 se forma (aviso), 41..340 activo, despues se
 * cierra. El dibujo y la atraccion los hace el cliente (ClientVfx: disco de acrecion morado, particulas de portal que
 * vienen desde lejos, tiro cada vez mas fuerte cuanto mas cerca); aqui el servidor sincroniza el estado y, si un
 * jugador cruza el horizonte, lo manda a y 200 sobre el agujero y lo deja caer.
 */
public final class BlackHole {
    private BlackHole() {}

    /** Edad en la que empieza a atraer y tragar; total de ticks de vida (como tornado:core/tick). */
    public static final int WARN = 40, LIFE = 340;
    /** Radio del horizonte (traga) y altura del centro sobre el suelo. */
    public static final double HORIZON = 3.0, LIFT = 3.5;

    private static final Map<UUID, Long> IMMUNE = new HashMap<>();

    /** Un tick del agujero con centro en el suelo c (se eleva LIFT) y edad age. */
    public static void tick(ServerLevel lv, Vec3 ground, int age) {
        Vec3 c = ground.add(0, LIFT, 0);
        long now = lv.getGameTime();
        if (age == 1 || age % 10 == 0 || age == LIFE)
            PacketDistributor.sendToPlayersInDimension(lv, new VfxPayload(VfxPayload.BLACKHOLE, 0, c.x, c.y, c.z, 0, 0, 0,
                    0xB04CFF, 1f, LIFE, age, 0f));
        if (age == WARN + 1) {
            lv.playSound(null, c.x, c.y, c.z, SoundEvents.WARDEN_SONIC_BOOM, SoundSource.HOSTILE, 4f, 0.5f);
            lv.playSound(null, c.x, c.y, c.z, SoundEvents.END_PORTAL_SPAWN, SoundSource.HOSTILE, 3f, 0.6f);
        }
        if (age % 40 == 5 && age > WARN) lv.playSound(null, c.x, c.y, c.z, SoundEvents.BEACON_AMBIENT, SoundSource.HOSTILE, 4f, 0.5f);
        if (age <= WARN || age > LIFE) return;
        IMMUNE.values().removeIf(t -> t < now);
        for (ServerPlayer p : lv.players()) {
            if (p.isSpectator() || p.isCreative() || IMMUNE.containsKey(p.getUUID())) continue;
            Vec3 b = p.position().add(0, p.getBbHeight() * 0.5, 0);
            if (b.distanceTo(c) > HORIZON) continue;
            swallow(lv, p, c);
            IMMUNE.put(p.getUUID(), now + 60);
        }
    }

    /** Cruzo el horizonte: destello, sonido y a y 200 justo encima, sin velocidad (cae desde ahi). */
    private static void swallow(ServerLevel lv, ServerPlayer p, Vec3 c) {
        lv.playSound(null, p.getX(), p.getY(), p.getZ(), SoundEvents.ENDERMAN_TELEPORT, SoundSource.HOSTILE, 3f, 0.5f);
        lv.playSound(null, p.getX(), p.getY(), p.getZ(), SoundEvents.WARDEN_SONIC_BOOM, SoundSource.HOSTILE, 2f, 1.6f);
        PacketDistributor.sendToPlayersInDimension(lv, new VfxPayload(VfxPayload.FLASH, 0, c.x, c.y, c.z, 0, 0, 0, 0xFF4FD8, 9f, 10, 0, 0f));
        double a = lv.random.nextDouble() * Math.PI * 2;
        p.teleportTo(lv, c.x + Math.cos(a) * 4, 200, c.z + Math.sin(a) * 4, p.getYRot(), p.getXRot());
        p.setDeltaMovement(Vec3.ZERO);
        p.fallDistance = 0;
        p.hurtMarked = true;
        lv.playSound(null, p.getX(), 200, p.getZ(), SoundEvents.ENDERMAN_TELEPORT, SoundSource.HOSTILE, 2f, 0.7f);
    }
}
