package dpb.ai.dragon;

import net.minecraft.server.level.ServerLevel;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.util.Mth;
import net.minecraft.world.phys.Vec3;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.UUID;

/**
 * DPB mod 1.0.16: dano de las ondas de VIRTUE (/dpbvfx planewave). Anillo que se abre 1 bloque por tick en el plano donde se
 * dibuja el ojo (perpendicular al laser) y golpea una vez a cada jugador que cruza. Sustituye a los 270 marcadores de particulas
 * de p2/vwave_f*, con el mismo alcance (105 bloques), grosor (1.4) y tipo de dano.
 */
public final class PlaneWave {
    public static final int LIFE = 105;
    private static final double THICK = 1.4;

    private static final class W { Vec3 c, n; float dmg; int age; final Set<UUID> hit = new HashSet<>(); }
    private static final List<W> WAVES = new ArrayList<>();

    private PlaneWave() {}

    public static void start(Vec3 c, Vec3 normal, float dmg) {
        if (WAVES.size() >= 24 || normal.lengthSqr() < 1e-6) return;
        W w = new W();
        w.c = c; w.n = normal.normalize(); w.dmg = dmg;
        WAVES.add(w);
    }

    public static void tick(ServerLevel end) {
        if (WAVES.isEmpty()) return;
        var ds = DiveWave.source(end);
        for (var it = WAVES.iterator(); it.hasNext(); ) {
            W w = it.next();
            double r0 = w.age - 1.0, r1 = w.age + 1.4;
            for (ServerPlayer p : end.players()) {
                if (p.isSpectator() || p.isCreative() || w.hit.contains(p.getUUID())) continue;
                // punto del cuerpo (pies..cabeza) mas cercano al plano
                double df = p.position().subtract(w.c).dot(w.n), h = p.getBbHeight(), k = Math.abs(w.n.y) < 1e-4 ? 0.5 : Mth.clamp(-df / (w.n.y * h), 0, 1);
                Vec3 d = p.position().add(0, h * k, 0).subtract(w.c);
                double off = d.dot(w.n), r = d.subtract(w.n.scale(off)).length();
                if (Math.abs(off) > THICK || r < r0 - 0.4 || r > r1) continue;
                w.hit.add(p.getUUID());
                p.hurt(ds, w.dmg);
            }
            if (++w.age > LIFE) it.remove();
        }
    }

    public static void clear() { WAVES.clear(); }
}
