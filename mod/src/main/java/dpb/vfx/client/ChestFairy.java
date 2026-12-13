package dpb.vfx.client;

import com.mojang.blaze3d.vertex.VertexConsumer;
import dpb.island.RaidChest;
import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.client.renderer.RenderType;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.util.Mth;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.client.event.ClientTickEvent;
import net.neoforged.neoforge.client.event.RenderLevelStageEvent;
import net.neoforged.neoforge.common.NeoForge;
import org.joml.Matrix4f;
import org.joml.Quaternionf;
import org.joml.Vector3f;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.List;

/**
 * DPB mod 1.0.13: dibujo del cofre de ender de la raid (dpb.island.RaidChest): el mismo cofre de la intro (IntroRelics) con
 * halo y estela de brillos, que mira hacia donde vuela; la tapa se abre con luz dentro al invocar cada oleada y, al acabar
 * la raid, tiembla con grietas de luz y se rompe en tapa, base, cierre y fragmentos.
 * Forzar: /function dke:force/wave_skip y /function dke:force/raid_skip
 * DPB mod 1.0.20: abierto tambien al lanzar (ojo, espadas); en el laser se da la vuelta con la boca hacia donde dispara.
 * Forzar: /dpbhook chest laser
 */
final class ChestFairy {
    private ChestFairy() {}

    private static final int TEAL = 0x2CE0A8, PURPLE = 0xC14CFF, PALE = 0xC8FFEC;
    private static final float SIZE = 2.3f, SHAKE = RaidChest.SHAKE;
    private static final IntroRelics.Box[] BASE = {IntroRelics.CHEST_BOX[0]}, LID = {IntroRelics.CHEST_BOX[1], IntroRelics.LOCK};

    private static boolean on;
    private static int ent, state, age, quiet, dieAge;
    private static Vec3 pos = Vec3.ZERO, last = Vec3.ZERO, speed = Vec3.ZERO;
    private static float yaw, yawO, roll, rollO, lid, lidO, tilt, tiltO, lzYaw, lzPitch;
    private static final ArrayDeque<Vec3> TRAIL = new ArrayDeque<>();
    // DPB mod 1.0.34: pw = encendido (0 apagado en el descanso, 1 normal), chg = ticks de carga, lit = ticks desde que se reenciende
    private static float pw = 1, pwO = 1, dPw = 1;
    private static int chg = -1, lit = 99;
    private static float dChg = -1, dLit = 99;

    static void init() {
        ClientHub.tick(ChestFairy::onTick);
        ClientHub.render(ChestFairy::onRender);
    }

    private static float sm(float x) { return Intro.sm(x); }
    private static float rnd(int a, int b) { return (Intro.hash(a, b) >>> 8 & 0xFFFF) / 65535f; }

    /** Paquete del servidor: cada 10 ticks y al cambiar de estado. */
    static void handle(int id, Vec3 at, int st, double laserYaw, double laserPitch, boolean born) {
        lzYaw = (float) laserYaw; lzPitch = (float) laserPitch;
        if (!on || ent != id) {
            on = true; ent = id; age = 0; pos = last = at; speed = Vec3.ZERO; yaw = yawO = roll = rollO = lid = lidO = tilt = tiltO = 0;
            TRAIL.clear();
            if (born) ChestFx.birth(at);   // DPB mod 1.0.34: explosion de aparicion
        }
        if ((st == RaidChest.DIE || st == RaidChest.BREAK) && state != st) dieAge = 0;   // DPB mod 1.0.47: DIE = cae apagado, BREAK = se rompe
        if (st == RaidChest.CHARGE && state != RaidChest.CHARGE) chg = 0;            // DPB mod 1.0.34: empieza la carga
        if (state == RaidChest.CHARGE && st != RaidChest.CHARGE && st != RaidChest.REST) { chg = -1; lit = 0; }   // se reenciende
        if (st != RaidChest.CHARGE && st != RaidChest.REST) chg = -1;
        state = st;
        quiet = 0;
    }

    /** DPB mod 1.0.20: posicion del cofre (para el hilo de luz de la invocacion de ChestFx); null si no hay. */
    static Vec3 where() { return on && state != RaidChest.DIE && state != RaidChest.BREAK ? pos : null; }

    // DPB mod 1.0.45: + RAIN (RANDOM RAIN, boca abajo) / ejecutor: cliente / forzar: /dpbhook chest rain
    // DPB mod 1.0.47: + DIE (al final de la raid se queda abierto y vacio)
    private static boolean open(int st) { return st == RaidChest.OPEN || st == RaidChest.LASER || st == RaidChest.THROW || st == RaidChest.RAIN || st == RaidChest.DIE; }

    private static void onTick(ClientTickEvent.Post e) {
        if (!on) return;
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) { on = false; return; }
        if (mc.isPaused()) return;
        age++;
        Entity en = mc.level.getEntity(ent);
        if (en != null) pos = en.position();
        // DPB mod 1.0.47: DIE = cae (el servidor deja de hablar: tope 240 ticks); BREAK = pedazos 46 ticks
        boolean dead = state == RaidChest.DIE || state == RaidChest.BREAK;
        if (dead) { if (++dieAge > (state == RaidChest.BREAK ? 46 : 240)) { on = false; return; } }
        else if (++quiet > 30) { on = false; return; }     // el servidor ya no habla de el: raid cortada
        speed = speed.lerp(pos.subtract(last), 0.35);
        last = pos;
        yawO = yaw; rollO = roll; lidO = lid; tiltO = tilt;
        // DPB mod 1.0.34: apagado en el descanso; en la carga se va encendiendo hasta 0,6 y al reencenderse vuelve a 1 de golpe
        pwO = pw;
        if (chg >= 0) chg++;
        if (lit < 99) lit++;
        float want = state == RaidChest.REST || state == RaidChest.DIE ? 0 : state == RaidChest.CHARGE ? 0.6f * Math.min(1, chg / (float) RaidChest.CHARGE_AT) : 1;
        pw += (want - pw) * (want > pw && state != RaidChest.CHARGE ? 0.35f : 0.08f);
        float to = yaw;
        if (state == RaidChest.LASER) to = -lzYaw * Mth.DEG_TO_RAD;   // 1.0.20: mira por donde dispara
        else if (open(state)) {                     // al abrirse ensena el cierre a quien mira
            Vec3 d = mc.gameRenderer.getMainCamera().getPosition().subtract(pos);
            to = (float) Mth.atan2(d.x, d.z);
        } else if (speed.horizontalDistanceSqr() > 0.004) to = (float) Mth.atan2(speed.x, speed.z);
        float turn = Mth.wrapDegrees((to - yaw) * Mth.RAD_TO_DEG) * Mth.DEG_TO_RAD * 0.16f;
        yaw += turn;
        roll += (Mth.clamp(-turn * 3.2f, -0.5f, 0.5f) - roll) * 0.2f;
        lid += ((open(state) ? 1 : 0) - lid) * 0.28f;
        // 1.0.20: en el laser la boca apunta por el haz (abajo = boca abajo)
        tilt += ((state == RaidChest.LASER ? Mth.HALF_PI + lzPitch * Mth.DEG_TO_RAD : state == RaidChest.RAIN ? Mth.PI : 0) - tilt) * (state == RaidChest.RAIN ? 0.12f : 0.25f);
        TRAIL.addFirst(pos);
        while (TRAIL.size() > 26) TRAIL.removeLast();
    }

    private static void onRender(RenderLevelStageEvent e) {
        if (!on || e.getStage() != RenderLevelStageEvent.Stage.AFTER_PARTICLES) return;
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) return;
        float pt = e.getPartialTick().getGameTimeDeltaPartialTick(false);
        Entity en = mc.level.getEntity(ent);
        MultiBufferSource.BufferSource bs = VfxBuffers.get();
        RenderType[] now = new RenderType[1];
        IntroFx.Sink s = (tex, alpha) -> {                 // cada capa se cierra al cambiar de textura
            var t = tex.indexOf(':') > 0 ? ClientVfx.textureType(ResourceLocation.parse(tex)) : ClientVfx.spriteType(tex, alpha, true);
            if (now[0] != null && now[0] != t) bs.endBatch(now[0]);
            now[0] = t;
            return bs.getBuffer(t);
        };
        Vec3 c = en != null ? en.getPosition(pt) : pos;
        dPw = Mth.lerp(pt, pwO, pw); dChg = chg < 0 ? -1 : chg + pt; dLit = lit + pt;
        draw(s, e.getPoseStack().last().pose(), c, e.getCamera().getPosition(), e.getCamera().getLeftVector(), e.getCamera().getUpVector(), new ArrayList<>(TRAIL),
                Mth.lerp(pt, yawO, yaw), Mth.lerp(pt, rollO, roll), Mth.lerp(pt, lidO, lid), Mth.lerp(pt, tiltO, tilt), age + pt, state == RaidChest.BREAK ? SHAKE + dieAge + pt : -1);
        if (now[0] != null) bs.endBatch(now[0]);
        VfxBuffers.flush();
    }

    private static Vector3f[] axes(float yaw, float pitch, float roll) {
        Quaternionf q = new Quaternionf().rotateY(yaw).rotateX(pitch).rotateZ(roll);
        return new Vector3f[]{q.transform(new Vector3f(1, 0, 0)), q.transform(new Vector3f(0, 1, 0)), q.transform(new Vector3f(0, 0, 1))};
    }

    private static Vec3 off(Vec3 c, Vector3f[] e, double x, double y, double z) {
        return c.add(e[0].x * x + e[1].x * y + e[2].x * z, e[0].y * x + e[1].y * y + e[2].y * z, e[0].z * x + e[1].z * y + e[2].z * z);
    }

    /** Cofre con la tapa girada "open" radianes sobre la bisagra de atras. color < 0 = con su textura. */
    private static void chest(VertexConsumer g, Matrix4f m, Vec3 c, Vector3f[] e, float size, float open, int color, float a) {
        float k = size / 16, cs = Mth.cos(open), sn = Mth.sin(open);
        // ejes de la tapa: la parte de delante (z) sube
        Vector3f y = new Vector3f(e[1]).mul(cs).sub(new Vector3f(e[2]).mul(sn)), z = new Vector3f(e[2]).mul(cs).add(new Vector3f(e[1]).mul(sn));
        Vector3f[] le = {e[0], y, z};
        Vec3 hinge = off(c, e, 0, 2 * k, -7 * k), lc = off(hinge, le, 0, -2 * k, 7 * k);
        boolean above = -IntroRelics.dot(off(c, e, 0, 3 * k, 0), e[1]) > 0;      // la camara ve la boca: primero la base
        if (above) IntroRelics.stack(g, m, c, BASE, 7, e, size, color, a);
        lid(g, m, lc, le, size, color, a);
        if (!above) IntroRelics.stack(g, m, c, BASE, 7, e, size, color, a);
        if (open < 0.1f && above && -IntroRelics.dot(c, e[2]) > size * 0.44) IntroRelics.box(g, m, lc, IntroRelics.LOCK, 7, le, size, color, a);
    }

    private static void lid(VertexConsumer g, Matrix4f m, Vec3 c, Vector3f[] e, float size, int color, float a) {
        boolean front = -IntroRelics.dot(c, e[2]) > size * 0.44;
        for (int i = 0; i < 2; i++) IntroRelics.box(g, m, c, LID[front ? i : 1 - i], 7, e, size, color, a);
    }

    /** die < 0: vivo; si no, ticks desde que empezo a morir. Todo lo demas sale de la edad. */
    static void draw(IntroFx.Sink s, Matrix4f m, Vec3 at, Vec3 cp, Vector3f l, Vector3f u, List<Vec3> trail, float yaw, float roll, float lid, float tilt, float time, float die) {
        Vec3 c = at.subtract(cp);
        if (c.lengthSqr() > 260 * 260) return;
        if (die >= SHAKE) { wreck(s, m, c, l, u, yaw, die - SHAKE); return; }
        float in = sm(time / 8f), size = SIZE * in * (1 + 0.35f * Mth.sin(in * Mth.PI)), k = die < 0 ? 0 : sm(die / SHAKE);
        if (k > 0) {                                       // temblor cada vez mas fuerte
            c = c.add(Mth.sin(time * 5.1f) * 0.22 * k, Mth.sin(time * 6.7f) * 0.16 * k, Mth.sin(time * 4.3f + 1) * 0.22 * k);
            lid = Math.max(lid, k * Math.abs(Mth.sin(die * 0.52f)) * 0.45f);
            size *= 1 + 0.18f * k * k;
        }
        float tk = Math.min(1, Math.abs(tilt));   // 1.0.20: girado para el laser
        Vector3f[] e = axes(yaw, tilt + (-0.1f + 0.08f * Mth.sin(time * 0.17f) + 0.32f * lid) * (1 - tk), roll + 0.07f * Mth.sin(time * 0.13f) + k * 0.25f * Mth.sin(time * 3.7f));
        int hue = IntroFx.mix(TEAL, PURPLE, Math.max(lid, k));
        // DPB mod 1.0.34: apagado (descanso) / carga / reencendido / ejecutor: cliente / forzar: /dpb skip wave (descanso tras la 3 y la 5)
        float pw = dPw, ck = dChg < 0 ? 0 : Math.min(1, dChg / RaidChest.CHARGE_AT);
        if (pw < 0.999f) {
            hue = IntroFx.mix(0x1A1426, hue, pw);
            if (ck > 0) c = c.add(Mth.sin(time * 7.3f) * 0.06 * ck, 0, Mth.sin(time * 6.1f + 1) * 0.06 * ck);
            e = axes(yaw, tilt + (-0.1f + 0.08f * Mth.sin(time * 0.17f) + 0.32f * lid) * (1 - tk) * pw, roll * pw + 0.07f * pw * Mth.sin(time * 0.13f));
        }

        VertexConsumer g = s.get("glow", false);
        // estela: cinta que se afina y brillos que se quedan por el camino y caen despacio
        Vec3 prev = c;
        int n = trail.size();
        for (int i = 1; i < n; i++) {
            Vec3 q = trail.get(i).subtract(cp);
            float a = (1 - i / (float) n) * in * pw;
            Intro.ribbon(g, m, prev, q, 1.5f * a, i % 2 == 0 ? TEAL : 0x35C8E0, 0.4f * a);
            Intro.ribbon(g, m, prev, q, 0.28f * a, 0xFFFFFF, 0.6f * a);
            prev = q;
        }
        int tick = (int) time;
        for (int i = 1; i < n; i++) {
            int id = tick - i;                             // cada brillo es de su tick: no salta de sitio
            float b = i + time - tick, a = 1 - b / n, w = 0.16f + 0.3f * rnd(id, 3), tw = 0.6f + 0.4f * Mth.sin(time * 0.9f + id * 2.1f);
            Vec3 q = trail.get(i).subtract(cp).add((rnd(id, 1) - 0.5) * 2.2, (rnd(id, 2) - 0.5) * 1.8 - b * 0.05, (rnd(id, 4) - 0.5) * 2.2);
            star(new Intro.Plane(g, m, q, l, u), w * (1 + tw), id % 3 == 0 ? PURPLE : id % 3 == 1 ? PALE : TEAL, a * tw * pw);
        }
        Intro.Plane p = new Intro.Plane(g, m, c, l, u);
        p.sprite(0, 0, (5f + 0.4f * Mth.sin(time * 0.2f) + 1.4f * lid) * in * (0.3f + 0.7f * pw), 0, 1, hue, 0.95f * pw);
        if (ck > 0) {                                      // DPB mod 1.0.42: la carga es el orbe dorado (OrbFx STAR, orbe 3 de "orb recurso")
            chargeFx(g, m, c, l, u, time, ck);
            OrbFx.draw(s, m, c, l, u, OrbFx.STAR, 0xFFC84A, 0.9f + 1.6f * ck, time, ck, Math.min(1, ck * 6), 0);
            g = s.get("glow", false);
        }
        if (dLit < 14) burst(g, m, c, l, u, dLit / 14, 1.4f, PURPLE);
        for (int i = 0; i < 5; i++) {                      // motas que le dan vueltas
            float an = time * 0.13f + i * Mth.TWO_PI / 5, r = 2.1f + 0.3f * Mth.sin(time * 0.1f + i);
            star(new Intro.Plane(g, m, off(c, e, Mth.cos(an) * r, Mth.sin(an * 2 + i) * 0.7, Mth.sin(an) * r), l, u), 0.4f, i % 2 == 0 ? PALE : PURPLE, 0.9f * in * pw);
        }
        if (time < 12) burst(g, m, c, l, u, time / 12, 1, TEAL);

        // contorno claro, como en la intro: se distingue del cielo
        VertexConsumer o = s.get("glow", true);
        chest(o, m, c, e, size * 1.13f, lid * 1.75f, hue, 0.9f * (0.3f + 0.7f * pw));
        chest(o, m, c, e, size * 1.06f, lid * 1.75f, 0xFFFFFF, 0.9f * pw);
        chest(s.get(IntroRelics.CHEST, true), m, c, e, size, lid * 1.75f, -1, 1);

        g = s.get("glow", false);
        if (lid > 0.02f) {                                 // luz que sale de dentro
            Vec3 mouth = off(c, e, 0, size * 0.2, 0);
            Vector3f[] up = tk > 0.05f ? e : axes(yaw, 0.1f, 0);
            p = new Intro.Plane(g, m, mouth, l, u);
            p.sprite(0, 0, 2.2f * lid, 0, 1, PURPLE, 0.8f * lid);
            p.sprite(0, 0, 1.0f * lid, 0, 1, 0xFFFFFF, 0.8f * lid);
            for (int i = 0; i < 9; i++) {
                float an = i * Mth.TWO_PI / 9 + time * 0.05f, r0 = size * 0.2f, r1 = r0 + 1.5f, h = (2.6f + 1.4f * Mth.sin(time * 0.25f + i * 1.9f)) * lid;
                Vec3 a = off(mouth, up, Mth.cos(an) * r0, 0, Mth.sin(an) * r0), b = off(mouth, up, Mth.cos(an) * r1, h, Mth.sin(an) * r1);
                for (int j = 0; j < 4; j++) {              // se apaga hacia la punta
                    Vec3 a1 = a.lerp(b, j / 4.0), b1 = a.lerp(b, (j + 1) / 4.0);
                    Intro.ribbon(g, m, a1, b1, 0.8f, i % 3 == 0 ? TEAL : PURPLE, 0.32f * lid * (1 - j / 4f));
                    Intro.ribbon(g, m, a1, b1, 0.14f, 0xFFFFFF, 0.6f * lid * (1 - j / 4f));
                }
            }
        }
        if (k > 0) for (int i = 0; i < 12; i++) {          // rayos que se escapan por las grietas antes de romperse
            if (rnd(i, 31) > k * 1.3f) continue;
            float an = rnd(i, 32) * Mth.TWO_PI + time * 0.02f, el = (rnd(i, 33) - 0.4f) * 2.2f, len = (1.5f + 4.5f * rnd(i, 34)) * k;
            Vec3 d = new Vec3(Mth.cos(an) * Mth.cos(el), Mth.sin(el), Mth.sin(an) * Mth.cos(el));
            Intro.ribbon(g, m, c.add(d.scale(0.5)), c.add(d.scale(0.5 + len)), 0.5f, i % 2 == 0 ? PURPLE : TEAL, 0.7f * k);
            Intro.ribbon(g, m, c.add(d.scale(0.5)), c.add(d.scale(0.5 + len)), 0.15f, 0xFFFFFF, k);
        }
    }

    // DPB mod 1.0.34: carga del cofre en el suelo: haces que entran desde lejos; ck de 0 a 1
    // DPB mod 1.0.42: haces dorados y blancos (como el orbe de la carga, OrbFx STAR); sin nucleo ni anillos del suelo / ejecutor:
    // cliente (draw) / forzar: /dpb skip wave (descanso tras la 3 y la 5)
    private static void chargeFx(VertexConsumer g, Matrix4f m, Vec3 c, Vector3f l, Vector3f u, float time, float ck) {
        int n = 10 + (int) (22 * ck);
        for (int i = 0; i < n; i++) {
            float ph = (rnd(i, 41) + time * (0.025f + 0.02f * rnd(i, 42)) * (0.6f + ck)) % 1f;
            float an = rnd(i, 43) * Mth.TWO_PI + (int) (rnd(i, 41) + time * 0.03f) * 2.3f, el = 0.1f + 1.2f * rnd(i, 44);
            Vec3 d = new Vec3(Mth.cos(an) * Mth.cos(el), Mth.sin(el), Mth.sin(an) * Mth.cos(el));
            float r = 10 * (1 - ph) + 0.6f, a = Mth.sin(ph * Mth.PI) * (0.4f + 0.6f * ck);
            int col = i % 3 == 0 ? 0xFFC84A : i % 3 == 1 ? 0xFFE9A8 : Mth.hsvToRgb(rnd(i, 45), 0.5f, 1f);
            Intro.ribbon(g, m, c.add(d.scale(r)), c.add(d.scale(r + 1.2 + 1.5 * ph)), 0.35f, col, 0.6f * a);
            Intro.ribbon(g, m, c.add(d.scale(r)), c.add(d.scale(r + 0.9 + 1.2 * ph)), 0.1f, 0xFFFFFF, a);
        }
    }

    private static void star(Intro.Plane p, float r, int color, float a) {
        if (a <= 0.02f) return;
        p.sprite(0, 0, r, 0, 1, color, a);
        p.line(-r, 0, r, 0, r * 0.14f, 0xFFFFFF, a);
        p.line(0, -r, 0, r, r * 0.14f, 0xFFFFFF, a);
    }

    /** Destello con puntas y anillo; q de 0 a 1. */
    private static void burst(VertexConsumer g, Matrix4f m, Vec3 c, Vector3f l, Vector3f u, float q, float s, int color) {
        float f = 1 - sm(q);
        Intro.Plane p = new Intro.Plane(g, m, c, l, u);
        p.sprite(0, 0, (5 + 4 * q) * s, 0, 1, color, f);
        p.sprite(0, 0, 4 * f * s, 0, 1, 0xFFFFFF, f);
        for (int i = 0; i < 10; i++) {
            float an = i * Mth.TWO_PI / 10, r0 = (0.8f + 5 * q) * s, r1 = r0 + 3.4f * f * s;
            p.line(Mth.cos(an) * r0, Mth.sin(an) * r0, Mth.cos(an) * r1, Mth.sin(an) * r1, 0.28f * s, i % 2 == 0 ? 0xFFFFFF : color, f);
        }
    }

    /** El cofre ya roto: t = ticks desde que estalla. */
    private static void wreck(IntroFx.Sink s, Matrix4f m, Vec3 c, Vector3f l, Vector3f u, float yaw, float t) {
        float out = 1 - sm((t - 22) / 20f);
        VertexConsumer g = s.get("glow", false);
        if (t < 16) burst(g, m, c, l, u, t / 16, 1.8f, PURPLE);
        for (int k = 0; k < 2; k++) {
            float q = (t - k * 4) / 20f;
            if (q <= 0 || q >= 1) continue;
            float r = (9 - 3 * k) * (1 - (1 - q) * (1 - q));
            Intro.annulus(g, m, (float) c.x, (float) c.y, (float) c.z, r, 2.2f * (1 - q), 48, k == 0 ? TEAL : PURPLE, 1 - q);
            Intro.annulus(g, m, (float) c.x, (float) c.y, (float) c.z, r, 0.5f * (1 - q), 48, 0xFFFFFF, 1 - q);
        }
        for (int i = 0; i < 46; i++) {                     // fragmentos de luz en todas direcciones, que luego caen
            float lf = 20 + 24 * rnd(i, 41);
            if (t >= lf) continue;
            Vec3 a = shard(i, t), b = shard(i, Math.max(0, t - 1.6f));
            float al = 1 - sm((t / lf - 0.4f) / 0.6f);
            Intro.ribbon(g, m, c.add(b), c.add(a), 0.6f, i % 3 == 0 ? TEAL : PURPLE, 0.7f * al);
            Intro.ribbon(g, m, c.add(b), c.add(a), 0.2f, 0xFFFFFF, al);
        }
        for (int i = 0; i < 10; i++) {                     // el alma: hilos que suben y se deshacen
            float b = i * 1.5f, w = t - b;
            if (w <= 0 || w > 26) continue;
            float an = i * 2.4f + w * 0.2f, r = 0.5f + w * 0.05f;
            star(new Intro.Plane(g, m, c.add(Mth.cos(an) * r, w * 0.2, Mth.sin(an) * r), l, u), 0.7f, i % 2 == 0 ? PALE : PURPLE, 1 - w / 26);
        }
        if (out <= 0) return;
        // piezas del cofre: la tapa sale hacia arriba, la base cae y el cierre salta
        g = s.get(IntroRelics.CHEST, true);
        Vector3f[] e = axes(yaw, 0, 0);
        piece(g, m, off(c, e, 0, 0.5 + 0.34 * t - 0.016 * t * t, -0.09 * t), BASE[0], 5, axes(yaw + t * 0.03f, t * 0.06f, t * 0.05f), -1, out, false, t);
        piece(g, m, off(c, e, 0.05 * t, 0.9 + 0.62 * t - 0.022 * t * t, -0.2 * t), LID[0], 11, axes(yaw, -t * 0.24f, t * 0.07f), -1, out, true, t);
        piece(g, m, off(c, e, -0.12 * t, 0.6 + 0.4 * t - 0.024 * t * t, 0.5 + 0.22 * t), LID[1], 9, axes(yaw + t * 0.4f, t * 0.3f, 0), -1, out, true, t);
    }

    private static void piece(VertexConsumer g, Matrix4f m, Vec3 c, IntroRelics.Box b, float cy, Vector3f[] e, int color, float a, boolean high, float t) {
        IntroRelics.box(g, m, high ? c : c.add(0, -0.3 * t, 0), b, cy, e, SIZE * 1.1f, color, a);
    }

    private static Vec3 shard(int i, float t) {
        float an = rnd(i, 42) * Mth.TWO_PI, el = (rnd(i, 43) - 0.35f) * 1.5f, run = (3 + 7 * rnd(i, 44)) * (1 - (float) Math.exp(-t / 7f));
        return new Vec3(Mth.cos(an) * Mth.cos(el) * run, Mth.sin(el) * run - 0.012 * t * t, Mth.sin(an) * Mth.cos(el) * run);
    }
}
