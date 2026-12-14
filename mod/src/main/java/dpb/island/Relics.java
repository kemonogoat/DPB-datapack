package dpb.island;

import dpb.core.Scores;
import dpb.vfx.Orbs;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.sounds.SoundEvents;
import net.minecraft.sounds.SoundSource;
import net.minecraft.world.entity.Display;
import net.minecraft.world.phys.AABB;

/**
 * DPB mod 1.0.42: reliquias de la raid (item_display dke.rbr: fragmento de eco del warden dke.rbrw y estrella del wither dke.rbrt,
 * las crea raid/bs_relic). Antes subian con raid/bs_rtick, que solo corria dentro del tick de la raid o de la etapa 2 de Set of
 * Fools (a veces se quedaban quietas); ahora suben aqui cada tick: 30 bloques en 160 ticks (frenando) y luego flotan. Cada 40
 * ticks les manda el aura (vfx.Orbs): fragmento = BUBBLE cian (orbe 6 de "orb recurso"), estrella = VORTEX morado (orbe 13 de
 * "orb recurso 2"). Las que ya usa la intro de Chaos Prison (dke.p1orb) no se mueven, pero siguen con aura.
 * Ejecutor: servidor (DragonPrimeBattle, tick del End). Forzar: execute at @p summon marker run function dke:raid/bs_relic {it:"minecraft:echo_shard",c:4235519,s:3.5,k:"w"}
 */
public final class Relics {
    private Relics() {}

    private static final int RISE = 160;
    private static final double HIGH = 30;
    private static final AABB AREA = new AABB(-400, -64, -400, 400, 600, 400);

    public static void tick(ServerLevel end) {
        long now = end.getGameTime();
        for (Display.ItemDisplay d : end.getEntitiesOfClass(Display.ItemDisplay.class, AREA, e -> e.getTags().contains("dke.rbr"))) {
            boolean shard = d.getTags().contains("dke.rbrw");
            if ((now + d.getId()) % 40 == 0)
                Orbs.send(end, "relic" + d.getId(), d, d.position(), shard ? Orbs.BUBBLE : Orbs.VORTEX, shard ? 0x29DFFF : 0xA040FF, shard ? 1.3f : 1.6f, 60, 1);
            if (d.getTags().contains("dke.p1orb")) continue;
            int t = Scores.get(d, "dke.rpt", 0);
            if (t > RISE + 1) {
                if (t < 100000) Scores.set(d, "dke.rpt", t + 1);
                continue;
            }
            Scores.set(d, "dke.rpt", t + 1);
            if (t >= RISE) {
                end.playSound(null, d.getX(), d.getY(), d.getZ(), SoundEvents.AMETHYST_BLOCK_RESONATE, SoundSource.HOSTILE, 4, 1.6f);
                continue;
            }
            float q0 = t / (float) RISE, q1 = (t + 1) / (float) RISE;
            double dy = HIGH * ((1 - (1 - q1) * (1 - q1)) - (1 - (1 - q0) * (1 - q0)));   // sube frenando
            d.setPos(d.getX(), d.getY() + dy, d.getZ());
        }
    }
}
