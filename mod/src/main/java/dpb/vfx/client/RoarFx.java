package dpb.vfx.client;

import net.minecraft.client.Minecraft;
import net.minecraft.util.Mth;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.client.event.ClientTickEvent;
import net.neoforged.neoforge.client.event.RenderGuiEvent;

/**
 * DPB mod 1.0.30: THE FINAL ROAR: a quien se acerca al dragon suspendido (para el golpe final) se le pone la vista cada vez mas
 * blanca; muy cerca baja un poco para que vea al dragon en el ultimo momento. Al empezar la muerte este blanco se quita y
 * DeathCine pone a todos el mismo destello que se va en 10 ticks (los que solo aguantaban lo ven casi instantaneo).
 * Ejecutor: cliente / forzar: /dpb skip roar y acercarse volando por el haz al dragon
 */
public final class RoarFx {
    private static float white, whiteO;

    private RoarFx() {}

    public static void init() {
        ClientHub.tick(RoarFx::tick);
        ClientHub.gui(RoarFx::gui);
    }

    private static float sm(float x) { x = Mth.clamp(x, 0f, 1f); return x * x * (3 - 2 * x); }

    /** DPB mod 1.0.30: blanco segun la distancia al dragon: nada a 34 bloques, 0,85 a 10, 0,55 pegado / ejecutor: cliente (tick) */
    private static void tick(ClientTickEvent.Post e) {
        whiteO = white;
        Minecraft mc = Minecraft.getInstance();
        Vec3 c = ClientVfx.roarCenter();
        float target = 0;
        if (c != null && mc.player != null && !DeathCine.running()) {
            double d = mc.player.getEyePosition().distanceTo(c);
            float k = sm((float) (34 - d) / 24f);
            target = 0.85f * k * k;
            if (d < 10) target = Mth.lerp(sm((float) (10 - d) / 4f), 0.85f, 0.55f);
        }
        white += (target - white) * (target > white ? 0.12f : 0.35f);
        if (DeathCine.running()) white = whiteO = 0;
    }

    private static void gui(RenderGuiEvent.Post e) {
        float a = Mth.lerp(e.getPartialTick().getGameTimeDeltaPartialTick(false), whiteO, white);
        if (a <= 0.003f) return;
        var g = e.getGuiGraphics();
        g.fill(0, 0, g.guiWidth(), g.guiHeight(), ((int) (Mth.clamp(a, 0, 1) * 255) << 24) | 0xFFF8FF);
    }
}
