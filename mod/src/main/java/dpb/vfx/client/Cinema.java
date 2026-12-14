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
import net.neoforged.neoforge.client.event.RenderHandEvent;
import net.neoforged.neoforge.client.event.ViewportEvent;
import net.neoforged.neoforge.common.NeoForge;

import java.util.ArrayList;
import java.util.List;

/**
 * Camara cinematografica (DPB 1.0): franjas negras, la vista enfoca a una entidad siguiendola con suavidad, despues pasa por
 * cada jugador cercano y vuelve poco a poco a la vista normal. 1.0.2g: mientras dura cualquier camara cinematografica el
 * jugador no se puede mover ni atacar (onInput, onKey).
 */
public final class Cinema {
    private static final int PAN = 34, RETURN = 26, BARS_IN = 12;
    private static int target = -1, focus, age, total;
    private static final List<Integer> players = new ArrayList<>();
    private static float yaw, pitch;
    private static boolean primed;

    private Cinema() {}

    /** DPB mod 1.0.28: corta cualquier camara de cine (seguir, orbita, guion y paneo) / ejecutor: cliente (CineSkip) / forzar: saltar una cinematica */
    static void stopAll() { target = -1; fEnt = -1; oEnt = -1; sScript = null; }

    public static void init() {
        NeoForge.EVENT_BUS.addListener(EventPriority.HIGH, Cinema::onCamera);
        NeoForge.EVENT_BUS.addListener(Cinema::onTick);   // DPB mod 1.0.25: fuera del repartidor: la camara de cine debe acabar aunque se salga del End
        ClientHub.gui(Cinema::onGui);
        NeoForge.EVENT_BUS.addListener(Cinema::onHand);
        NeoForge.EVENT_BUS.addListener(Cinema::onLayer);
        NeoForge.EVENT_BUS.addListener(Cinema::onInput);
        NeoForge.EVENT_BUS.addListener(Cinema::onKey);
    }

    /** 1.0.2g: hay alguna camara cinematografica en marcha (seguir, mirar o girar alrededor). */
    public static boolean any() { return following() || active() || orbiting() || scripting(); }

    // ---------------------------------------------------------------- DPB mod 1.0.27: camara guionizada (muerte del dragon)
    /** Plano de cine: posicion de la camara, punto al que mira y giro (roll) en grados. */
    public record Shot(Vec3 pos, Vec3 look, float roll) {}
    /** Guion: el plano en el tiempo t (ticks con fraccion desde el principio); null = vista normal. */
    public interface Script { Shot at(float t); }
    private static Script sScript;
    private static int sAge, sLife;

    /**
     * DPB mod 1.0.27: camara movida por un guion durante "life" ticks (posicion, mirada y roll por frame, sin suavizado: cortes
     * secos entre planos) / ejecutor: cliente (DeathCine) / forzar: matar al dragon
     */
    static void script(int life, Script s) {
        sScript = s; sAge = 0; sLife = life;
        oEnt = -1; fEnt = -1; target = -1;
    }

    private static boolean scripting() { return sScript != null && sAge < sLife; }

    private static Shot shotAt(float pt) {
        if (!scripting()) return null;
        try { return sScript.at(sAge + pt); } catch (RuntimeException ex) { sScript = null; return null; }
    }

    private static boolean onScript(ViewportEvent.ComputeCameraAngles e) {
        Shot s = shotAt((float) e.getPartialTick());
        if (s == null) return false;
        Vec3 d = s.look().subtract(s.pos());
        if (d.lengthSqr() > 1e-6) { e.setYaw(yawTo(d)); e.setPitch(pitchTo(d)); }
        e.setRoll(s.roll());
        return true;
    }

    /** 1.0.2g: sin moverse en las camaras cinematograficas. */
    private static void onInput(net.neoforged.neoforge.client.event.MovementInputUpdateEvent e) {
        if (!any()) return;
        var in = e.getInput();
        in.forwardImpulse = 0; in.leftImpulse = 0;
        in.up = false; in.down = false; in.left = false; in.right = false; in.jumping = false; in.shiftKeyDown = false;
    }

    /** 1.0.2g: sin atacar ni usar objetos en las camaras cinematograficas. */
    private static void onKey(net.neoforged.neoforge.client.event.InputEvent.InteractionKeyMappingTriggered e) {
        if (!any()) return;
        e.setCanceled(true);
        e.setSwingHand(false);
    }

    // ---------------------------------------------------------------- 1.0.2g: camara que gira alrededor (muerte del dragon)
    private static int oEnt = -1, oAge, oLife;
    private static float oA0;
    private static Vec3 oLast, oPos, oCam;
    private static final int O_IN = 30, O_OUT = 34;

    /**
     * 1.0.2g: la camara sale de los ojos, se pone a "dist" bloques de la entidad y la rodea despacio (paneo de ~150 grados)
     * acercandose poco a poco y algo por debajo; los ultimos O_OUT ticks vuelve a los ojos del jugador.
     */
    /** 1.0.2h: como orbit pero con una posicion de respaldo si el cliente aun no tiene la entidad (jugadores lejos). */
    /** 1.0.18: muerte del dragon: sin entrar ni volver (corta), a la altura del dragon y girando a su alrededor. */
    private static boolean oCut;

    /** DPB mod 1.0.18: camara de muerte: desde el primer frame junto al dragon; acaba con la pantalla ya en blanco. */
    static void orbitCut(int ent, int life, Vec3 at) {
        orbit(ent, life, at);
        oCut = true;
    }

    static void orbit(int ent, int life, Vec3 at) {
        oCut = false;
        Minecraft mc = Minecraft.getInstance();
        if (mc.player == null) return;
        Entity en = mc.level == null ? null : mc.level.getEntity(ent);
        Vec3 c = en != null ? en.position() : at;
        Vec3 d = mc.player.position().subtract(c);
        oA0 = (float) Math.atan2(d.z, d.x);
        oEnt = ent; oAge = 0; oLife = Math.max(O_IN + O_OUT + 10, life); oLast = c.add(0, 2.5, 0); oPos = null; oCam = null;
    }

    static void orbit(int ent, int life) {
        oCut = false;
        Minecraft mc = Minecraft.getInstance();
        Entity en = mc.level == null ? null : mc.level.getEntity(ent);
        if (en == null || mc.player == null) return;
        Vec3 d = mc.player.position().subtract(en.position());
        oA0 = (float) Math.atan2(d.z, d.x);
        oEnt = ent; oAge = 0; oLife = Math.max(O_IN + O_OUT + 10, life); oLast = en.position(); oPos = null; oCam = null;
    }

    private static boolean orbiting() { return oEnt >= 0 && oAge < oLife; }

    private static boolean onOrbit(ViewportEvent.ComputeCameraAngles e) {
        if (!orbiting()) { oPos = null; return false; }
        Minecraft mc = Minecraft.getInstance();
        float pt = (float) e.getPartialTick(), t = oAge + pt;
        Vec3 eye = e.getCamera().getEntity().getEyePosition(pt);
        Entity en = mc.level == null ? null : mc.level.getEntity(oEnt);
        if (en != null) oLast = en.getPosition(pt).add(0, 2.5, 0);
        float u = t / oLife;
        double a = oA0 + 2.6 * smooth(u) - 1.3, r = 34 - 12 * u, h = -3 + 9 * Math.sin(u * Math.PI);
        if (oCut) {   // 1.0.18: vuelta constante desde el primer frame, a la altura del dragon (algo por encima al final)
            a = oA0 + 4.2 * u; r = 30 - 8 * u; h = 1 + 5 * u;
            Vec3 cut = oLast.add(Math.cos(a) * r, h, Math.sin(a) * r), dc = oLast.subtract(cut);
            e.setYaw(yawTo(dc));
            e.setPitch(pitchTo(dc));
            oPos = cut;
            return true;
        }
        Vec3 cin = oLast.add(Math.cos(a) * r, h, Math.sin(a) * r);
        Vec3 pos;
        if (t < O_IN) pos = eye.lerp(cin, smooth(t / O_IN));
        else if (t > oLife - O_OUT) { if (oCam == null) oCam = cin; pos = cin.lerp(eye, smooth((t - (oLife - O_OUT)) / O_OUT)); }
        else pos = cin;
        float back = t > oLife - O_OUT ? smooth((t - (oLife - O_OUT)) / O_OUT) : 0;
        Vec3 d = oLast.subtract(pos);
        float wy = yawTo(d), wp = pitchTo(d);
        if (t < O_IN) { float k = smooth(t / O_IN); wy = e.getYaw() + Mth.wrapDegrees(wy - e.getYaw()) * k; wp = Mth.lerp(k, e.getPitch(), wp); }
        if (back > 0 && mc.player != null) {   // al volver el jugador queda mirando al dragon
            Vec3 dp = oLast.subtract(mc.player.getEyePosition(pt));
            mc.player.setYRot(yawTo(dp)); mc.player.setXRot(pitchTo(dp));
            mc.player.yRotO = mc.player.getYRot(); mc.player.xRotO = mc.player.getXRot();
            Vec3 d2 = oLast.subtract(pos);
            wy = yawTo(d2); wp = pitchTo(d2);
        }
        e.setYaw(wy);
        e.setPitch(wp);
        oPos = pos;
        return true;
    }

    // ---------------------------------------------------------------- 1.0.2: camara que sigue (invocacion)
    /**
     * 1.0.2c, como el dibujo del usuario: la camara sale de los ojos del jugador hasta "dist" bloques al este del ojo, a su
     * misma altura (plano nivelado, el ojo al centro) y lo sigue mientras sube; desde "desc" ticks (le salen las alas)
     * baja poco a poco hasta la altura de los ojos de cada jugador mirando las alas de frente desde abajo; en "focus"
     * (empieza la subida rapida) vuelve en "back" ticks a la primera persona, con el jugador ya mirando arriba, al ojo.
     * La posicion se aplica al final de Camera.setup (CameraSetupMixin): el evento de angulos va antes de que vanilla la ponga.
     */
    private static int fEnt = -1, fAge, fFocus, fBack, fDesc;
    private static float fDist;
    private static Vec3 fLast, fCam, fAnchor, fPos;
    private static final int F_IN = 36;

    /** 1.0.2g: desc < 0 = camara de frente (entre el objetivo y el jugador) que se acerca despacio, sin bajar. */
    private static Vec3 fDir = new Vec3(1, 0, 0);
    private static boolean fPush;

    static void follow(int ent, Vec3 at, int focus, int back, float dist, float desc) {
        fPush = desc < 0;
        Minecraft mc = Minecraft.getInstance();
        Vec3 d = fPush && mc.player != null ? mc.player.position().subtract(at) : new Vec3(1, 0, 0);
        d = new Vec3(d.x, 0, d.z);
        fDir = d.lengthSqr() < 1e-4 ? new Vec3(1, 0, 0) : d.normalize();
        fEnt = ent; fFocus = Math.max(1, focus); fBack = Math.max(4, back); fAge = 0; fDesc = fPush ? fFocus : Mth.clamp((int) desc, 0, fFocus);
        fDist = dist <= 0 ? 34 : dist; fLast = at; fAnchor = at; fCam = null; fPos = null;
    }

    /** Vuelve ya (se salto la animacion). */
    static void stopFollow() {
        if (fEnt >= 0 && fAge < fFocus) fFocus = fAge;
    }

    /** Posicion de la camara cinematografica para este fotograma (null = la normal). */
    public static Vec3 overridePos() { return orbiting() ? oPos : following() ? fPos : null; }

    /** DPB mod 1.0.27: con el tiempo del frame (la camara guionizada se calcula aqui, sin un frame de retraso). */
    public static Vec3 overridePos(float pt) {
        Shot s = shotAt(pt);
        return s != null ? s.pos() : overridePos();
    }

    private static boolean following() { return fEnt >= 0 && fAge < fFocus + fBack; }

    private static float smooth(float x) { x = Mth.clamp(x, 0f, 1f); return x * x * (3 - 2 * x); }

    private static float yawTo(Vec3 d) { return (float) (Mth.atan2(d.z, d.x) * Mth.RAD_TO_DEG) - 90f; }
    private static float pitchTo(Vec3 d) { return (float) -(Mth.atan2(d.y, Math.sqrt(d.x * d.x + d.z * d.z)) * Mth.RAD_TO_DEG); }

    private static boolean onFollow(ViewportEvent.ComputeCameraAngles e) {
        if (!following()) { fPos = null; return false; }
        Minecraft mc = Minecraft.getInstance();
        float pt = (float) e.getPartialTick(), t = fAge + pt;
        Entity me = e.getCamera().getEntity();
        Vec3 eye = me.getEyePosition(pt);   // ojos del jugador (la camara aun no esta puesta en este punto)
        Entity en = mc.level == null ? null : mc.level.getEntity(fEnt);
        if (en != null) fLast = en.getPosition(pt);
        Vec3 pos;
        if (t < fFocus) {
            double y = fLast.y;
            if (t > fDesc && fFocus > fDesc) y = Mth.lerp(smooth((t - fDesc) / (fFocus - fDesc)), fLast.y, eye.y);   // baja con las alas
            double dd = fPush ? fDist * (1 - 0.3 * smooth(t / fFocus)) : fDist;   // se acerca despacio
            Vec3 cin = new Vec3(fAnchor.x + fDir.x * dd, y, fAnchor.z + fDir.z * dd);
            pos = t < F_IN ? eye.lerp(cin, smooth(t / F_IN)) : cin;
            fCam = pos;
            float k = smooth(t / (F_IN * 0.6f));
            Vec3 d = fLast.subtract(pos);   // el ojo / las alas siempre al centro
            e.setYaw(e.getYaw() + Mth.wrapDegrees(yawTo(d) - e.getYaw()) * k);
            e.setPitch(Mth.lerp(k, e.getPitch(), pitchTo(d)));
        } else {
            if (fCam == null) fCam = eye;
            float u = smooth((t - fFocus) / fBack);
            pos = fCam.lerp(eye, u);
            // el jugador gira de verdad hacia el ojo: al acabar ya esta mirando arriba, a la explosion
            if (mc.player != null) {
                Vec3 dp = fLast.subtract(mc.player.getEyePosition(pt));
                mc.player.setYRot(yawTo(dp)); mc.player.setXRot(pitchTo(dp));
                mc.player.yRotO = mc.player.getYRot(); mc.player.xRotO = mc.player.getXRot();
            }
            Vec3 d = fLast.subtract(pos);
            e.setYaw(yawTo(d));
            e.setPitch(pitchTo(d));
        }
        fPos = pos;
        return true;
    }

    /** 1.0.2d: en cualquier camara cinematografica se quita toda la interfaz (mira, barra, vida, chat, barras de jefe...); las franjas negras siguen (RenderGuiEvent.Post). */
    private static void onLayer(net.neoforged.neoforge.client.event.RenderGuiLayerEvent.Pre e) {
        // 1.0.2j: el titulo grande (CHAOS PRISON, fases) si se ve en la camara cinematografica
        if (any() && !e.getName().equals(net.neoforged.neoforge.client.gui.VanillaGuiLayers.TITLE)) e.setCanceled(true);
    }

    private static void onHand(RenderHandEvent e) {
        if (any()) e.setCanceled(true);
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
        if (fEnt >= 0 && (mc.level == null || ++fAge >= fFocus + fBack)) fEnt = -1;
        if (oEnt >= 0 && (mc.level == null || ++oAge >= oLife)) oEnt = -1;
        if (sScript != null && (mc.level == null || ++sAge >= sLife)) sScript = null;   // 1.0.27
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
        if (onScript(e)) return;   // 1.0.27
        if (onOrbit(e)) return;
        if (onFollow(e)) return;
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
        float f;
        if (scripting()) {   // 1.0.27
            float t = sAge + e.getPartialTick().getGameTimeDeltaPartialTick(false);
            f = Math.min(1f, Math.min(t / BARS_IN, (sLife - t) / BARS_IN));
        } else if (orbiting()) {
            float t = oAge + e.getPartialTick().getGameTimeDeltaPartialTick(false);
            f = Math.min(1f, Math.min(t / BARS_IN, (oLife - t) / BARS_IN));
        } else if (following()) {
            float t = fAge + e.getPartialTick().getGameTimeDeltaPartialTick(false);
            f = Math.min(1f, Math.min(t / BARS_IN, (fFocus + fBack - t) / BARS_IN));
        } else {
            if (!active()) return;
            float t = age + e.getPartialTick().getGameTimeDeltaPartialTick(false);
            f = Math.min(1f, Math.min(t / BARS_IN, (total - t) / BARS_IN));
        }
        if (f <= 0) return;
        GuiGraphics g = e.getGuiGraphics();
        int w = g.guiWidth(), h = g.guiHeight(), bar = (int) (h * 0.11f * f);
        g.fill(0, 0, w, bar, 0xFF000000);
        g.fill(0, h - bar, w, h, 0xFF000000);
    }
}
