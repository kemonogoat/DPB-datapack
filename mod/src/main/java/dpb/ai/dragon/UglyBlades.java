package dpb.ai.dragon;

import net.minecraft.commands.CommandSourceStack;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.world.entity.Display;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.entity.boss.enderdragon.EnderDragon;
import net.minecraft.world.phys.AABB;
import net.minecraft.world.phys.Vec3;

import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.UUID;

/**
 * DPB mod 1.0.32: vuelo curvo de las 2 espadas de UGLY IMPACT. Salen de los lados del dragon (dke.ui.mark), cada una hace un
 * arco hacia fuera por su lado (curva de Bezier cuadratica) y se cierran sobre el punto de impacto, donde chocan a la vez en t=50.
 * Las espadas siguen siendo los item_display dke.ui.swr / dke.ui.swl de ui/wait (giro y dano en ui/sw_tick).
 * Ejecutor: /dpbhook uiblades como el marcador dke.ui.c (en su posicion y con su giro). Forzar: /dpb attack ugly_impact
 */
public final class UglyBlades {
    private UglyBlades() {}

    /** Ticks de vuelo: de t=0 (ui/wait) a t=50 (choque, ui/collide). */
    private static final int DUR = 50;

    private static final class Flight { UUID id; Vec3 a, c, b; int age; }
    private static final List<Flight> LIST = new ArrayList<>();

    // DPB mod 1.0.32: registra el vuelo de las espadas y las pone junto al dragon / ejecutor: marcador dke.ui.c (ui/wait) /
    // forzar: /dpb attack ugly_impact
    public static int launch(CommandSourceStack src) {
        ServerLevel lv = src.getLevel();
        Vec3 hit = src.getPosition();
        double yaw = Math.toRadians(src.getRotation().y);
        Vec3 left = new Vec3(Math.cos(yaw), 0, Math.sin(yaw));   // ^1 ^ ^ (izquierda local)
        AABB box = new AABB(hit, hit).inflate(400);
        Vec3 from = lv.getEntitiesOfClass(EnderDragon.class, box, d -> d.getTags().contains("dke.ui.mark")).stream()
                .min(Comparator.comparingDouble(d -> d.distanceToSqr(hit))).map(d -> d.position().add(0, 2, 0))
                .orElse(hit.add(0, 28, 0));
        int n = 0;
        for (Display.ItemDisplay e : lv.getEntitiesOfClass(Display.ItemDisplay.class, box, d -> d.getTags().contains("dke.ui.sw"))) {
            double s = e.getTags().contains("dke.ui.swr") ? 1 : -1;
            Flight f = new Flight();
            f.id = e.getUUID();
            f.a = from.add(left.scale(s * 3));
            f.b = hit.add(left.scale(s * 1.8)).add(0, 3.9, 0);
            double dist = f.a.distanceTo(f.b);
            f.c = f.a.add(f.b).scale(0.5).add(left.scale(s * (14 + 0.3 * dist))).add(0, 6, 0);
            LIST.removeIf(o -> o.id.equals(f.id));
            LIST.add(f);
            e.teleportTo(f.a.x, f.a.y, f.a.z);
            n++;
        }
        return n;
    }

    // DPB mod 1.0.32: mueve cada espada por su curva (lenta al salir, rapida al llegar); si la espada ya no existe, se olvida /
    // ejecutor: servidor (DragonPrimeBattle.onServerTick) / forzar: /dpb attack ugly_impact
    public static void tick(ServerLevel end) {
        if (LIST.isEmpty()) return;
        LIST.removeIf(f -> {
            Entity e = end.getEntity(f.id);
            if (e == null || e.isRemoved() || f.age >= DUR) return true;
            f.age++;
            double u = Math.min(1, (double) f.age / DUR);
            u = u * u * (1.6 - 0.6 * u);   // aceleracion hacia el choque
            double v = 1 - u;
            Vec3 p = f.a.scale(v * v).add(f.c.scale(2 * u * v)).add(f.b.scale(u * u));
            e.teleportTo(p.x, p.y, p.z);
            return false;
        });
    }
}
