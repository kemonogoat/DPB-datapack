package dpb.vfx.client;

import net.minecraft.client.Minecraft;
import net.minecraft.client.gui.GuiGraphics;
import net.minecraft.util.Mth;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.phys.Vec3;
import net.neoforged.bus.api.EventPriority;
import net.neoforged.neoforge.client.event.ClientTickEvent;
import net.neoforged.neoforge.client.event.RenderGuiEvent;
import net.neoforged.neoforge.client.event.ViewportEvent;
import net.neoforged.neoforge.common.NeoForge;

import java.util.ArrayList;
import java.util.List;

/**
 * Camara cinematografica (DPB 1.0): franjas negras, la vista enfoca a una entidad siguiendola con suavidad, despues pasa por
 * cada jugador cercano y vuelve poco a poco a la vista normal. Solo gira la camara: el jugador puede seguir moviendose.
 */
public final class Cinema {
    private static final int PAN = 34, RETURN = 26, BARS_IN = 12;
    private static int target = -1, focus, age, total;
    private static final List<Integer> players = new ArrayList<>();
    private static float yaw, pitch;
    private static boolean primed;

    private Cinema() {}

    public static void init() {
        NeoForge.EVENT_BUS.addListener(EventPriority.HIGH, Cinema::onCamera);
        NeoForge.EVENT_BUS.addListener(Cinema::onTick);
        NeoForge.EVENT_BUS.addListener(Cinema::onGui);
    }

    static void start(int ent, int ticks) {
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null || mc.player == null) return;
        target = ent;
        focus = Math.max(20, ticks);
        age = 0;
        players.clear();
        Entity t = mc.level.getEntity(ent);
        for (Player p : mc.level.players()) {
            if (p == mc.player || p.isSpectator() || (t != null && p.distanceTo(t) > 200)) continue;
            if (players.size() < 6) players.add(p.getId());
        }
        total = focus + players.size() * PAN + RETURN;
        primed = false;
    }

    private static boolean active() {
        return target >= 0 && age < total;
    }

    private static void onTick(ClientTickEvent.Post e) {
        Minecraft mc = Minecraft.getInstance();
        if (target < 0) return;
        if (mc.level == null || mc.player == null || ++age >= total) target = -1;
    }

    private static Vec3 look(Entity e, float pt) {
        return e.getPosition(pt).add(0, e.getBbHeight() * 0.5, 0);
    }

    /** Lo que se quiere mirar en este momento (null = la vista del jugador). */
    private static Vec3 wanted(Minecraft mc, float t, float pt) {
        if (t < focus) {
            Entity e = mc.level.getEntity(target);
            return e != null ? look(e, pt) : null;
        }
        int i = (int) ((t - focus) / PAN);
        if (i < players.size()) {
            Entity e = mc.level.getEntity(players.get(i));
            return e != null ? look(e, pt).add(0, 0.3, 0) : null;
        }
        return null;
    }

    private static void onCamera(ViewportEvent.ComputeCameraAngles e) {
        if (!active()) return;
        Minecraft mc = Minecraft.getInstance();
        float pt = (float) e.getPartialTick(), t = age + pt;
        Vec3 eye = e.getCamera().getPosition();
        Vec3 w = wanted(mc, t, pt);
        float wantYaw = e.getYaw(), wantPitch = e.getPitch();
        if (w != null) {
            Vec3 d = w.subtract(eye);
            wantYaw = (float) (Mth.atan2(d.z, d.x) * Mth.RAD_TO_DEG) - 90f;
            wantPitch = (float) -(Mth.atan2(d.y, Math.sqrt(d.x * d.x + d.z * d.z)) * Mth.RAD_TO_DEG);
        }
        if (!primed) { yaw = e.getYaw(); pitch = e.getPitch(); primed = true; }
        // seguimiento suave: mas lento al entrar y al volver
        float k = w == null ? 0.07f : t < 20 ? 0.05f : 0.09f;
        yaw += Mth.wrapDegrees(wantYaw - yaw) * k;
        pitch += (wantPitch - pitch) * k;
        if (w == null && age >= total - 2) { yaw = e.getYaw(); pitch = e.getPitch(); }
        e.setYaw(yaw);
        e.setPitch(pitch);
    }

    /** Franjas negras arriba y abajo que entran y salen. */
    private static void onGui(RenderGuiEvent.Post e) {
        if (!active()) return;
        float t = age + e.getPartialTick().getGameTimeDeltaPartialTick(false);
        float f = Math.min(1f, Math.min(t / BARS_IN, (total - t) / BARS_IN));
        if (f <= 0) return;
        GuiGraphics g = e.getGuiGraphics();
        int w = g.guiWidth(), h = g.guiHeight(), bar = (int) (h * 0.11f * f);
        g.fill(0, 0, w, bar, 0xFF000000);
        g.fill(0, h - bar, w, h, 0xFF000000);
    }
}
