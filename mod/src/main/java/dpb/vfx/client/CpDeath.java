package dpb.vfx.client;

import dpb.vfx.VfxPayload;
import net.minecraft.client.Minecraft;
import net.minecraft.core.particles.ParticleTypes;
import net.minecraft.world.entity.boss.enderdragon.EnderDragon;
import net.neoforged.neoforge.client.event.ClientTickEvent;

/**
 * DPB mod 1.0.44: muerte vanilla del dragon de Chaos Prison antes de que caiga el huevo (punto 21). El servidor (compat/egg_drop) manda
 * CPDEATH con el dragon; aqui se pone su dragonDeathTime 1..200 cada tick (DragonSkins dibuja la disolucion y los rayos vanilla) y, en
 * 180-200, las explosiones vanilla. El dragon del servidor sigue vivo (sube 0,1 por tick en compat/seq_dragon_hold). DeathCine no
 * arranca con esta muerte (active). Ejecutor: cliente. Forzar: /execute as @e[type=ender_dragon,limit=1] run dpbhook cpdeath start.
 */
public final class CpDeath {
    private CpDeath() {}

    public static final int END = 200;
    private static int ent = -1, age;

    static void init() { ClientHub.tick(CpDeath::onTick); }

    // DPB mod 1.0.44: empieza (count 1, ent = dragon) o corta (count 0) la muerte / ejecutor: cliente (ClientVfx.onPayloads)
    static void handle(VfxPayload p) {
        Minecraft mc = Minecraft.getInstance();
        if (ent >= 0 && mc.level != null && mc.level.getEntity(ent) instanceof EnderDragon d) d.dragonDeathTime = 0;
        ent = p.count() == 1 ? p.ent() : -1;
        age = 0;
    }

    /** true = este dragon esta en la muerte de Chaos Prison (rayos en DragonSkins; DeathCine no se dispara). */
    public static boolean active(EnderDragon d) { return ent >= 0 && d.getId() == ent; }

    private static void onTick(ClientTickEvent.Post e) {
        if (ent < 0) return;
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) { ent = -1; return; }
        if (mc.isPaused()) return;
        if (!(mc.level.getEntity(ent) instanceof EnderDragon d)) { if (++age > 40) ent = -1; return; }
        age++;
        if (age > END) { d.dragonDeathTime = 0; ent = -1; return; }
        d.dragonDeathTime = age;
        if (age >= 180) {
            var r = d.getRandom();
            mc.level.addParticle(ParticleTypes.EXPLOSION_EMITTER, d.getX() + (r.nextFloat() - 0.5f) * 8, d.getY() + 2 + (r.nextFloat() - 0.5f) * 4,
                    d.getZ() + (r.nextFloat() - 0.5f) * 8, 0, 0, 0);
        }
    }
}
