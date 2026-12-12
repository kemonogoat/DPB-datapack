package dpb.vfx.client;

import dpb.vfx.SkipPayload;
import dpb.vfx.VfxPayload;
import net.minecraft.client.Minecraft;
import net.minecraft.client.gui.GuiGraphics;
import net.neoforged.neoforge.client.event.ClientTickEvent;
import net.neoforged.neoforge.client.event.RenderGuiEvent;
import net.neoforged.neoforge.network.PacketDistributor;
import org.lwjgl.glfw.GLFW;

/**
 * DPB mod 1.0.28: salto de cinematicas en el cliente. Mientras el servidor dice que hay una (VfxPayload.CINESKIP, count > 0) se
 * pinta abajo a la derecha un raton pequeno con los dos botones pulsados y "SKIP"; al mantener clic izquierdo + derecho 10 ticks
 * (la barra bajo el raton se llena) se manda SkipPayload; una camara de cine solo del cliente (Cinema) se corta aqui mismo. Con count -1 (ya saltada) se cortan camara y VFX de cine.
 * Ejecutor: cliente. Forzar: durante una cinematica (invocacion, intro de Chaos Prison, monologo, muerte), mantener los dos clics.
 */
final class CineSkip {
    private CineSkip() {}

    private static final int HOLD = 10;
    private static int state, hold, seen;
    private static boolean sent;

    // DPB mod 1.0.28: se apunta al repartidor del cliente / ejecutor: cliente (Intro.init) / forzar: -
    static void init() {
        ClientHub.tick(CineSkip::onTick);
        ClientHub.gui(CineSkip::onGui);
    }

    // DPB mod 1.0.28: estado que manda el servidor; -1 = se salto: corta camara y VFX de cine / ejecutor: cliente (ClientVfx.onPayloads)
    // / forzar: saltar una cinematica
    static void handle(VfxPayload p) {
        if (p.count() < 0) {
            Cinema.stopAll(); IntroFx.stopAll(); Intro.stopAll(); GlassCeiling.stopAll(); DeathCine.skip();
            state = 0; hold = 0;
            return;
        }
        state = p.count();
        seen = 0;
    }

    private static boolean both(Minecraft mc) {
        long w = mc.getWindow().getWindow();
        return GLFW.glfwGetMouseButton(w, GLFW.GLFW_MOUSE_BUTTON_LEFT) == GLFW.GLFW_PRESS && GLFW.glfwGetMouseButton(w, GLFW.GLFW_MOUSE_BUTTON_RIGHT) == GLFW.GLFW_PRESS;
    }

    private static void onTick(ClientTickEvent.Post e) {
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) state = 0;
        if (state > 0 && ++seen > 60) state = 0;   // el servidor lo repite cada segundo: sin aviso en 3 s ya no hay cinematica
        boolean local = state <= 0 && Cinema.any();   // camara de cine solo del cliente (p. ej. al empezar Chaos Prison): se corta aqui
        if (state <= 0 && !local) { hold = 0; sent = false; return; }
        if (mc.screen != null || mc.isPaused() || !both(mc)) { hold = 0; sent = false; return; }
        if (sent) return;
        if (++hold >= HOLD) {
            sent = true;
            if (local) Cinema.stopAll();
            else PacketDistributor.sendToServer(SkipPayload.INSTANCE);
        }
    }

    // DPB mod 1.0.28: raton con los dos botones pulsados y "SKIP" abajo a la derecha; la barra se llena al mantener / ejecutor:
    // cliente / forzar: durante una cinematica
    private static void onGui(RenderGuiEvent.Post e) {
        Minecraft mc = Minecraft.getInstance();
        if (state <= 0 && !Cinema.any() && !(sent && hold > 0)) return;
        GuiGraphics g = e.getGuiGraphics();
        float pt = e.getPartialTick().getGameTimeDeltaPartialTick(false);
        float k = Math.min(1f, (hold + (hold > 0 && !sent ? pt : 0)) / HOLD);
        int pulse = (int) (170 + 60 * Math.sin((mc.level == null ? 0 : mc.level.getGameTime() + pt) * 0.2));
        int W = g.guiWidth(), H = g.guiHeight(), mw = 11, mh = 16, x = W - 52, y = H - 30;
        int line = 0xFFFFFFFF, dim = 0x90000000, on = (pulse << 24) | 0xFFD23C;
        g.fill(x - 3, y - 3, W - 6, y + mh + 6, 0x60000000);
        // cuerpo del raton
        g.fill(x, y + 6, x + mw, y + mh, dim);
        g.fill(x, y + 6, x + 1, y + mh, line); g.fill(x + mw - 1, y + 6, x + mw, y + mh, line); g.fill(x, y + mh - 1, x + mw, y + mh, line);
        // botones izquierdo y derecho pulsados (en color), separados por la ruedecilla
        g.fill(x, y, x + 5, y + 6, on); g.fill(x + 6, y, x + mw, y + 6, on);
        g.fill(x, y, x + mw, y + 1, line); g.fill(x, y, x + 1, y + 6, line); g.fill(x + mw - 1, y, x + mw, y + 6, line);
        g.fill(x, y + 6, x + mw, y + 7, line); g.fill(x + 5, y + 1, x + 6, y + 9, line);
        // flechas de pulsado sobre cada boton
        g.fill(x + 2, y - 2, x + 3, y - 1, line); g.fill(x + 8, y - 2, x + 9, y - 1, line);
        // texto y barra de progreso
        g.drawString(mc.font, "SKIP", x + mw + 5, y + 4, sent ? 0xFFFFD23C : 0xFFFFFFFF, true);
        int bw = W - 8 - x;
        g.fill(x, y + mh + 2, x + bw, y + mh + 4, 0x80000000);
        if (k > 0) g.fill(x, y + mh + 2, x + (int) (bw * k), y + mh + 4, 0xFFFFD23C);
    }
}
