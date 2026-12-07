package dpb.vfx.client;

import net.minecraft.client.Minecraft;
import net.minecraft.core.particles.ParticleTypes;

import java.lang.invoke.MethodHandle;
import java.lang.invoke.MethodHandles;
import java.lang.invoke.MethodType;

/**
 * DPB mod 1.0.2h: explosiones del mod Explosive Enhancement (MIT) si esta instalado (su API publica ExplosiveApi, por
 * reflexion: no hace falta para compilar ni para jugar). Sin el mod, explosion vanilla grande.
 */
public final class ExplosiveCompat {
    private static MethodHandle api;
    private static boolean tried;

    private ExplosiveCompat() {}

    /** 1.0.2h: explosion de potencia "power" (4 = TNT) en el cliente, visible desde lejos. */
    public static void boom(double x, double y, double z, float power) {
        var lv = Minecraft.getInstance().level;
        if (lv == null) return;
        MethodHandle h = handle();
        if (h != null) {
            try {
                Class<?> t = Class.forName("com.euphony.explosive_enhancement.api.ExplosionParticleType");
                Object normal = t.getField("NORMAL").get(null);
                h.invoke((net.minecraft.world.level.Level) lv, x, y, z, power, normal, false, true);
                return;
            } catch (Throwable ignored) {
                api = null;
            }
        }
        lv.addAlwaysVisibleParticle(ParticleTypes.EXPLOSION_EMITTER, true, x, y, z, 0, 0, 0);
    }

    private static MethodHandle handle() {
        if (tried) return api;
        tried = true;
        try {
            Class<?> c = Class.forName("com.euphony.explosive_enhancement.api.ExplosiveApi");
            Class<?> t = Class.forName("com.euphony.explosive_enhancement.api.ExplosionParticleType");
            api = MethodHandles.publicLookup().findStatic(c, "spawnParticles", MethodType.methodType(void.class,
                    net.minecraft.world.level.Level.class, double.class, double.class, double.class, float.class, t, boolean.class, boolean.class));
        } catch (Throwable e) {
            api = null;
        }
        return api;
    }
}
