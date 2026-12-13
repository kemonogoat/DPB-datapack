package dpb.vfx.client;

import com.mojang.blaze3d.vertex.VertexConsumer;
import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.util.Mth;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.level.levelgen.Heightmap;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.client.event.ClientTickEvent;
import net.neoforged.neoforge.client.event.RenderGuiEvent;
import net.neoforged.neoforge.client.event.RenderLevelStageEvent;
import net.neoforged.neoforge.common.NeoForge;
import org.joml.Matrix4f;
import org.joml.Vector3f;

import java.util.function.DoubleBinaryOperator;

/**
 * DPB mod 1.0.9: partes nuevas de la intro de la invocacion, con las siluetas de los dibujos del usuario (texturas
 * intro_*.png, generadas por kit/tools/gen_intro.py: cada etapa dibujada se interpola con la siguiente):
 * - "dragons" (1.0.10: t-28 a 41, 70 ticks; en lugar de la espiral de particulas): 2 dragones de luz, uno a cada lado, que brotan del suelo, se
 *   forman por etapas y vuelan en arco al punto negro del centro, donde sale el huevo;
 * - "eggfx" (t42-341): resplandor celeste, naranja, verde y amarillo (1.0.28: en el hueco del portal, con lineas largas que suben) y 2 esferas sin estela que caen en espiral (t178) y lo orbitan;
 * - alas de plumas (1.0.11: redibujadas pluma a pluma; intro_wing_hi = ala abierta en alta resolucion): crecen por fotogramas, climax con venas y bordes de color, haces de luz
 *   como el sol entre las nubes, y gran aletazo al subir. 1.0.28: salen encogidas, se estiran en el climax y un solo aletazo las sube.
 * - "rays" (1.0.11: t-28 a 341): rayos finos de colores que brotan del suelo por toda la isla.
 * 1.0.12: al subir, las alas se separan en rojo y celeste (cine 3D); huevo, llaves y cofre en IntroRelics.
 * Forzar: /function dke:force/summon_intro
 */
final class IntroFx {
    private IntroFx() {}

    /** De donde saca cada textura su buffer (alpha = transparencia normal; si no, luz aditiva); 1.0.12: "minecraft:textures/..." = textura del juego. */
    interface Sink { VertexConsumer get(String tex, boolean alpha); }

    private static final int WHITE = 0xFFFFFF, PINK = 0xFF50F5, CYAN = 0x5CF0EA, YELLOW = 0xFFEE70, WARM = 0xFFF2D6, LILAC = 0xC79CFF;

    static void init() {
        ClientHub.tick(IntroFx::onTick);
        ClientHub.render(IntroFx::onRender);
        ClientHub.gui(IntroFx::onGui);
    }

    private static float sm(float x) { return Intro.sm(x); }
    private static float rnd(int a, int b) { return (Intro.hash(a, b) >>> 8 & 0xFFFF) / 65535f; }
    private static Vec3 up(Vec3 a, double y) { return a.add(0, y, 0); }

    private static void onTick(ClientTickEvent.Post e) {
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) { drOn = false; egOn = false; ryOn = false; return; }
        if (mc.isPaused()) return;
        if (Intro.wingOn && Intro.wingAge == 98) ClientVfx.shake(0.5f, 12);   // DPB mod 1.0.28: golpe del unico aletazo
        if (drOn) { dragonSparks(); if (++drAge >= drLife) drOn = false; }
        if (egOn) { holeSparks(); if (++egAge >= egLife) egOn = false; }
        // el huevo ya deberia estar y no esta: se aborto la invocacion o exploto
        if (ryOn && (++ryAge >= ryLife || ryAge > 100 && !egOn)) ryOn = false;
    }

    private static void onRender(RenderLevelStageEvent e) {
        if (e.getStage() != RenderLevelStageEvent.Stage.AFTER_PARTICLES || (!drOn && !egOn && !ryOn && !Intro.wingOn)) return;
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) return;
        float pt = e.getPartialTick().getGameTimeDeltaPartialTick(false);
        if (egOn) {
            Entity en = mc.level.getEntity(egEnt);
            if (en != null) { egPos = en.getPosition(pt); egSeen = true; } else if (egSeen) egOn = false;
        }
        MultiBufferSource.BufferSource bs = VfxBuffers.get();
        Vec3 cp = e.getCamera().getPosition();
        Matrix4f m = e.getPoseStack().last().pose();
        float time = mc.level.getGameTime() + pt;
        // cada capa se cierra al cambiar de textura: se dibujan en el orden en que se piden
        net.minecraft.client.renderer.RenderType[] last = new net.minecraft.client.renderer.RenderType[1];
        Sink s = (tex, alpha) -> {
            var t = tex.indexOf(':') > 0 ? ClientVfx.textureType(ResourceLocation.parse(tex)) : ClientVfx.spriteType(tex, alpha, true);
            if (last[0] != null && last[0] != t) bs.endBatch(last[0]);
            last[0] = t;
            return bs.getBuffer(t);
        };
        if (ryOn) drawRays(s, m, cp, ryAge + pt);
        if (drOn) drawDragons(s, m, cp, drAge + pt);
        if (egOn) drawEgg(s, m, cp, e.getCamera().getLeftVector(), e.getCamera().getUpVector(), egAge + pt, time);
        if (Intro.wingOn) {
            drawWings(s, m, Intro.wingPos, cp, e.getCamera().getLeftVector(), Intro.wingAge + pt, time);
            IntroRelics.draw(s, m, Intro.wingPos, cp, e.getCamera().getLeftVector(), e.getCamera().getUpVector(), Intro.wingAge + pt, time);
        }
        if (last[0] != null) bs.endBatch(last[0]);
        VfxBuffers.flush();
    }

    /** Climax de las alas: la escena se ilumina un instante (mas suave que el fogonazo de la explosion). */
    private static void onGui(RenderGuiEvent.Post e) {
        if (!Intro.wingOn) return;
        float w = Intro.wingAge + e.getPartialTick().getGameTimeDeltaPartialTick(false);
        float a = 0.36f * sm((w - CLIMAX + 3) / 4f) * (1 - sm((w - CLIMAX - 3) / 16f));
        if (a > 0.01f) e.getGuiGraphics().fill(0, 0, e.getGuiGraphics().guiWidth(), e.getGuiGraphics().guiHeight(), ((int) (a * 255) << 24) | 0xFFF4E0);
    }

    // ============================================================================================ 2 dragones de luz

    /** DPB mod 1.0.28: apaga dragones de luz, luz del hueco y rayos del suelo / ejecutor: cliente (CineSkip) / forzar: saltar la invocacion */
    static void stopAll() { drOn = false; egOn = false; ryOn = false; }
    private static boolean drOn;
    private static int drAge, drLife;
    private static Vec3 drC;                              // punto negro = donde sale el huevo
    private static final Vec3[] drBase = new Vec3[2];     // agujero de cada dragon en el suelo: 0 izquierda, 1 derecha
    private static final float DPX = 0.056f;              // bloques por pixel del dibujo (dragon de ~20 bloques)
    private static final float FORM = 44, FLY = 48;       // 1.0.10: mas pausado; ticks: formado / empieza el vuelo (hasta drLife)
    private static final float NX = 38, NY = 90;          // cuello de la cabeza respecto a la base, en pixeles del dibujo
    private static final float OX = 150, OY = 398;        // base del dragon en el lienzo de 420

    /** at = punta del pincho; 1.0.11: salen a los lados del pincho, centrados en el tal como lo ve el jugador local (17 bloques; si esta muy cerca, 11). */
    static void dragons(Vec3 at, int life) {
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null || life <= 0) { drOn = false; return; }
        Vec3 f = mc.player == null ? new Vec3(1, 0, 0) : at.subtract(mc.player.position());
        double[] ground = new double[2];
        place(at, f, life);
        for (int i = 0; i < 2; i++) {
            ground[i] = mc.level.getHeight(Heightmap.Types.MOTION_BLOCKING_NO_LEAVES, Mth.floor(drBase[i].x), Mth.floor(drBase[i].z));
            double y = ground[i] < at.y - 30 ? at.y - 16 : Math.min(ground[i], at.y - 6);
            drBase[i] = new Vec3(drBase[i].x, y, drBase[i].z);
        }
    }

    static void place(Vec3 at, Vec3 f, int life) {
        f = new Vec3(f.x, 0, f.z);
        double d = f.length();
        f = d < 0.01 ? new Vec3(1, 0, 0) : f.scale(1 / d);
        Vec3 left = new Vec3(f.z, 0, -f.x);
        double w = Mth.clamp(d * 1.3, 22, 32);           // DPB mod 1.0.28: mas lejos del centro (antes 11-17)
        drC = up(at, 4);
        drBase[0] = at.add(left.scale(w)).add(0, -16, 0);
        drBase[1] = at.add(left.scale(-w)).add(0, -16, 0);
        drAge = 0; drLife = life; drOn = true;
    }

    private static Vec3 bez(Vec3 a, Vec3 b, Vec3 c, double t) { return a.lerp(b, t).lerp(b.lerp(c, t), t); }

    private static void drawDragons(Sink s, Matrix4f m, Vec3 cp, float t) {
        for (int i = 0; i < 2; i++) drawDragon(s, m, cp, t, i);
        // punto negro del centro: se abre cuando arrancan y los dos se meten en el
        float k = sm((t - FLY + 5) / 8f);
        if (k <= 0) return;
        Vec3 o = drC.subtract(cp);
        Vector3f[] ax = face(o, 1);
        float pulse = 1 + 0.5f * sm((t - drLife + 6) / 6f);
        new Intro.Plane(s.get("glow", false), m, o, ax[0], ax[1]).sprite(0, 0, 9 * k * pulse, 0, 1, LILAC, 0.8f * k);
        new Intro.Plane(s.get("glow", false), m, o, ax[0], ax[1]).sprite(0, 0, 5 * k * pulse, 0, 1, WHITE, 0.7f * k);
        ellipse(new Intro.Plane(s.get("glow", true), m, o, ax[0], ax[1]), 1.0f * k, 1.45f * k);
    }

    private static void ellipse(Intro.Plane p, float rx, float ry) {
        for (int i = 0; i < 20; i++) {
            float a = i * Mth.TWO_PI / 20, b = (i + 1) * Mth.TWO_PI / 20;
            p.tri(0, 0, Mth.cos(a) * rx, Mth.sin(a) * ry, Mth.cos(b) * rx, Mth.sin(b) * ry, 0x000000, 1f);
        }
    }

    /** Ejes {izquierda, arriba} de un plano de frente a la camara en o (relativo a ella); k 0 = vertical, 1 = mira del todo. */
    private static Vector3f[] face(Vec3 o, float k) {
        double h = Math.sqrt(o.x * o.x + o.z * o.z);
        Vec3 l = h < 1e-3 ? new Vec3(1, 0, 0) : new Vec3(o.z / h, 0, -o.x / h);
        Vec3 n = o.lengthSqr() < 1e-6 ? new Vec3(0, 0, 1) : o.normalize();
        Vec3 u = l.cross(n);
        if (u.y < 0) u = u.scale(-1);
        u = new Vec3(0, 1, 0).lerp(u, k).normalize();
        return new Vector3f[]{l.toVector3f(), u.toVector3f()};
    }

    private static void drawDragon(Sink s, Matrix4f m, Vec3 cp, float t, int i) {
        float side = i == 0 ? -1 : 1;                    // el dibujo mira a la derecha: el de la izquierda va tal cual
        Vec3 base = up(drBase[i], -0.7), o = base.subtract(cp);
        Vector3f[] ax = face(o, 0);
        float gl = sm(t / 6f) * (1 - sm((t - FLY - 4) / 8f));
        // brillo del agujero en el suelo
        VertexConsumer g = s.get("glow", false);
        Vec3 gp = drBase[i].subtract(cp);
        for (int r = 0; r < 3; r++) Intro.annulus(g, m, (float) gp.x, (float) gp.y + 0.15f, (float) gp.z, (2.2f + r * 1.6f) * sm(t / 8f), 2.4f, 28, r == 0 ? WHITE : LILAC, gl * (0.7f - r * 0.2f));
        wind(g, m, gp, t, i);
        if (t < FLY) {
            float f = Mth.clamp(t / FORM, 0, 1) * 47;
            int a = Math.min(46, (int) f);
            Intro.Plane p = new Intro.Plane(s.get("intro_dragon", true), m, o, ax[0], ax[1]);
            cell(p, a, 8, 6, side, 1);
            cell(p, a + 1, 8, 6, side, f - a);
            float l = sm((t - FORM + 9) / 8f);
            if (l > 0) cell(new Intro.Plane(s.get("intro_dragon_fx", true), m, o, ax[0], ax[1]), 1, 2, 1, side, l);
            return;
        }
        float u = Mth.clamp((t - FLY) / (drLife - FLY), 0, 1), e = (float) Math.pow(u, 1.5);
        Vec3 L = new Vec3(ax[0]), n0 = base.add(L.scale(NX * DPX * side)).add(0, NY * DPX, 0);
        Vec3 ctrl = up(n0.lerp(drC, 0.4), 11);
        Vec3 pos = bez(n0, ctrl, drC, e);
        float size = 1 - 0.85f * sm((u - 0.55f) / 0.45f);
        Vec3 ho = pos.subtract(cp), tg = bez(n0, ctrl, drC, Math.min(1, e + 0.03)).subtract(bez(n0, ctrl, drC, Math.max(0, e - 0.03)));
        Vector3f[] hx = face(ho, sm(u * 2));
        float fwd = (float) Math.abs(tg.dot(new Vec3(hx[0]))), rise = (float) tg.dot(new Vec3(hx[1]));
        float tilt = Mth.clamp((float) Mth.atan2(rise, Math.max(1e-3f, fwd)), -0.7f, 0.5f) * sm(u * 3) * side;
        float cs = Mth.cos(tilt), sn = Mth.sin(tilt);
        Vector3f hl = new Vector3f(hx[0]).mul(cs).add(new Vector3f(hx[1]).mul(sn)), hu = new Vector3f(hx[1]).mul(cs).sub(new Vector3f(hx[0]).mul(sn));
        // cuerpo: curva en S del suelo al cuello (llega en la direccion del cuello); la cola se suelta del suelo y lo sigue
        float loose = sm((u - 0.15f) / 0.85f);
        Vec3 nk = new Vec3(hu).scale(size), end = pos.add(nk.scale(9 * DPX));
        Vec3 foot = base.lerp(bez(base, up(n0, 3), drC, Math.max(0, e - 0.12)), loose);
        double ln = end.distanceTo(foot);
        Vec3 c1 = foot.add(L.scale(side * ln * 0.12)).add(0, ln * 0.35, 0), c2 = end.subtract(new Vec3(hu).scale(ln * 0.38));
        int n = 30;
        Vec3[] pts = new Vec3[n];
        float[] wd = new float[n];
        for (int j = 0; j < n; j++) {
            float q = j / (n - 1f), z = Mth.clamp(q / Math.max(0.02f, 0.85f * loose), 0, 1);
            pts[j] = bez(foot, c1, c2, q).lerp(bez(c1, c2, end, q), q);
            wd[j] = 73 * DPX * size * (float) Math.pow(z, 0.75) * (1 + 0.25f * (1 - loose) * Mth.clamp(1 - q * 4, 0, 1));
        }
        strip(s.get("intro_body", true), m, cp, pts, wd, 76 / 36f, WHITE, 1 - sm((u - 0.93f) / 0.07f));
        // estelas blancas finas a los lados del cuerpo
        VertexConsumer g2 = s.get("glow", false);
        for (int k = 0; k < 5; k++) {
            float off = (k - 2) * 1.5f + (k % 2 == 0 ? 0.6f : -0.4f);
            Vec3 prev = null;
            for (int j = 0; j <= 9; j++) {
                float q = Mth.clamp(e - 0.05f - rnd(k, i) * 0.12f - j * 0.045f, 0, 1);
                Vec3 x = up(bez(n0, ctrl, drC, q), off * (1 - q * 0.8f) + Mth.sin(j * 0.6f + k) * 0.3f).subtract(cp);
                if (prev != null && q > 0) Intro.ribbon(g2, m, prev, x, 0.35f, WHITE, 0.8f * (1 - j / 9f));
                prev = x;
            }
        }
        // cabeza: va sujeta por el cuello al final del cuerpo y se inclina con el camino
        Intro.Plane p = new Intro.Plane(s.get("intro_dragon_fx", true), m, ho, hl, hu);
        float fade = 1 - sm((u - 0.9f) / 0.1f), k = DPX * size, x0 = side * (0 - OX - NX) * k, x1 = side * (420 - OX - NX) * k, y0 = (OY - NY) * k, y1 = (OY - NY - 420) * k;
        quad(p, x0, y0, x1, y1, 0, 0, 0.5f, 1, WHITE, fade);
        quad(p, x0, y0, x1, y1, 0.5f, 0, 1, 1, WHITE, fade * (1 - sm(u * 3)));
    }

    /** Rectangulo con esquinas (x0,y0) arriba-izquierda del dibujo y (x1,y1) abajo-derecha. */
    private static void quad(Intro.Plane p, float x0, float y0, float x1, float y1, float u0, float v0, float u1, float v1, int c, float a) {
        int al = (int) (Mth.clamp(a, 0, 1) * 255);
        if (al <= 0) return;
        p.v(x0, y0, u0, v0, c, al); p.v(x1, y0, u1, v0, c, al); p.v(x1, y1, u1, v1, c, al); p.v(x0, y1, u0, v1, c, al);
    }

    /** Un fotograma del dragon con la base en el origen del plano. */
    private static void cell(Intro.Plane p, int i, int cols, int rows, float side, float a) {
        float u = (i % cols) / (float) cols, v = (i / cols) / (float) rows;
        quad(p, side * -OX * DPX, OY * DPX, side * (420 - OX) * DPX, (OY - 420) * DPX, u, v, u + 1f / cols, v + 1f / rows, WHITE, a);
    }

    /** Cinta continua por los puntos (en el mundo), de cara a la camara; mul = ancho de la textura / ancho del cuerpo. */
    private static void strip(VertexConsumer vc, Matrix4f m, Vec3 cp, Vec3[] p, float[] w, float mul, int c, float a) {
        int al = (int) (Mth.clamp(a, 0, 1) * 255), r = c >> 16 & 255, g = c >> 8 & 255, b = c & 255;
        Vec3 pa = null, pb = null;
        for (int i = 0; i < p.length; i++) {
            Vec3 d = p[Math.min(p.length - 1, i + 1)].subtract(p[Math.max(0, i - 1)]), o = p[i].subtract(cp), n = d.cross(o);
            if (n.lengthSqr() < 1e-9) continue;
            n = n.normalize().scale(w[i] * 0.5 * mul);
            Vec3 x = o.add(n), y = o.subtract(n);
            if (pa != null && (w[i] > 0 || w[i - 1] > 0)) {
                vc.addVertex(m, (float) pa.x, (float) pa.y, (float) pa.z).setUv(0.5f, 0).setColor(r, g, b, al).setLight(ClientVfx.FULL_LIGHT);
                vc.addVertex(m, (float) x.x, (float) x.y, (float) x.z).setUv(0.5f, 0).setColor(r, g, b, al).setLight(ClientVfx.FULL_LIGHT);
                vc.addVertex(m, (float) y.x, (float) y.y, (float) y.z).setUv(0.5f, 1).setColor(r, g, b, al).setLight(ClientVfx.FULL_LIGHT);
                vc.addVertex(m, (float) pb.x, (float) pb.y, (float) pb.z).setUv(0.5f, 1).setColor(r, g, b, al).setLight(ClientVfx.FULL_LIGHT);
            }
            pa = x; pb = y;
        }
    }

    /** Lineas finas de viento que suben girando alrededor del cuerpo mientras se forma. */
    private static void wind(VertexConsumer g, Matrix4f m, Vec3 gp, float t, int i) {
        float a = sm(t / 5f) * (1 - sm((t - FLY) / 6f));
        if (a <= 0) return;
        for (int k = 0; k < 7; k++) {
            float ph = (t * 0.035f + rnd(k, 5 + i)) % 1f, r = 4.5f + 3.5f * rnd(k, 9), h = 16 * sm(t / FORM);
            Vec3 prev = null;
            for (int j = 0; j <= 8; j++) {
                float q = ph - j * 0.02f, an = q * 9 + k * 0.9f;
                Vec3 x = gp.add(Mth.cos(an) * r, Math.max(0, q) * h + 0.5, Mth.sin(an) * r);
                if (prev != null && q > 0) Intro.ribbon(g, m, prev, x, 0.28f, WHITE, a * (1 - j / 8f) * Mth.sin(ph * Mth.PI) * 0.9f);
                prev = x;
            }
        }
    }

    /** Chispas blancas: se condensan en el cuerpo al formarse y estallan cuando los dragones llegan al centro. */
    private static void dragonSparks() {
        var r = Minecraft.getInstance().level.random;
        if (drAge < FORM) for (int i = 0; i < 2; i++) for (int j = 0; j < 4; j++) {
            double a = r.nextDouble() * Math.PI * 2, d = 1 + r.nextDouble() * 4;
            var q = ClientVfx.add(3, drBase[i].x + Math.cos(a) * d, drBase[i].y + 0.3 + r.nextDouble() * drAge * 0.34, drBase[i].z + Math.sin(a) * d, r.nextInt(3) == 0 ? LILAC : WHITE, 0.16f, 14 + r.nextInt(12));
            q.vx = -Math.cos(a) * 0.08; q.vz = -Math.sin(a) * 0.08; q.vy = 0.15 + r.nextDouble() * 0.35; q.drag = 0.95f;
        }
        if (drAge >= drLife - 5) for (int j = 0; j < 18; j++) {
            var q = ClientVfx.add(3, drC.x, drC.y, drC.z, r.nextInt(3) == 0 ? PINK : WHITE, 0.18f, 20 + r.nextInt(16));
            q.vx = r.nextGaussian() * 0.45; q.vy = r.nextGaussian() * 0.45; q.vz = r.nextGaussian() * 0.45; q.drag = 0.92f;
        }
    }

    // ============================================================================================ luz bajo el huevo y esferas

    private static boolean egOn, egSeen;
    private static int egEnt = -1, egAge, egLife;
    private static Vec3 egPos, egBase;                     // huevo / punta de bedrock (4 bloques debajo de donde sale)
    /** Ticks desde que sale el huevo (t42): caen las esferas (1.0.10: t178), llegan (t214) y nacen las alas (t230). */
    private static final float ORB0 = 136, ORB1 = 172, WING = 188;

    /** Centro del hueco del portal (anillo de radio 3,5 a 6 al pie del pincho): ahi va la luz desde 1.0.28. */
    private static Vec3 egHole;
    private static final float HOLE_IN = 3.5f, HOLE_OUT = 6f;

    // DPB mod 1.0.28: guarda el huevo y busca el hueco del portal bajando por la columna del anillo (el cuenco de bedrock); si no lo
    // encuentra, 16 bloques bajo la punta / ejecutor: cliente (paquete "eggfx" de si/eye_on) / forzar: function dke:force/summon_intro
    static void egg(int ent, Vec3 at, int life) {
        egEnt = ent; egPos = at; egBase = up(at, -4); egLife = life; egAge = 0; egOn = life > 0; egSeen = false;
        egHole = up(egBase, -16);
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) return;
        var p = new net.minecraft.core.BlockPos.MutableBlockPos(Mth.floor(egBase.x + 4.75), Mth.floor(egBase.y), Mth.floor(egBase.z));
        for (int i = 0; i < 40; i++, p.move(0, -1, 0)) if (!mc.level.getBlockState(p).isAir()) {
            egHole = new Vec3(egBase.x, p.getY() + 1.02, egBase.z);
            break;
        }
    }

    // DPB mod 1.0.28: la luz ya no esta en la punta de bedrock: sale del hueco del portal. Anillo de colores que palpita en el hueco,
    // columna de luz suave alrededor del pincho, lineas largas que suben del anillo, ondas que se abren por el suelo y chispas
    // (holeSparks) / ejecutor: cliente (IntroFx.onRender, de t42 a la explosion) / forzar: function dke:force/summon_intro
    static void drawEgg(Sink s, Matrix4f m, Vec3 cp, Vector3f l, Vector3f u, float t, float time) {
        Vec3 o = egPos.subtract(cp);
        float fade = sm(t / 2.5f) * (1 - sm((t - WING - 34) / 16f)), hit = 1 - sm(t / 14f);
        if (fade > 0.01f) {
            Vec3 h = egHole.subtract(cp);
            double hd = Math.max(1e-3, Math.sqrt(h.x * h.x + h.z * h.z));
            float lx = (float) (h.z / hd), lz = (float) (-h.x / hd), hx = (float) h.x, hy = (float) h.y, hz = (float) h.z;
            // DPB mod 1.0.34: la luz sube en abanico solo hasta un poco por encima del huevo (cap) / ejecutor: cliente / forzar: function dke:force/summon_intro
            float cap = Math.max(6f, (float) (egPos.y - egHole.y) + 3f);
            VertexConsumer g = s.get("glow", false);
            float mid = (HOLE_IN + HOLE_OUT) * 0.5f, breathe = 0.8f + 0.2f * Mth.sin(time * 0.15f);
            int now = hue(time / 34f), next = hue(time / 34f + 1.6f);
            // el hueco encendido: anillo ancho de color que cambia despacio, borde blanco y destello al aparecer
            Intro.annulus(g, m, hx, hy + 0.05f, hz, mid, HOLE_OUT - HOLE_IN + 1.2f, 48, now, (0.75f + 0.25f * hit) * fade * breathe);
            Intro.annulus(g, m, hx, hy + 0.08f, hz, mid, 1.1f, 48, WHITE, (0.55f + 0.45f * hit) * fade * breathe);
            Intro.annulus(g, m, hx, hy + 0.1f, hz, HOLE_OUT + 0.4f, 0.8f, 48, next, 0.6f * fade);
            for (int i = 0; i < 3; i++) {                  // ondas que salen del hueco por el suelo
                float q = (t / 40f + i / 3f) % 1f;
                Intro.annulus(g, m, hx, hy + 0.12f, hz, HOLE_OUT + 18 * q, 2.2f * (1 - q) + 0.4f, 64, HUES[((int) (t / 40f + i / 3f) + i) & 3], 0.6f * fade * Mth.sin(q * Mth.PI));
            }
            // DPB mod 1.0.45: haces y lineas del hueco con poca opacidad (un tercio) para no tapar el huevo / ejecutor: cliente / forzar: function dke:force/summon_intro
            // columna de luz suave alrededor del pincho (cortina de haces anchos y quietos)
            for (int i = 0; i < 24; i++) {
                float an = (i + 0.5f) / 24f * Mth.TWO_PI, r = mid + (rnd(i, 61) - 0.5f) * 1.6f;
                float tw = 0.6f + 0.4f * Mth.sin(time * (0.05f + 0.05f * rnd(i, 62)) + i * 2.1f);
                Vec3 b = new Vec3(hx + Mth.cos(an) * r, hy, hz + Mth.sin(an) * r);
                float lean = 0.18f + 0.22f * rnd(i, 65);
                shaft(g, m, b, lx, lz, 0, Math.min(cap, (10 + 8 * rnd(i, 63))), 0.9f + 0.6f * rnd(i, 64), HUES[i & 3], 0.07f * fade * tw, Mth.cos(an) * lean, Mth.sin(an) * lean);
            }
            // lineas largas que suben: cada una nace en un punto del anillo, corre hacia arriba y se apaga
            for (int i = 0; i < 44; i++) {
                float per = 26 + 22 * rnd(i, 71), ph = t / per + rnd(i, 72);
                int cyc = (int) ph, c = HUES[(i + cyc) & 3];
                float q = ph - cyc, an = rnd(i, cyc * 7 + 73) * Mth.TWO_PI, r = HOLE_IN + (HOLE_OUT - HOLE_IN) * rnd(i, cyc * 7 + 74);
                float len = cap * (0.35f + 0.3f * rnd(i, cyc * 7 + 75)), top = Math.min(cap, q * cap * (1.1f + 0.3f * rnd(i, cyc * 7 + 76)) + len * sm(q * 4)), low = Math.max(0, top - len);
                float env = sm(q / 0.1f) * (1 - sm((q - 0.55f) / 0.45f)) * fade;
                float lean = 0.25f + 0.5f * rnd(i, cyc * 7 + 77), ox = Mth.cos(an) * lean, oz = Mth.sin(an) * lean;
                if (env <= 0.01f) continue;
                Vec3 b = new Vec3(hx + Mth.cos(an) * r, hy, hz + Mth.sin(an) * r);
                float thin = Math.max(0.09f, (float) hd * 0.0016f);
                shaft(g, m, b, lx, lz, low, top, Math.max(0.32f, thin * 2.5f), c, env * 0.17f, ox, oz);
                shaft(g, m, b, lx, lz, low, top, thin, mix(c, WHITE, 0.55f), env * 0.32f, ox, oz);
            }
        }
        if (t > ORB0) orbs(s, m, o, t, l, u, time);
    }

    // DPB mod 1.0.28: chispas que suben del hueco del portal mientras esta la luz. DPB mod 1.0.34: en abanico y solo hasta un poco
    // por encima del huevo (vida = altura / velocidad) / ejecutor: cliente (IntroFx.onTick) / forzar: function dke:force/summon_intro
    private static void holeSparks() {
        if (egHole == null || egPos == null || egAge > WING + 40) return;
        var r = Minecraft.getInstance().level.random;
        double cap = Math.max(6, egPos.y - egHole.y + 3);
        for (int j = 0; j < 2; j++) {                      // DPB mod 1.0.45: 2 chispas por tick (antes 5) para no tapar el huevo
            double a = r.nextDouble() * Math.PI * 2, d = HOLE_IN + r.nextDouble() * (HOLE_OUT - HOLE_IN);
            double vy = 0.3 + r.nextDouble() * 0.3, lean = 0.25 + r.nextDouble() * 0.5;
            int life = Math.max(8, (int) (cap / vy));
            var q = ClientVfx.add(3, egHole.x + Math.cos(a) * d, egHole.y + 0.2, egHole.z + Math.sin(a) * d, HUES[r.nextInt(4)], 0.14f + r.nextFloat() * 0.1f, life);
            q.vx = Math.cos(a) * vy * lean; q.vz = Math.sin(a) * vy * lean; q.vy = vy; q.drag = 1f;
        }
    }

    /** Sitio de la esfera i respecto al huevo en el momento t: espiral que baja y se cierra hasta la orbita. */
    private static Vec3 orb(float t, int i) {
        float q = Mth.clamp((t - ORB0) / (ORB1 - ORB0), 0, 1), an = (t - ORB0) * 0.27f + i * Mth.PI;
        float r = 5f + 25f * (1 - q) * (1 - q), h = 34f * (float) Math.pow(1 - q, 1.6);
        double x = Mth.cos(an) * r, z = Mth.sin(an) * r, y = h + Mth.sin(an + 0.6f) * r * 0.3f;
        float b = sm((t - WING + 12) / 12f) * (1 - sm((t - WING - 18) / 14f));   // al nacer las alas, una a cada lado del huevo
        return new Vec3(x, y, z).lerp(new Vec3(0, 0, i == 0 ? -2.2 : 2.2), b);
    }

    private static void orbs(Sink s, Matrix4f m, Vec3 o, float t, Vector3f l, Vector3f u, float time) {
        VertexConsumer g = s.get("glow", false);
        float in = sm((t - ORB0) / 6f), w = t - WING;
        if (Intro.wingOn) o = up(o, Intro.extraRise(Intro.wingAge + (t - (int) t)));
        for (int i = 0; i < 2; i++) {
            Vec3 c = o.add(orb(t, i));
            float born = Mth.clamp(1 - Math.abs(w) / 7f, 0, 1), sz = 1 + 1.6f * born;
            Intro.Plane p = new Intro.Plane(g, m, c, l, u);
            p.sprite(0, 0, 6f * sz, 0, 1, LILAC, 0.6f * in);
            p.sprite(0, 0, 2.6f * sz, 0, 1, WHITE, in);
            p.sprite(0, 0, 1.4f * sz, 0, 1, WHITE, in);
        }
    }

    // ============================================================================================ rayos de luz del suelo

    /** 1.0.11: celeste, naranja, verde y amarillo: los colores de la luz de la punta y de los rayos del suelo. */
    private static final int[] HUES = {0x3DB8FF, 0xFF8A24, 0x3DFF7A, 0xFFDC2E};
    private static final int RAYS = 240;
    private static boolean ryOn;
    private static int ryAge, ryLife;
    private static float ryR;
    private static Vec3 ryC;
    private static DoubleBinaryOperator ryH;
    private static final int[] RY_CYC = new int[RAYS];     // ciclo al que pertenece el sitio guardado de cada rayo
    private static final Vec3[] RY_AT = new Vec3[RAYS];    // pie del rayo (null = cae fuera de la isla: no sale)

    static int mix(int a, int b, float k) {
        int r = (int) Mth.lerp(k, a >> 16 & 255, b >> 16 & 255), g = (int) Mth.lerp(k, a >> 8 & 255, b >> 8 & 255), l = (int) Mth.lerp(k, a & 255, b & 255);
        return r << 16 | g << 8 | l;
    }

    /** Color que recorre HUES: una unidad de x por color, con la mitad del tiempo quieto en cada uno. */
    private static int hue(float x) {
        int i = Mth.floor(x);
        return mix(HUES[i & 3], HUES[i + 1 & 3], sm((x - i) * 2 - 1));
    }

    /** "rays" (t-28 a 341): rayos finos que brotan del suelo en un radio r, suben un poco y se apagan. */
    static void rays(Vec3 at, float r, int life) {
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null || life <= 0) { ryOn = false; return; }
        int min = mc.level.getMinBuildHeight();
        rays(at, r, life, (x, z) -> {
            int h = mc.level.getHeight(Heightmap.Types.MOTION_BLOCKING_NO_LEAVES, Mth.floor(x), Mth.floor(z));
            return h <= min + 1 ? Double.NaN : h;
        });
    }

    static void rays(Vec3 at, float r, int life, DoubleBinaryOperator height) {
        ryC = at; ryR = r; ryLife = life; ryAge = 0; ryH = height; ryOn = true;
        java.util.Arrays.fill(RY_CYC, -1);
    }

    static void drawRays(Sink s, Matrix4f m, Vec3 cp, float t) {
        float all = sm(t / 16f) * Mth.clamp((ryLife - t) / 8f, 0, 1);
        VertexConsumer g = s.get("glow", false);
        for (int i = 0; i < RAYS; i++) {
            float per = 34 + 40 * rnd(i, 101), ph = t / per + rnd(i, 102);
            int cyc = (int) ph;
            if (RY_CYC[i] != cyc) {                        // ciclo nuevo: otro sitio de la isla
                RY_CYC[i] = cyc;
                float d = ryR * Mth.sqrt(0.004f + 0.996f * rnd(i, cyc * 5 + 103)), an = rnd(i, cyc * 5 + 104) * Mth.TWO_PI;
                double x = ryC.x + Mth.cos(an) * d, z = ryC.z + Mth.sin(an) * d, h = ryH.applyAsDouble(x, z);
                RY_AT[i] = Double.isNaN(h) || h > ryC.y - 4 ? null : new Vec3(x, h, z);   // ni en el vacio ni encima de las torres
            }
            if (RY_AT[i] == null) continue;
            Vec3 b = RY_AT[i].subtract(cp);
            double hd = Math.sqrt(b.x * b.x + b.z * b.z);
            float q = ph - cyc, a = all * sm(q / 0.15f) * (1 - sm((q - 0.45f) / 0.55f)) * Mth.clamp(((float) hd - 1.5f) / 3f, 0, 1);
            if (a <= 0.01f) continue;
            int c = HUES[(i + cyc) & 3];
            float top = (3 + 6.5f * rnd(i, cyc * 5 + 105)) * sm(q / 0.5f), w = 0.16f + 0.2f * rnd(i, cyc * 5 + 106), low = top * 0.45f * sm((q - 0.5f) / 0.5f);
            float lx = (float) (b.z / hd), lz = (float) (-b.x / hd), thin = Math.max(w * 0.4f, (float) hd * 0.0016f);   // de lejos no baja de un pixel y pico
            shaft(g, m, b, lx, lz, low, top, Math.max(w, thin * 2), c, a * 0.6f);
            shaft(g, m, b, lx, lz, low, top, thin, mix(c, WHITE, 0.55f), a * 0.8f);
            Intro.annulus(g, m, (float) b.x, (float) b.y + 0.1f, (float) b.z, 0.35f + 0.7f * q, 1.1f, 12, c, a * 0.8f);
        }
    }

    /** 1.0.12: rayo vertical de low a top: rectangulo del mismo ancho (2*w) de abajo a arriba y bordes limpios; solo se apaga hacia la punta. */
    private static void shaft(VertexConsumer g, Matrix4f m, Vec3 b, float lx, float lz, float low, float top, float w, int c, float a) {
        shaft(g, m, b, lx, lz, low, top, w, c, a, 0, 0);
    }

    // DPB mod 1.0.34: haz inclinado: (ox, oz) = desplazamiento horizontal por bloque de altura (abanico) / ejecutor: drawEgg / forzar: function dke:force/summon_intro
    private static void shaft(VertexConsumer g, Matrix4f m, Vec3 b, float lx, float lz, float low, float top, float w, int c, float a, float ox, float oz) {
        float[] y = {low, Mth.lerp(0.55f, low, top), top}, al = {a, a * 0.85f, 0};
        int r = c >> 16 & 255, gg = c >> 8 & 255, bl = c & 255;
        for (int i = 0; i < 2; i++) {
            int a0 = (int) (Mth.clamp(al[i], 0, 1) * 255), a1 = (int) (Mth.clamp(al[i + 1], 0, 1) * 255);
            float y0 = (float) b.y + y[i], y1 = (float) b.y + y[i + 1];
            float bx0 = (float) b.x + ox * y[i], bz0 = (float) b.z + oz * y[i], bx1 = (float) b.x + ox * y[i + 1], bz1 = (float) b.z + oz * y[i + 1];
            g.addVertex(m, bx0 - lx * w, y0, bz0 - lz * w).setUv(0.5f, 0.5f).setColor(r, gg, bl, a0).setLight(ClientVfx.FULL_LIGHT);
            g.addVertex(m, bx1 - lx * w, y1, bz1 - lz * w).setUv(0.5f, 0.5f).setColor(r, gg, bl, a1).setLight(ClientVfx.FULL_LIGHT);
            g.addVertex(m, bx1 + lx * w, y1, bz1 + lz * w).setUv(0.5f, 0.5f).setColor(r, gg, bl, a1).setLight(ClientVfx.FULL_LIGHT);
            g.addVertex(m, bx0 + lx * w, y0, bz0 + lz * w).setUv(0.5f, 0.5f).setColor(r, gg, bl, a0).setLight(ClientVfx.FULL_LIGHT);
        }
    }

    // ============================================================================================ alas de plumas

    /** Tick de las alas en que se estiran del todo: t276, el pico de la musica. */
    static final float CLIMAX = 46;
    private static final float WX = 392, WY = 240;        // raiz del ala en el lienzo de 420
    /** DPB mod 1.0.28: aleteo (tick, radianes): reposo, alza lenta y UN solo aletazo fuerte al empezar la subida (t327); luego
     *  quedan barridas hacia abajo mientras todo sale disparado hacia arriba. */
    private static final float[][] FLAP = {{80, 0}, {93, 0.62f}, {96, 0.66f}, {99, -0.62f}, {103, -0.42f}, {111, -0.4f}};
    /** Pliegue de las alas en el dibujo actual (1 = encogidas, 0 = abiertas); lo pone drawWings. */
    private static float FD;

    // DPB mod 1.0.28: alas encogidas desde que aparecen hasta el climax (t276), donde se estiran de golpe en 6 ticks / ejecutor:
    // cliente (drawWings, tip) / forzar: function dke:force/summon_intro
    static float fold(float w) { return 1 - sm((w - CLIMAX + 5) / 6f); }

    private static float px(float scale) { return scale * 34f / 13f / 420f; }

    private static float flap(float w) {
        float idle = Mth.sin((w - CLIMAX) * 0.15f) * 0.08f * sm((w - CLIMAX - 4) / 12f) * (1 - sm((w - 78) / 8f))
            + Mth.sin(w * 0.8f) * 0.035f * fold(w);        // 1.0.28: tiemblan un poco mientras estan encogidas
        for (int i = 0; i + 1 < FLAP.length; i++) if (w >= FLAP[i][0] && w < FLAP[i + 1][0])
            return idle + Mth.lerp(sm((w - FLAP[i][0]) / (FLAP[i + 1][0] - FLAP[i][0])), FLAP[i][1], FLAP[i + 1][1]);
        return w >= 111 ? -0.4f : idle;
    }

    /** Punto del dibujo del ala (pixeles desde la raiz: x hacia fuera, y hacia arriba) doblado por el aleteo: la punta gira mas.
     *  DPB mod 1.0.28: fd = pliegue: el ala se encoge pegada al cuerpo con las puntas hacia abajo / ejecutor: cliente / forzar: summon_intro */
    private static float[] bend(float x, float y, float fl, float fd) {
        float d = Mth.clamp(Mth.sqrt(x * x + y * y) / 300f, 0, 1.2f), a = fl * (0.35f + 0.85f * d) - 1.35f * fd * (0.2f + 0.9f * d), c = Mth.cos(a), s = Mth.sin(a);
        float sx = (1 - 0.3f * Math.abs(fl)) * (1 - 0.62f * fd), sy = 1 - 0.3f * fd;
        return new float[]{(x * c - y * s) * sx, (x * s + y * c) * sy};
    }

    /** Punta alta del ala en bloques {hacia fuera, hacia arriba} (para las estelas de la subida). */
    static float[] tip(float w, float scale) {
        float[] q = bend(251, 149, flap(w), fold(w));
        return new float[]{q[0] * px(scale), q[1] * px(scale)};
    }

    /** Un fotograma o capa del ala en malla de 10x10. r -1: entera; -2: solo una banda de luz que corre de la raiz a las puntas; si no, se revela desde la raiz. */
    private static void wingCell(Intro.Plane p, int i, int cols, int rows, float side, float k, float fl, float a, float r, float time) { wingCell(p, i, cols, rows, side, k, fl, a, r, time, WHITE); }

    private static void wingCell(Intro.Plane p, int i, int cols, int rows, float side, float k, float fl, float a, float r, float time, int color) {
        if (a <= 0.004f) return;
        final int G = 10;
        float[][] pt = new float[(G + 1) * (G + 1)][];
        int[] al = new int[pt.length];
        for (int y = 0; y <= G; y++) for (int x = 0; x <= G; x++) {
            float dx = WX - 420f * x / G, dy = WY - 420f * y / G, d = Mth.sqrt(dx * dx + dy * dy) / 330f;
            float b = r == -2 ? pulse(d, time) : r < 0 ? 1 : sm((r * 1.7f - d) / 0.4f) * (0.82f + 0.18f * Mth.sin(time * 0.35f - d * 9));
            int j = y * (G + 1) + x;
            pt[j] = bend(dx, dy, fl, FD); al[j] = (int) (Mth.clamp(a * b, 0, 1) * 255);
        }
        float u0 = (i % cols) / (float) cols, v0 = (i / cols) / (float) rows;
        int[][] c = {{0, 0}, {1, 0}, {1, 1}, {0, 1}};
        for (int y = 0; y < G; y++) for (int x = 0; x < G; x++) for (int[] q : c) {
            int j = (y + q[1]) * (G + 1) + x + q[0];
            p.v(side * pt[j][0] * k, pt[j][1] * k, u0 + (x + q[0]) / (float) (G * cols), v0 + (y + q[1]) / (float) (G * rows), color, al[j]);
        }
    }

    /** DPB mod 1.0.47: ojos de las alas {x, y en pixeles de intro_wing_hi (1024), ancho en el lienzo de 420, giro}. */
    // DPB mod 1.0.49: un solo ojo por ala, en el centro del ala superior
    private static final float[][] EYES = {{656, 496, 48, 0.05f}};

    // DPB mod 1.0.47: OJOS DE SERAFIN en las alas (atlas intro_eye.png de kit/tools/gen_eye.py: 5 miradas x 4 parpados): pegados
    // a la malla del ala (mismo bend), cerrados mientras estan encogidas, se abren de golpe en el climax, parpadean cada uno a su
    // ritmo y la mirada salta de un lado a otro / ejecutor: cliente (drawWings) / forzar: function dke:force/summon_intro
    private static void wingEyes(Intro.Plane p, float k, float fl, float a, float w, float time) {
        if (a <= 0.01f) return;
        float open = sm((w - CLIMAX + 3) / 5f);
        for (int side = -1; side <= 1; side += 2) for (int i = 0; i < EYES.length; i++) {
            float[] e = EYES[i];
            int seed = i * 37 + (side > 0 ? 11 : 0);
            float cx = e[0] * 420f / 1024f, cy = e[1] * 420f / 1024f;
            float[] q = bend(WX - cx, WY - cy, fl, FD);
            float half = e[2] * 0.5f * k, rot = e[3] + fl * 0.4f;
            // parpado: 0 abierto .. 3 cerrado; antes del climax cerrados (con algun temblor), luego parpadeos sueltos
            float bl = (time + seed * 3.1f) % (70 + seed % 40);
            float lidK = 1 - open;
            if (bl < 6) lidK = Math.max(lidK, 1 - Math.abs(bl - 3) / 3f);
            if (open < 0.5f && rnd(seed, (int) (time / 9)) < 0.08f) lidK = 0.6f;   // un vistazo antes de tiempo
            int row = Mth.clamp(Math.round(lidK * 3), 0, 3);
            int col = rnd(seed, (int) ((time + seed) / 26)) < 0.45f ? 0 : 1 + (int) (rnd(seed + 5, (int) ((time + seed) / 26)) * 4) % 4;
            float u0 = col / 5f, u1 = u0 + 0.2f, v0 = row / 4f, v1 = v0 + 0.25f;
            if (side < 0) { float t2 = u0; u0 = u1; u1 = t2; }
            float x = side * q[0] * k, y = q[1] * k, cr = Mth.cos(rot * side), sr = Mth.sin(rot * side);
            float rx = half * cr, ry = half * sr, ux = -half * 0.5f * sr, uy = half * 0.5f * cr;
            int al = (int) (Mth.clamp(a, 0, 1) * 255);
            p.v(x - rx - ux, y - ry - uy, u0, v1, WHITE, al);
            p.v(x + rx - ux, y + ry - uy, u1, v1, WHITE, al);
            p.v(x + rx + ux, y + ry + uy, u1, v0, WHITE, al);
            p.v(x - rx + ux, y - ry + uy, u0, v0, WHITE, al);
        }
    }

    /** Pulso de las venas: banda estrecha que sale de la raiz cada 1,4 s. */
    private static float pulse(float d, float time) {
        float q = (time / 28f) % 1f * 1.5f - 0.15f;
        return sm(1 - Math.abs(d - q) / 0.2f);
    }

    /** Plano de las alas (c = centro relativo a la camara): fijo al este; al subir se vuelve hacia quien mira desde abajo. */
    static Vector3f[] wingAxes(Vec3 c, float w) {
        float k = sm((w - 92) / 8f);
        if (k <= 0) return new Vector3f[]{Intro.WING_L, Intro.WING_U};
        Vector3f[] f = face(c, 1);
        if (f[0].dot(Intro.WING_L) < 0) f[0].negate();
        Vector3f l = new Vector3f(Intro.WING_L).lerp(f[0], k).normalize(), u = new Vector3f(Intro.WING_U).lerp(f[1], k);
        u.sub(new Vector3f(l).mul(l.dot(u)));
        return new Vector3f[]{l, u.lengthSquared() < 1e-4f ? f[1] : u.normalize()};
    }

    static void drawWings(Sink s, Matrix4f m, Vec3 at, Vec3 cp, Vector3f left, float w, float time) {
        Vec3 c = up(at, Intro.extraRise(w)).subtract(cp);
        float end = Mth.clamp((Intro.wingLife - w) / 3f, 0, 1), k = px(Intro.wingScale), fl = flap(w);
        FD = fold(w);
        Vector3f[] ax = wingAxes(c, w);
        Vector3f l = ax[0], u = ax[1];
        Vec3 fwd = c.lengthSqr() < 1e-6 ? Vec3.ZERO : c.normalize();
        // la luz va medio bloque por detras: alas y huevo se recortan contra ella
        sun(new Intro.Plane(s.get("glow", false), m, c.add(fwd.scale(0.6)), l, u), w, time, end);
        if (w > 94) gusts(new Intro.Plane(s.get("glow", false), m, at.subtract(cp), l, Intro.WING_U), w);
        float a3 = sm((w - IntroRelics.UP + 3) / 4f) * end;  // 1.0.12: cine 3D: copia roja a un lado y celeste al otro; el ala blanca queda en medio
        if (a3 > 0) for (int i = 0; i < 2; i++) {
            Vec3 of = IntroRelics.split(left, c.length(), w).scale(i == 0 ? 1 : -1);
            Intro.Plane q = new Intro.Plane(s.get("intro_wing_hi", false), m, c.add(of), l, u);
            for (int side = -1; side <= 1; side += 2) wingCell(q, 0, 1, 1, side, k, fl, a3, -1, time, i == 0 ? IntroRelics.RED : IntroRelics.CYAN3);
        }
        // 1.0.28: ya no crecen por fotogramas: salen enteras pero encogidas (FD) y se estiran en el climax
        float pop = 1 + 0.09f * sm((w - CLIMAX + 2) / 3f) * (1 - sm((w - CLIMAX - 1) / 10f));   // se estiran un poco de mas en el climax
        Intro.Plane p = new Intro.Plane(s.get("intro_wing_hi", true), m, c, l, u);
        for (int side = -1; side <= 1; side += 2) wingCell(p, 0, 1, 1, side, k * pop, fl, end * sm(w / 8f), -1, time);
        wingEyes(new Intro.Plane(s.get("intro_eye", true), m, c.subtract(fwd.scale(0.02)), l, u), k * pop, fl, end * sm(w / 8f), w, time);   // DPB mod 1.0.47
        float r = Mth.clamp((w - CLIMAX + 3) / 9f, 0, 1);
        if (r <= 0) return;
        p = new Intro.Plane(s.get("intro_wing_fx", true), m, c.subtract(fwd.scale(0.05)), l, u);
        for (int side = -1; side <= 1; side += 2) {
            wingCell(p, 1, 2, 1, side, k * pop, fl, end, r, time);
            wingCell(p, 0, 2, 1, side, k * pop, fl, end, r, time);
        }
        p = new Intro.Plane(s.get("intro_wing_fx", false), m, c.subtract(fwd.scale(0.08)), l, u);
        for (int side = -1; side <= 1; side += 2) wingCell(p, 0, 2, 1, side, k * pop, fl, 0.8f * end * r, -2, time);
    }

    /** Luz del climax, como el sol entre las nubes: brillo previo, haces en abanico hacia los lados y arriba, y resplandor que queda. */
    private static void sun(Intro.Plane p, float w, float time, float end) {
        float pre = sm((w - CLIMAX + 12) / 12f), burst = sm((w - CLIMAX + 1) / 4f) * (1 - 0.45f * sm((w - CLIMAX - 10) / 18f));
        float out = end * (1 - sm((w - 98) / 8f)), open = sm((w - CLIMAX + 2) / 10f);
        float grow = Mth.clamp(w / CLIMAX, 0, 1);
        p.sprite(0, 0, 10 + 26 * grow, 0, 1, LILAC, 0.35f * sm(w / 10f) * end);          // halo suave mientras crecen
        float a = Math.max(0.3f * pre, burst) * out;
        if (a <= 0.01f) return;
        p.sprite(0, 0, 60 + 70 * open, 0, 1, 0xE6B0FF, 0.55f * a);
        p.sprite(0, 5, 40 + 34 * open, 0, 1, WARM, 0.85f * a);
        if (open <= 0) return;
        for (int i = 0; i < 30; i++) {
            float an = Mth.lerp((i + rnd(i, 21)) / 30f, -0.5f, Mth.PI + 0.5f) + Mth.sin(time * 0.012f + i * 1.7f) * 0.05f;
            float len = (46 + 40 * rnd(i, 22)) * open, hw = len * (0.04f + 0.1f * rnd(i, 23));
            float tw = 0.6f + 0.4f * Mth.sin(time * (0.04f + 0.05f * rnd(i, 24)) + i * 2.3f);
            int c = switch (i % 6) { case 1 -> 0xFFA8F8; case 3 -> 0xA8FFFA; case 5 -> 0xFFF6A0; default -> WARM; };
            beam(p, an, len, hw, c, a * tw * 0.5f);
        }
        for (int i = 0; i < 80; i++) {                     // motas de luz que flotan dentro de los haces
            float q = (rnd(i, 31) + time * (0.002f + 0.004f * rnd(i, 32))) % 1f, an = Mth.lerp(rnd(i, 33), -0.4f, Mth.PI + 0.4f), d = 6 + q * 52 * open;
            float b = Mth.sin(q * Mth.PI) * (0.6f + 0.4f * Mth.sin(time * 0.2f + i)) * a;
            p.sprite(Mth.cos(an) * d, Mth.sin(an) * d + Mth.sin(time * 0.05f + i) * 0.8f, 0.7f + 0.8f * rnd(i, 34), 0, 1, i % 4 == 0 ? PINK : i % 4 == 1 ? CYAN : i % 4 == 2 ? YELLOW : WHITE, b);
        }
    }

    /** Haz de luz: nace estrecho en el centro, se abre y se apaga a lo lejos (3 tramos). */
    private static void beam(Intro.Plane p, float an, float len, float hw, int c, float a) {
        float dx = Mth.cos(an), dy = Mth.sin(an);
        float[] q = {0.04f, 0.3f, 0.65f, 1f}, al = {0.5f, 1f, 0.45f, 0f};
        for (int i = 0; i < 3; i++) for (int s = -1; s <= 1; s += 2) {   // dos mitades: luz en el eje y nada en el borde
            float d0 = q[i] * len, d1 = q[i + 1] * len, w0 = s * Math.max(0.5f, hw * q[i]), w1 = s * hw * q[i + 1];
            int a0 = (int) (Mth.clamp(a * al[i], 0, 1) * 255), a1 = (int) (Mth.clamp(a * al[i + 1], 0, 1) * 255);
            p.v(dx * d0, dy * d0, 0.5f, 0.5f, c, a0);
            p.v(dx * d1, dy * d1, 0.5f, 0.5f, c, a1);
            p.v(dx * d1 - dy * w1, dy * d1 + dx * w1, 0.5f, 0.5f, c, 0);
            p.v(dx * d0 - dy * w0, dy * d0 + dx * w0, 0.5f, 0.5f, c, 0);
        }
    }

    /** Viento de cada golpe de alas: lineas blancas y magenta que salen hacia abajo y hacia fuera. */
    private static void gusts(Intro.Plane p, float w) {
        float[] hit = {98f};                               // 1.0.28: un solo aletazo
        for (int h = 0; h < hit.length; h++) {
            float t = w - hit[h];
            if (t <= 0 || t > 13) continue;
            for (int i = 0; i < 48; i++) {
                float x = (rnd(i, 41 + h) * 2 - 1) * 30, v = 2.2f + 3f * rnd(i, 43 + h), out = x * 0.04f, d = v * t, len = 5 + 8 * rnd(i, 45), a = (1 - t / 13f) * 0.95f;
                float y = -3 - rnd(i, 46) * 6 - d, x0 = x + out * d;
                p.line(x0, y, x0 + out * len, y - len, 0.5f, i % 3 == 0 ? PINK : WHITE, a);
            }
        }
    }
}
