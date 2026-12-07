package dpb.ai.blaze;

import net.minecraft.nbt.CompoundTag;
import net.minecraft.util.Mth;
import net.minecraft.util.RandomSource;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.entity.Marker;
import net.minecraft.world.entity.Mob;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.phys.Vec3;

import java.util.List;

/**
 * Vuelo con inercia: velocidad propia + aceleracion limitada hacia un objetivo (steering "seek/arrive").
 * Atraviesa bloques (setPos directo, como el tp de antes). Estado en getPersistentData().dpbai.
 * Modos: roam (vaga alrededor del jugador dke.cb.tgt dentro de la caja), hover (frena y flota),
 * goto (va a un punto a una velocidad), orbit (circulo horizontal alrededor de un centro), off (no toca nada).
 */
public final class BlazeFlight {
    /** Tag del jefe blaze que mueve esta IA (Chimera Blaze). */
    public static final String TAG_BOSS = "dke.cb.boss";
    static final double BASE_SPEED = 0.35;   // bloques/tick con mult 1 (igual que el rebote viejo)
    static final float TURN = 14f;           // grados/tick de giro de la cabeza/cuerpo

    private BlazeFlight() {}

    public static CompoundTag state(Entity e) {
        CompoundTag p = e.getPersistentData();
        if (!p.contains("dpbai")) {
            CompoundTag t = new CompoundTag();
            t.putString("mode", "roam");
            t.putDouble("mult", 1.0);
            t.putDouble("x1", -70); t.putDouble("y1", 60); t.putDouble("z1", -70);
            t.putDouble("x2", 70);  t.putDouble("y2", 110); t.putDouble("z2", 70);
            p.put("dpbai", t);
        }
        return p.getCompound("dpbai");
    }

    public static void tick(Mob b) {
        CompoundTag s = state(b);
        String mode = s.getString("mode");
        if (mode.equals("off")) return;

        Vec3 pos = b.position();
        Vec3 v = new Vec3(s.getDouble("vx"), s.getDouble("vy"), s.getDouble("vz"));
        Vec3 goal;
        double max;
        boolean bob = true;

        switch (mode) {
            case "goto" -> {
                goal = new Vec3(s.getDouble("gx"), s.getDouble("gy"), s.getDouble("gz"));
                max = s.getDouble("gs");
                bob = false;
            }
            case "orbit" -> {
                double cx = s.getDouble("ocx"), cz = s.getDouble("ocz"), r = s.getDouble("or"), w = s.getDouble("ow");
                if (!s.contains("oa")) s.putDouble("oa", Math.toDegrees(Math.atan2(pos.z - cz, pos.x - cx)));
                double a = s.getDouble("oa") + w;
                s.putDouble("oa", a);
                double ar = Math.toRadians(a);
                goal = new Vec3(cx + Math.cos(ar) * r, s.getDouble("ocy"), cz + Math.sin(ar) * r);
                max = Math.max(0.12, Math.abs(Math.toRadians(w)) * r * 1.6);
            }
            case "hover" -> {
                goal = new Vec3(s.getDouble("hx"), s.getDouble("hy"), s.getDouble("hz"));
                max = 0.12;
            }
            default -> {
                max = BASE_SPEED * s.getDouble("mult");
                goal = roamGoal(b, s, pos);
            }
        }

        // arrive: frena al acercarse; aceleracion proporcional a la velocidad maxima
        Vec3 to = goal.subtract(pos);
        double d = to.length();
        double slowR = Math.max(3.0, max * 14.0);
        double want = d < 1.0E-4 ? 0 : max * Math.min(1.0, d / slowR);
        Vec3 desired = d < 1.0E-4 ? Vec3.ZERO : to.scale(want / d);
        Vec3 steer = desired.subtract(v);
        double acc = Math.max(0.006, max * 0.07);
        if (steer.length() > acc) steer = steer.normalize().scale(acc);
        v = v.add(steer);

        double bobY = bob ? Math.sin(b.tickCount * 0.12) * 0.025 : 0;
        b.setPos(pos.x + v.x, pos.y + v.y + bobY, pos.z + v.z);
        b.setDeltaMovement(Vec3.ZERO);
        b.fallDistance = 0;

        s.putDouble("vx", v.x); s.putDouble("vy", v.y); s.putDouble("vz", v.z);
        look(b, v);
    }

    /** Punto de paso del modo roam: alrededor del jugador objetivo (14-28 bloques, 8-20 encima), dentro de la caja. */
    private static Vec3 roamGoal(Mob b, CompoundTag s, Vec3 pos) {
        int wt = s.getInt("wt") - 1;
        Vec3 w = new Vec3(s.getDouble("wx"), s.getDouble("wy"), s.getDouble("wz"));
        if (!s.getBoolean("wok") || wt <= 0 || w.distanceTo(pos) < 3.0) {
            RandomSource r = b.getRandom();
            Player p = target(b);
            double x, y, z;
            if (p != null) {
                double a = r.nextDouble() * Math.PI * 2, rad = 14 + r.nextDouble() * 14;
                x = p.getX() + Math.cos(a) * rad;
                z = p.getZ() + Math.sin(a) * rad;
                y = p.getY() + 8 + r.nextDouble() * 12;
            } else {
                x = Mth.lerp(r.nextDouble(), s.getDouble("x1"), s.getDouble("x2"));
                y = Mth.lerp(r.nextDouble(), s.getDouble("y1"), s.getDouble("y2"));
                z = Mth.lerp(r.nextDouble(), s.getDouble("z1"), s.getDouble("z2"));
            }
            w = new Vec3(Mth.clamp(x, s.getDouble("x1"), s.getDouble("x2")),
                         Mth.clamp(y, s.getDouble("y1"), s.getDouble("y2")),
                         Mth.clamp(z, s.getDouble("z1"), s.getDouble("z2")));
            s.putDouble("wx", w.x); s.putDouble("wy", w.y); s.putDouble("wz", w.z);
            s.putBoolean("wok", true);
            wt = 60 + r.nextInt(80);
        }
        s.putInt("wt", wt);
        return w;
    }

    static Player target(Mob b) {
        for (Player p : b.level().players())
            if (p.isAlive() && !p.isSpectator() && p.getTags().contains("dke.cb.tgt")) return p;
        return null;
    }

    /** Mira al marcador dke.cb.lk (ataque bloqueado), si no al jugador objetivo, si no hacia donde vuela. */
    private static void look(Mob b, Vec3 v) {
        Vec3 eye = b.getEyePosition();
        Vec3 at = null;
        List<Marker> lk = b.level().getEntitiesOfClass(Marker.class, b.getBoundingBox().inflate(160),
                m -> m.getTags().contains("dke.cb.lk"));
        if (!lk.isEmpty()) at = lk.get(0).position();
        else {
            Player p = target(b);
            if (p != null) at = p.getEyePosition();
        }
        Vec3 dir = at != null ? at.subtract(eye) : v;
        if (dir.horizontalDistanceSqr() < 1.0E-6) return;
        float yaw = (float) (Mth.atan2(dir.z, dir.x) * Mth.RAD_TO_DEG) - 90f;
        float pitch = (float) -(Mth.atan2(dir.y, Math.sqrt(dir.horizontalDistanceSqr())) * Mth.RAD_TO_DEG);
        float ny = Mth.approachDegrees(b.getYRot(), yaw, TURN);
        b.setYRot(ny);
        b.setYHeadRot(ny);
        b.setYBodyRot(ny);
        b.setXRot(Mth.approachDegrees(b.getXRot(), pitch, TURN));
    }
}
