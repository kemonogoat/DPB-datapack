package dpb.vfx.client;

import com.mojang.blaze3d.vertex.VertexConsumer;
import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.util.Mth;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.client.event.ClientTickEvent;
import net.neoforged.neoforge.client.event.RenderLevelStageEvent;
import net.neoforged.neoforge.common.NeoForge;
import org.joml.Matrix4f;
import org.joml.Vector3f;

/**
 * DPB mod 1.0.2d: invocacion del dragon dibujada por el mod (antes miles de comandos de particulas por jugador). Todo va
 * en un plano de frente a la camara, pegado al huevo dke.si.e (con su posicion de respaldo si el cliente aun no lo tiene):
 * - ojo del vacio (void_eye.png: iris redondo, pupila de estrella, corona que se degrada) con halo suave;
 * - circulo arcano (estilo circulos de transmutacion / Evangelion): anillo principal y anillo interior con bandas de
 *   letras que giran despacio en sentidos contrarios, estrella interior que se transmuta (pentagrama, hexagrama,
 *   heptagrama, octagrama), 3 circulos menores que orbitan y aparecen/crecen/se encogen con simbolos que cambian, y
 *   circulos pequenos por fuera con su propio ciclo. Nada palpita: solo gira, crece y se encoge;
 * - alas de dragon de lineas de luz (huesos, dedos, membrana festoneada, garras; sin cuerpo) que salen cuando el circulo
 *   se cierra, aletean lento y suben dejando estelas en las puntas, con un cilindro de luz;
 * - onda de la explosion: anillos concentricos hasta el horizonte con ondas de eco detras.
 */
public final class Intro {
    private Intro() {}

    private static int eyeEnt = -1, eyeLife, eyeAge;
    private static float eyeSize;
    private static boolean eyeOn, eyeSeen;
    private static Vec3 eyePos;
    private static int wingEnt = -1, wingLife, wingAge;
    private static float wingScale;
    private static boolean wingOn, wingSeen;
    /** 1.0.2g: sigilo de la intro de Chaos Prison (figure "prison"): plano fijo de frente al jugador al empezar. */
    private static boolean prOn;
    private static Vec3 prPos;
    private static Vector3f prL, prU = new Vector3f(0, 1, 0);
    private static float prR;
    private static int prAge, prLife;
    private static Vec3 wingPos;
    private static Vec3 shPos;
    private static float shR;
    private static int shAge, shLife;
    // 1.0.2e: estelas de las puntas al subir, cilindro de luz y fogonazo
    private static final java.util.List<Vec3> TRAIL_A = new java.util.ArrayList<>(), TRAIL_B = new java.util.ArrayList<>();
    private static int trailAge = -1;                                  // ticks desde que acabaron las alas (-1 = vivas)
    private static Vec3 pillar;                                        // base del cilindro de luz
    private static int pillarAge, pillarOut = -1;
    private static int flashAge = 999;
    private static final int RISE = 14;                                // ultimos ticks de las alas = subida rapida

    private static final int LINE = 0xEEDCFF, LINE_GLOW = 0xA040FF, TEXT = 0xF2E4FF;

    public static void init() {
        NeoForge.EVENT_BUS.addListener(Intro::onTick);
        NeoForge.EVENT_BUS.addListener((RenderLevelStageEvent e) -> { onRender(e); VfxBuffers.flush(); });   // 1.0.2h: buffer propio
        NeoForge.EVENT_BUS.addListener(Intro::onGui);
    }

    /** "at" = posicion de la entidad al mandar el paquete (en el cliente puede no existir aun). */
    static void eye(int ent, Vec3 at, float size, int life) {
        eyeEnt = ent; eyePos = at; eyeSize = size; eyeLife = Math.max(1, life); eyeAge = 0; eyeOn = life > 0; eyeSeen = false;
    }

    /** /dpbvfx figure: "wing" = alas de luz ("scale" = tamano, "life" ticks); otros nombres ya no se usan. */
    static void figure(int ent, Vec3 at, String name, float scale, boolean fill, int life) {
        if ("prison".equals(name)) { prison(at, scale, life); return; }
        if (!"wing".equals(name)) return;
        wingEnt = ent; wingPos = at; wingScale = scale; wingLife = Math.max(1, life); wingAge = 0; wingOn = life > 0; wingSeen = false;
        TRAIL_A.clear(); TRAIL_B.clear(); trailAge = -1; pillar = null; pillarOut = -1;
    }

    /** Sigilo de Chaos Prison: mira al jugador local (horizontal) y no gira con la camara. */
    private static void prison(Vec3 at, float r, int life) {
        Minecraft mc = Minecraft.getInstance();
        Vec3 f = mc.player == null ? new Vec3(0, 0, 1) : at.subtract(mc.player.position());
        f = new Vec3(f.x, 0, f.z);
        f = f.lengthSqr() < 1e-4 ? new Vec3(0, 0, 1) : f.normalize();
        prL = new Vector3f((float) f.z, 0, (float) -f.x);
        prPos = at; prR = r; prLife = Math.max(1, life); prAge = 0; prOn = life > 0;
    }

    static void shock(Vec3 at, float radius, int life) {
        shPos = at; shR = radius; shLife = Math.max(10, life); shAge = 0; flashAge = 0; flashPos = null;
    }

    private static void onTick(ClientTickEvent.Post e) {
        Minecraft mc = Minecraft.getInstance();
        if (eyeOn && ++eyeAge >= eyeLife) eyeOn = false;
        if (prOn && ++prAge >= prLife) { prOn = false; flashAge = 0; flashPos = prPos; }
        if (wingOn) {
            // estelas de las dos puntas mas altas mientras suben
            if (wingAge >= wingLife - RISE && mc.level != null) {
                Entity en = mc.level.getEntity(wingEnt);
                Vec3 c = (en != null ? en.position() : wingPos).add(0, extraRise(wingAge), 0);   // 1.0.2h: suben mucho mas
                TRAIL_A.add(wingWorld(c, wingAge, 1, WING_L, WING_U));
                TRAIL_B.add(wingWorld(c, wingAge, -1, WING_L, WING_U));
                if (pillar == null) { pillar = new Vec3(c.x, c.y - 70, c.z); pillarAge = 0; }
            }
            if (++wingAge >= wingLife) { wingOn = false; trailAge = 0; }
        } else if (trailAge >= 0 && ++trailAge > 60) { TRAIL_A.clear(); TRAIL_B.clear(); trailAge = -1; }
        if (pillar != null) {
            pillarAge++;
            if (!wingOn && pillarOut < 0) pillarOut = 0;
            if (pillarOut >= 0 && ++pillarOut > 70) pillar = null;
        }
        // 1.0.2h: cada onda (la principal y sus 3 ecos, cada 7 ticks) sale con una explosion de Explosive Enhancement
        if (shPos != null && shAge % 7 == 0 && shAge <= 21) {
            float pw = Math.max(4f, shR / 40f) * (1f - shAge / 35f);
            ExplosiveCompat.boom(shPos.x, shPos.y, shPos.z, pw);
            if (shAge == 0 && mc.level != null) for (int i = 0; i < 6; i++) {
                var r = mc.level.random;
                double a = r.nextDouble() * Math.PI * 2, d = 8 + r.nextDouble() * 14;
                ExplosiveCompat.boom(shPos.x + Math.cos(a) * d, shPos.y + (r.nextDouble() - 0.5) * 10, shPos.z + Math.sin(a) * d, pw * 0.5f);
            }
        }
        if (shPos != null && ++shAge >= shLife + 40) shPos = null;   // +40: las ondas de eco van detras
        if (flashAge < 999) flashAge++;
        // brillitos de Minecraft (end rod) alrededor del circulo
        if (eyeOn && mc.level != null && eyePos != null && eyeAge > 20 && !wingOn) {
            var cam = mc.gameRenderer.getMainCamera();
            Vector3f l = cam.getLeftVector(), u = cam.getUpVector();
            var r = mc.level.random;
            for (int i = 0; i < 3; i++) {
                float a = r.nextFloat() * Mth.TWO_PI, d = eyeSize * 1.05f * (0.2f + r.nextFloat() * 1.2f);
                float px = Mth.cos(a) * d, py = Mth.sin(a) * d;
                mc.level.addParticle(net.minecraft.core.particles.ParticleTypes.END_ROD,
                        eyePos.x + l.x * px + u.x * py, eyePos.y + l.y * px + u.y * py, eyePos.z + l.z * px + u.z * py,
                        (r.nextFloat() - 0.5f) * 0.02f, (r.nextFloat() - 0.5f) * 0.02f, (r.nextFloat() - 0.5f) * 0.02f);
            }
        }
    }

    /** Fogonazo de la explosion: la pantalla se llena de luz (como mirar al sol) y se apaga en medio segundo. */
    private static void onGui(net.neoforged.neoforge.client.event.RenderGuiEvent.Post e) {
        if (flashAge >= 10) return;
        float t = flashAge + e.getPartialTick().getGameTimeDeltaPartialTick(false);
        float a = t < 1.5f ? t / 1.5f : t < 4 ? 1f : Math.max(0f, 1f - (t - 4) / 6f);   // 1.0.2f: medio segundo
        a = a * a * (3 - 2 * a);
        var g = e.getGuiGraphics();
        int w = g.guiWidth(), h = g.guiHeight();
        g.fill(0, 0, w, h, ((int) (a * 245) << 24) | 0xFFF6FF);
        g.fill(0, 0, w, h, ((int) (a * a * 90) << 24) | 0xC070FF);
    }

    private static float sm(float x) { x = Mth.clamp(x, 0f, 1f); return x * x * (3 - 2 * x); }

    /** Envolvente de un elemento que vive en ciclos de "period" ticks: crece al empezar y se encoge al acabar. */
    private static float cycle(float t, float period, float off) {
        float p = ((t + off) % period + period) % period;
        return sm(p / 14f) * sm((period - 12 - p) / 14f);
    }

    private static int hash(int a, int b) {
        int h = a * 374761393 + b * 668265263;
        h = (h ^ (h >>> 13)) * 1274126177;
        return h ^ (h >>> 16);
    }

    private static void onRender(RenderLevelStageEvent e) {
        if (e.getStage() != RenderLevelStageEvent.Stage.AFTER_PARTICLES || (!eyeOn && !wingOn && !prOn && shPos == null && pillar == null && trailAge < 0 && flashAge >= 20)) return;
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) return;
        Vec3 cp = e.getCamera().getPosition();
        float pt = e.getPartialTick().getGameTimeDeltaPartialTick(false);
        Matrix4f m = e.getPoseStack().last().pose();
        MultiBufferSource.BufferSource bs = VfxBuffers.get();
        float time = mc.level.getGameTime() + pt;
        Vector3f l = e.getCamera().getLeftVector(), u = e.getCamera().getUpVector();
        // si el huevo ya existio en el cliente y desaparece (se salto la animacion / explosion), se apaga
        if (eyeOn) { Entity en = mc.level.getEntity(eyeEnt); if (en != null) { eyePos = en.getPosition(pt); eyeSeen = true; } else if (eyeSeen) eyeOn = false; }
        if (wingOn) { Entity en = mc.level.getEntity(wingEnt); if (en != null) { wingPos = en.getPosition(pt); wingSeen = true; } else if (wingSeen) wingOn = false; }
        if (!eyeOn && !wingOn && !prOn && shPos == null && pillar == null && trailAge < 0 && flashAge >= 20) return;
        // 1.0.2g: con la camara cinematografica el sigilo queda justo en el plano de la pantalla (de frente, sin inclinarse)
        if (prOn && Cinema.any()) { prL = new Vector3f(l); prU = new Vector3f(u); }
        // un tipo de buffer cada vez (cambiar a mitad deja el anterior cerrado; con Sodium no se veia nada)
        for (int pass = 0; pass < 5; pass++) {
            net.minecraft.client.renderer.RenderType type = switch (pass) {
                case 0 -> ClientVfx.spriteType("glow", false, true);
                case 1 -> ClientVfx.spriteType("runes", false, true);
                case 2 -> ClientVfx.spriteType("letters", false, true);
                case 3 -> ClientVfx.spriteType("spark4", false, false);   // 1.0.2g: estrella pixelada, sin suavizar
                default -> ClientVfx.spriteType("void_eye", true, true);
            };
            VertexConsumer vc = bs.getBuffer(type);
            if (eyeOn) drawEye(new Plane(vc, m, eyePos.subtract(cp), l, u), pass, eyeAge + pt, time);
            if (prOn) drawPrison(new Plane(vc, m, prPos.subtract(cp), prL, prU), pass, prAge + pt, time);
            if (flashPos != null && flashAge < 20 && pass == 0) new Plane(vc, m, flashPos.subtract(cp), l, u).sprite(0, 0, prR * 7, 0, 1, 0xF4E8FF, Math.max(0, 1 - (flashAge + pt) / 20f));
            if (wingOn && (pass == 0 || pass == 3)) drawWings(new Plane(vc, m, wingPos.add(0, extraRise(wingAge + pt), 0).subtract(cp), WING_L, WING_U), wingAge + pt, pass, time);
            if (pass == 0) drawTrails(vc, m, cp, pt);
            if (pillar != null && pass == 0) drawPillar(vc, m, cp, pt);
            if (shPos != null && pass == 0) {
                drawShock(bs, m, shPos.subtract(cp), time, pt, l, u);
                float ft = flashAge + pt;   // bola de luz en el cielo
                if (ft < 20) new Plane(vc, m, shPos.subtract(cp), l, u).sprite(0, 0, 260, 0, 1, 0xFFF0FF, Math.max(0, 1 - ft / 20f));
            }
            bs.endBatch(type);
        }
        if (prOn) drawPrisonEyes(bs, m, prPos.subtract(cp), prL, prU, prAge + pt, time);
    }

    /** 1.0.2i: 5 ojos de End Remastered bien distintos (negro, hielo, nether, guardian, maldito); sin el mod, ojo de ender. */
    private static final String[] PR_EYES = {"black_eye", "cold_eye", "nether_eye", "guardian_eye", "cursed_eye"};

    /**
     * 1.0.2i: los ojos van dentro de los circulitos de las 5 puntas de la estrella del sigilo de Chaos Prison y giran con
     * ella (mismos calculos que drawPrison): aparecen con los circulitos y se van con el sigilo.
     */
    private static void drawPrisonEyes(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 o, Vector3f l, Vector3f u, float t, float time) {
        float L = prLife, R = prR;
        float end = sm((t - (L - 24)) / 24f), shrink = 1 - sm((t - (L - 8)) / 8f);
        R *= shrink * (1 + 0.04f * sm(t / 40f));
        if (R < 0.05f) return;
        float spin = time * 0.004f + end * end * (t - (L - 24)) * 0.06f;
        float cr = sm((t - 40) / 14f);
        if (cr <= 0) return;
        boolean er = net.neoforged.fml.ModList.get().isLoaded("endrem");
        for (int i = 0; i < 5; i++) {
            net.minecraft.resources.ResourceLocation tex = er
                    ? net.minecraft.resources.ResourceLocation.fromNamespaceAndPath("endrem", "textures/item/" + PR_EYES[i] + ".png")
                    : net.minecraft.resources.ResourceLocation.withDefaultNamespace("textures/item/ender_eye.png");
            net.minecraft.client.renderer.RenderType type = ClientVfx.textureType(tex);
            Plane p = new Plane(bs.getBuffer(type), m, o, l, u);
            float a = Mth.HALF_PI - spin * 1.5f + i * Mth.TWO_PI / 5;
            p.sprite(Mth.cos(a) * R * 0.86f, Mth.sin(a) * R * 0.86f, R * 0.17f * cr, 0, 1, 0xFFFFFF, cr * (1 - end * 0.3f));
            bs.endBatch(type);
        }
    }

    /** Plano de frente a la camara centrado en o: x hacia la izquierda de la pantalla (l), y hacia arriba (u). */
    private record Plane(VertexConsumer vc, Matrix4f m, Vec3 o, Vector3f l, Vector3f u) {
        void v(float x, float y, float tu, float tv, int c, int a) {
            vc.addVertex(m, (float) o.x + l.x * x + u.x * y, (float) o.y + l.y * x + u.y * y, (float) o.z + l.z * x + u.z * y)
                    .setUv(tu, tv).setColor((c >> 16) & 255, (c >> 8) & 255, c & 255, a).setLight(ClientVfx.FULL_LIGHT);
        }

        /** Cuadro centrado en (cx,cy) con ejes (rx,ry) a la derecha y (ux,uy) arriba (medios lados), franja v0..v1. */
        void quad(float cx, float cy, float rx, float ry, float ux, float uy, float v0, float v1, int c, float a) {
            int al = (int) (Mth.clamp(a, 0f, 1f) * 255);
            if (al <= 0) return;
            v(cx - rx - ux, cy - ry - uy, 0, v1, c, al);
            v(cx + rx - ux, cy + ry - uy, 1, v1, c, al);
            v(cx + rx + ux, cy + ry + uy, 1, v0, c, al);
            v(cx - rx + ux, cy - ry + uy, 0, v0, c, al);
        }

        void sprite(float cx, float cy, float s, float v0, float v1, int c, float a) { quad(cx, cy, s * 0.5f, 0, 0, s * 0.5f, v0, v1, c, a); }

        /** Linea con bordes suaves (textura glow leida de canto). */
        void line(float x0, float y0, float x1, float y1, float w, int c, float a) {
            int al = (int) (Mth.clamp(a, 0f, 1f) * 255);
            if (al <= 0) return;
            float dx = x1 - x0, dy = y1 - y0, len = Mth.sqrt(dx * dx + dy * dy);
            if (len < 1e-4f) return;
            float nx = -dy / len * w * 0.5f, ny = dx / len * w * 0.5f;
            v(x0 - nx, y0 - ny, 0.5f, 0, c, al);
            v(x1 - nx, y1 - ny, 0.5f, 0, c, al);
            v(x1 + nx, y1 + ny, 0.5f, 1, c, al);
            v(x0 + nx, y0 + ny, 0.5f, 1, c, al);
        }

        /** Linea de luz: brillo ancho tenue + nucleo. */
        void glowLine(float x0, float y0, float x1, float y1, float w, float a) {
            line(x0, y0, x1, y1, w * 4.5f, LINE_GLOW, a * 0.28f);
            line(x0, y0, x1, y1, w, LINE, a);
        }

        void circle(float cx, float cy, float r, float w, float a, int seg) {
            for (int i = 0; i < seg; i++) {
                float a0 = i * Mth.TWO_PI / seg, a1 = (i + 1.04f) * Mth.TWO_PI / seg;
                glowLine(cx + Mth.cos(a0) * r, cy + Mth.sin(a0) * r, cx + Mth.cos(a1) * r, cy + Mth.sin(a1) * r, w, a);
            }
        }

        /** Triangulo relleno (color plano: centro de la textura glow). */
        void tri(float x0, float y0, float x1, float y1, float x2, float y2, int c, float a) {
            int al = (int) (Mth.clamp(a, 0f, 1f) * 255);
            if (al <= 0) return;
            v(x0, y0, 0.5f, 0.5f, c, al); v(x1, y1, 0.5f, 0.5f, c, al); v(x2, y2, 0.5f, 0.5f, c, al); v(x2, y2, 0.5f, 0.5f, c, al);
        }

        /** Banda de texto: n letras de la hoja (16 o 32) en circulo de radio r, mirando hacia fuera, giradas "rot". */
        /** glitch >= 0: cada letra cambia rapido entre todas las de la hoja (como el texto "obfuscated" de Minecraft). */
        void text(float cx, float cy, float r, float h, int n, float rot, int sheet, int seed, float a, float glitch) {
            for (int i = 0; i < n; i++) {
                float ang = rot + i * Mth.TWO_PI / n, ca = Mth.cos(ang), sa = Mth.sin(ang);
                int g = glitch < 0 ? Math.floorMod(hash(seed, i), sheet) : Math.floorMod(hash(seed + i, (int) (glitch / 2f + i * 0.37f)), sheet);
                quad(cx + ca * r, cy + sa * r, sa * h * 0.5f, -ca * h * 0.5f, ca * h * 0.5f, sa * h * 0.5f, g / (float) sheet, (g + 1) / (float) sheet, TEXT, a);
            }
        }
    }

    // ============================================================================================ ojo + circulo arcano

    /**
     * pass 0 lineas y halo, 1 runas (banda principal), 2 letras (anillo interior y circulos menores), 3 simbolos, 4 ojo.
     * Cuando salen las alas todo el circulo se cierra hacia el centro y el ojo queda pequeno como corazon de las alas.
     */
    private static void drawEye(Plane p, int pass, float t, float time) {
        float S = eyeSize;
        float grow = sm(t / 24f), end = Mth.clamp((eyeLife - t) / 12f, 0f, 1f);
        float col = wingOn ? sm(wingAge / 30f) : 0f;   // 1.0.2g: las runas se cierran antes (las alas salen 1,5 s antes)   // cierre del circulo al salir las alas
        float k = (1 - col) * end;
        float R = S * 1.05f * (0.35f + 0.65f * (1 - col));
        if (pass == 4) {   // el ojo se apaga del todo al salir las alas: solo quedan las alas
            float es = S * 1.3f * grow * (1 - col);
            if (es > 0.05f) p.sprite(0, 0, es, ((int) (time / 4) & 7) / 8f, (((int) (time / 4) & 7) + 1) / 8f, 0xFFFFFF, end * (1 - col));
            return;
        }
        if (pass == 0) {   // brillo tenue que llega hasta el anillo de runas y se degrada
            float hs = grow * (1 - col);
            p.sprite(0, 0, R * 3.6f * hs, 0, 1, 0x5A14C0, 0.16f * end);   // 1.0.2f: llega al anillo de runas
            p.sprite(0, 0, R * 2.6f * hs, 0, 1, 0x6A1CD0, 0.2f * end);
            p.sprite(0, 0, R * 1.7f * hs, 0, 1, 0x8A2CF0, 0.18f * end);
            p.sprite(0, 0, S * 2.2f * hs, 0, 1, 0xA040FF, 0.22f * end);
        }
        if (k <= 0.01f) return;
        float a1 = sm((t - 8) / 30f) * k, a2 = sm((t - 22) / 30f) * k;
        float rot1 = time * 0.0035f, rot2 = -time * 0.006f;
        float w = S * 0.012f;
        // ---- anillo principal: dos lineas con banda de runas "glitch" y un filo fino por fuera
        if (pass == 0 && a1 > 0) {
            p.circle(0, 0, R, w * 1.4f, a1, 96);
            p.circle(0, 0, R * 0.88f, w, a1, 96);
            p.circle(0, 0, R * 1.04f, w * 0.6f, a1 * 0.7f, 96);
        }
        if (pass == 1 && a1 > 0) p.text(0, 0, R * 0.94f, R * 0.085f, 40, rot1, 16, 11, a1, time);
        // ---- anillo interior con letras, al reves
        if (pass == 0 && a2 > 0) {
            p.circle(0, 0, R * 0.6f, w, a2, 72);
            p.circle(0, 0, R * 0.52f, w, a2, 72);
        }
        if (pass == 2 && a2 > 0) p.text(0, 0, R * 0.56f, R * 0.065f, 30, rot2, 32, 23, a2, -1);
        // ---- estrella interior: siempre del mismo tamano; cada 70 ticks se transmuta (hexagrama -> heptagrama ->
        // octagrama -> eneagrama): la vieja se desvanece girando mientras la nueva aparece en su sitio. Nunca la de 5.
        if (pass == 0 && a2 > 0) {
            float period = 70f, ph = t % period, mix = sm((ph - (period - 18)) / 18f);
            int var = (int) (t / period) % 4;
            float sc = R * 0.5f, rs = time * 0.002f;
            star(p, var, sc, rs + mix * 0.5f, w, a2 * (1 - mix));
            if (mix > 0) star(p, (var + 1) % 4, sc, rs - (1 - mix) * 0.5f, w, a2 * mix);
        }
        // ---- 3 circulos menores que orbitan; aparecen creciendo, se encogen y vuelven con otra runa en el centro
        for (int i = 0; i < 3; i++) {
            float period = 96 + i * 23, env = cycle(t - 40 - i * 15, period, 0) * a1;
            if (t < 40 + i * 15 || env <= 0.01f) continue;
            int cyc = (int) ((t - 40 - i * 15) / period);
            float orb = time * 0.004f + i * Mth.TWO_PI / 3, rr = R * (0.62f + 0.1f * ((hash(i, cyc) & 3) / 3f));
            float cx = Mth.cos(orb) * rr, cy = Mth.sin(orb) * rr, rs = R * 0.27f * env;
            if (pass == 0) { p.circle(cx, cy, rs, w, env, 48); p.circle(cx, cy, rs * 0.8f, w * 0.8f, env, 48); }
            if (pass == 2) p.text(cx, cy, rs * 0.9f, rs * 0.17f, 14, -time * 0.01f + i, 32, 100 + i * 7 + cyc, env, -1);
            if (pass == 1) { int g = Math.floorMod(hash(i + 50, cyc), 16); p.sprite(cx, cy, rs * 0.95f, g / 16f, (g + 1) / 16f, TEXT, env); }
        }
        // ---- circulos pequenos por fuera, cada uno con su ciclo y su runa
        for (int i = 0; i < 6; i++) {
            float period = 60 + i * 13, env = cycle(t - 55, period, i * 29) * a1;
            if (t < 55 || env <= 0.01f) continue;
            int cyc = (int) ((t - 55 + i * 29) / period);
            float orb = -time * 0.0025f + i * Mth.TWO_PI / 6, rr = R * 1.2f;
            float cx = Mth.cos(orb) * rr, cy = Mth.sin(orb) * rr, rs = R * 0.09f * env;
            if (pass == 0) { p.circle(cx, cy, rs, w * 0.7f, env, 28); p.glowLine(Mth.cos(orb) * R * 1.05f, Mth.sin(orb) * R * 1.05f, cx - Mth.cos(orb) * rs, cy - Mth.sin(orb) * rs, w * 0.6f, env * 0.7f); }
            if (pass == 1) { int g = Math.floorMod(hash(i + 90, cyc), 16); p.sprite(cx, cy, rs * 1.3f, g / 16f, (g + 1) / 16f, TEXT, env); }
        }
        // ---- estrellitas de 4 puntas que aparecen y se apagan alrededor
        if (pass == 3) for (int i = 0; i < 28; i++) {
            float period = 34 + Math.floorMod(hash(i, 7), 40), env = cycle(t - 30, period, i * 11);
            if (t < 30 || env <= 0.01f) continue;
            int cyc = (int) ((t - 30 + i * 11) / period), hh = hash(i + 300, cyc);
            float ang = (hh & 1023) / 1024f * Mth.TWO_PI, rr = R * (0.2f + ((hh >>> 10) & 1023) / 1024f * 1.2f);
            float sz = R * (0.08f + ((hh >>> 20) & 15) / 15f * 0.1f) * env;   // 1.0.2f: mas grandes
            p.sprite(Mth.cos(ang) * rr, Mth.sin(ang) * rr, sz, 0, 1, (hh & 1 << 25) != 0 ? 0xFFFFFF : 0xE8C8FF, k * env);
        }
    }

    /** Estrella {n/paso}: 0 hexagrama {6/2}, 1 heptagrama {7/3}, 2 octagrama {8/3}, 3 eneagrama {9/4}. */
    // ============================================================================================ sigilo de Chaos Prison
    private static Vec3 flashPos;

    /** Linea de luz de color: brillo ancho del color + nucleo casi blanco. */
    private static void cLine(Plane p, float x0, float y0, float x1, float y1, float w, int col, float a) {
        p.line(x0, y0, x1, y1, w * 4.5f, col, a * 0.3f);
        p.line(x0, y0, x1, y1, w, ClientVfx.mixColor(col, 0xFFFFFF, 0.65f), a);
    }

    /** Poligono que se dibuja solo: "f" 0..1 es la parte ya trazada (lado a lado). step 2 = estrella {n/2}. */
    private static void poly(Plane p, int n, int step, float r, float rot, float w, int col, float a, float f) {
        if (f <= 0 || a <= 0.01f) return;
        float done = f * n;
        for (int i = 0; i < n && i < done; i++) {
            float k = Math.min(1f, done - i);
            float a0 = rot + i * step * Mth.TWO_PI / n, a1 = rot + (i + 1) * step * Mth.TWO_PI / n;
            float x0 = Mth.cos(a0) * r, y0 = Mth.sin(a0) * r, x1 = Mth.cos(a1) * r, y1 = Mth.sin(a1) * r;
            cLine(p, x0, y0, Mth.lerp(k, x0, x1), Mth.lerp(k, y0, y1), w, col, a);
        }
    }

    /** Circulo que se traza desde arriba como una aguja de reloj. */
    private static void arc(Plane p, float cx, float cy, float r, float w, int col, float a, float f, int seg) {
        if (f <= 0 || a <= 0.01f) return;
        int n = Math.max(1, (int) (seg * Math.min(1f, f)));
        for (int i = 0; i < n; i++) {
            float a0 = Mth.HALF_PI - i * Mth.TWO_PI / seg, a1 = Mth.HALF_PI - (i + 1.05f) * Mth.TWO_PI / seg;
            cLine(p, cx + Mth.cos(a0) * r, cy + Mth.sin(a0) * r, cx + Mth.cos(a1) * r, cy + Mth.sin(a1) * r, w, col, a);
        }
    }

    /**
     * Sigilo de la prision (intro de Chaos Prison), de frente al jugador. Se traza solo (aro, pentagono, estrella de 5
     * puntas, circulos, X de la prision), gira despacio y cada vez mas rapido; en los ultimos 24 ticks late, se ilumina y
     * se cierra hacia el centro; al acabar, fogonazo. pass 0 lineas, 1 runas, 2 letras, 3 destellos.
     */
    private static void drawPrison(Plane p, int pass, float t, float time) {
        float L = prLife, R = prR;
        float end = sm((t - (L - 24)) / 24f), shrink = 1 - sm((t - (L - 8)) / 8f);
        float pulse = 1 + end * 0.25f * Mth.sin(t * 1.6f);
        R *= shrink * (1 + 0.04f * sm(t / 40f)) ;
        if (R < 0.05f) return;
        float k = Math.min(1f, (0.85f + 0.15f * Mth.sin(time * 0.2f)) * pulse);
        float spin = time * 0.004f + end * end * (t - (L - 24)) * 0.06f;   // gira cada vez mas rapido al final
        float w = prR * 0.014f * (1 + end * 0.6f);
        int BLUE = 0x4FA0FF, VIO = 0xA040FF, MAG = 0xFF4FD8, GOLD = 0xFFC24A;
        if (pass == 0) {
            float g = sm(t / 30f);
            p.sprite(0, 0, R * 3.4f * g, 0, 1, 0x2A2AA8, 0.18f * g * k);
            p.sprite(0, 0, R * 2.2f * g, 0, 1, 0x6A30E0, 0.22f * g * k);
            p.sprite(0, 0, R * 0.9f * g, 0, 1, 0xE0D0FF, (0.25f + end * 0.6f) * g);
            // aro doble que se traza solo + filo de fuera
            arc(p, 0, 0, R, w * 1.4f, VIO, k, sm(t / 22f), 120);
            arc(p, 0, 0, R * 0.86f, w, BLUE, k, sm((t - 6) / 22f), 120);
            arc(p, 0, 0, R * 1.08f, w * 0.6f, VIO, k * 0.6f, sm((t - 10) / 26f), 120);
            // pentagono y estrella de 5 puntas (giran en sentidos contrarios)
            poly(p, 5, 1, R * 0.86f, Mth.HALF_PI + spin, w, BLUE, k, sm((t - 14) / 20f));
            poly(p, 5, 2, R * 0.86f, Mth.HALF_PI - spin * 1.5f, w * 1.2f, 0xF0F0FF, k, sm((t - 22) / 22f));
            // circulos interiores
            arc(p, 0, 0, R * 0.33f, w, VIO, k, sm((t - 30) / 16f), 72);
            arc(p, 0, 0, R * 0.26f, w * 0.8f, BLUE, k, sm((t - 34) / 16f), 72);
            // circulitos en las puntas de la estrella
            float cr = sm((t - 40) / 14f);
            for (int i = 0; i < 5 && cr > 0; i++) {
                float a = Mth.HALF_PI - spin * 1.5f + i * Mth.TWO_PI / 5;
                arc(p, Mth.cos(a) * R * 0.86f, Mth.sin(a) * R * 0.86f, R * 0.1f * cr, w * 0.8f, i % 2 == 0 ? MAG : GOLD, k, 1, 32);
            }
            // marcos de los trims (cuadros arriba/derecha/abajo/izquierda y rombos en diagonal) a 0.8 R
            float fr = sm((t - 24) / 18f);
            for (int i = 0; i < 8 && fr > 0 && false; i++) {   // 1.0.2i: sin marcos de trims (ahora 5 ojos en las puntas)
                float a = i * Mth.TWO_PI / 8, cx = Mth.cos(a) * prR * 0.8f * shrink, cy = Mth.sin(a) * prR * 0.8f * shrink;
                poly(new Plane(p.vc(), p.m(), p.o().add(p.l().x * cx + p.u().x * cy, p.l().y * cx + p.u().y * cy, p.l().z * cx + p.u().z * cy), p.l(), p.u()),
                        4, 1, R * 0.11f, i % 2 == 0 ? Mth.PI / 4 : 0, w * 0.8f, i % 2 == 0 ? GOLD : MAG, k * 0.9f, fr);
            }
            // X de la prision en el centro
            float xf = sm((t - 44) / 12f), xr = R * 0.22f * xf;
            if (xf > 0) {
                cLine(p, -xr, -xr, xr, xr, w * 1.6f, 0xFFFFFF, k);
                cLine(p, -xr, xr, xr, -xr, w * 1.6f, 0xFFFFFF, k);
            }
            // rayos magenta y dorados que salen del aro (alternos)
            float rf = sm((t - 52) / 20f);
            for (int i = 0; i < 10 && rf > 0; i++) {
                float a = spin * 0.6f + i * Mth.TWO_PI / 10 + Mth.PI / 10, l0 = R * 1.12f, l1 = R * (1.22f + 0.1f * Mth.sin(time * 0.15f + i)) * rf + l0 * (1 - rf);
                cLine(p, Mth.cos(a) * l0, Mth.sin(a) * l0, Mth.cos(a) * l1, Mth.sin(a) * l1, w * 0.9f, i % 2 == 0 ? MAG : GOLD, k * rf);
            }
        }
        if (pass == 1) {   // banda de runas glitch entre los dos aros
            float ra = sm((t - 18) / 20f) * k;
            if (ra > 0) p.text(0, 0, R * 0.93f, R * 0.07f, 36, -spin * 0.8f, 16, 77, ra, time);
        }
        if (pass == 2) {   // letras en el anillo interior
            float la = sm((t - 36) / 20f) * k;
            if (la > 0) p.text(0, 0, R * 0.295f, R * 0.05f, 20, spin * 2f, 32, 91, la, -1);
        }
        if (pass == 3) {   // destellos en las puntas de la estrella y por el aro
            for (int i = 0; i < 5; i++) {
                float a = Mth.HALF_PI - spin * 1.5f + i * Mth.TWO_PI / 5, tw = 0.6f + 0.4f * Mth.sin(time * 0.3f + i * 2.1f);
                float sa = sm((t - 22 - i * 4) / 10f);
                if (sa > 0) p.sprite(Mth.cos(a) * R * 0.86f, Mth.sin(a) * R * 0.86f, R * (0.16f + end * 0.12f) * tw, 0, 1, 0xFFFFFF, sa * k);
            }
            if (end > 0) p.sprite(0, 0, R * 0.5f * end * pulse, 0, 1, 0xFFFFFF, end);
        }
    }

    private static void star(Plane p, int var, float sc, float rs, float w, float a) {
        if (a <= 0.01f) return;
        int n = new int[]{6, 7, 8, 9}[var], step = new int[]{2, 3, 3, 4}[var];
        for (int i = 0; i < n; i++) {
            float a0 = rs + i * Mth.TWO_PI / n, b0 = rs + ((i + step) % n) * Mth.TWO_PI / n;
            p.glowLine(Mth.cos(a0) * sc, Mth.sin(a0) * sc, Mth.cos(b0) * sc, Mth.sin(b0) * sc, w * 0.9f, a);
        }
    }

    // ============================================================================================ alas de luz

    // 1.0.2f: alas de lineas de luz (como en 1.0.2d) sin cuerpo; ala derecha en unidades de "wingScale" (la izquierda es
    // el espejo exacto): hombro, codo, muneca, puntas de los dedos, raiz
    private static final float[] SH = {0f, 0.12f}, EL = {0.5f, 0.42f}, WR = {0.92f, 0.62f}, ROOT = {0f, -0.25f};   // 1.0.2g: unidas en el centro
    private static final float[][] TIPS = {{1.75f, 0.98f}, {1.72f, 0.36f}, {1.45f, -0.16f}, {1.0f, -0.46f}};

    private static float[] rotAbout(float[] q, float[] c, float ang) {
        float cs = Mth.cos(ang), sn = Mth.sin(ang), x = q[0] - c[0], y = q[1] - c[1];
        return new float[]{c[0] + x * cs - y * sn, c[1] + x * sn + y * cs};
    }

    /** Aleteo lento e igual en las dos alas (sin tambaleo). */
    /** 1.0.2g: plano fijo de las alas (de frente al este, como el circulo visto por la camara): no giran al moverse la camara. */
    private static final Vector3f WING_L = new Vector3f(0, 0, -1), WING_U = new Vector3f(0, 1, 0);

    /** 1.0.2h: aleteo leve (antes 0.28 rad) tras abrirse. */
    private static float flapAt(float w) { return Mth.sin(w * 0.16f) * 0.14f * sm((w - 36) / 16f); }

    /** 1.0.2h: altura extra de las alas al salir volando: +100 bloques en la subida final (curva que acelera). */
    static final float EXTRA_RISE = 100f;
    private static float extraRise(float w) {
        float k = Mth.clamp((w - (wingLife - RISE)) / RISE, 0f, 1f);
        return EXTRA_RISE * k * k;
    }

    /** Punta del dedo mas alto de un ala en el mundo (para la estela), en el plano de frente a la camara. */
    private static Vec3 wingWorld(Vec3 c, float w, int side, Vector3f l, Vector3f u) {
        float ang = flapAt(w);
        float[] tp = rotAbout(rotAbout(TIPS[0], WR, -ang * 0.0625f), SH, ang);
        float px = tp[0] * side * wingScale, py = tp[1] * wingScale;
        return new Vec3(c.x + l.x * px + u.x * py, c.y + l.y * px + u.y * py, c.z + l.z * px + u.z * py);
    }

    /**
     * 1.0.2h: alas hechas de particulas de luz (antes lineas): huesos y borde festoneado = hileras de puntos que titilan,
     * membrana = puntos sueltos que derivan despacio; pase 0 halo suave, pase 3 estrellitas pixeladas (spark4).
     * Ademas sueltan chispas reales del mod (ClientVfx) desde los bordes mientras viven.
     */
    private static void drawWings(Plane p, float w, int pass, float time) {
        float S = wingScale;
        float grow = sm(w / 40f), memb = sm((w - 22) / 26f), end = Mth.clamp((wingLife - w) / 4f, 0f, 1f);
        float ang = flapAt(w);
        float[] el = rotAbout(EL, SH, ang), wr = rotAbout(WR, SH, ang), rt = rotAbout(ROOT, SH, ang * 0.3f);
        float[][] tp = new float[4][];
        for (int i = 0; i < 4; i++) tp[i] = rotAbout(rotAbout(TIPS[i], WR, -ang * 0.25f * (i + 1) / 4f), SH, ang);
        float dot = S * 0.075f;
        for (int side = -1; side <= 1; side += 2) {
            float sx = side * S;
            float ga = Mth.clamp(grow * 2f, 0f, 1f), gb = Mth.clamp(grow * 2f - 1f, 0f, 1f);
            int seed = side * 977;
            seed = dots(p, SH, el, sx, S, ga, end, dot * 1.2f, pass, time, seed, 0xF4E4FF);
            seed = dots(p, el, wr, sx, S, ga, end, dot * 1.2f, pass, time, seed, 0xF4E4FF);
            for (int i = 0; i < 4; i++) seed = dots(p, wr, tp[i], sx, S, gb, end, dot * (i == 0 ? 1.1f : 0.85f), pass, time, seed, i == 0 ? 0xFFE8A8 : 0xE8C8FF);
            // borde festoneado de la membrana
            float ma = memb * end;
            if (ma <= 0.01f) continue;
            for (int i = 0; i < 4; i++) {
                float[] a = tp[i], b = i < 3 ? tp[i + 1] : rt;
                float mx = (a[0] + b[0]) / 2, my = (a[1] + b[1]) / 2, cx = mx + (wr[0] - mx) * 0.3f, cy = my + (wr[1] - my) * 0.3f;
                for (int j = 0; j < 14; j++) {
                    float s2 = j / 14f, q = 1 - s2;
                    float ex = q * q * a[0] + 2 * q * s2 * cx + s2 * s2 * b[0], ey = q * q * a[1] + 2 * q * s2 * cy + s2 * s2 * b[1];
                    pdot(p, ex * sx, ey * S, dot * 0.8f, 0xC070FF, ma, pass, time, seed++);
                }
                // membrana: puntos sueltos entre la muneca y el borde que derivan despacio
                for (int j = 0; j < 22; j++) {
                    int h = hash(seed++, i);
                    float u = (h & 1023) / 1023f, v = ((h >>> 10) & 1023) / 1023f;
                    if (u + v > 1) { u = 1 - u; v = 1 - v; }
                    float ox = wr[0] + (a[0] - wr[0]) * u + (b[0] - wr[0]) * v, oy = wr[1] + (a[1] - wr[1]) * u + (b[1] - wr[1]) * v;
                    oy += Mth.sin(time * 0.07f + j) * 0.012f;
                    pdot(p, ox * sx, oy * S, dot * 0.55f, 0x8A3CE8, ma * 0.7f, pass, time, h);
                }
            }
        }
        // chispas reales que se sueltan de las puntas (una vez por tick, en el pase 3)
        if (pass == 3 && Minecraft.getInstance().level != null && (int) time != lastSpark && end > 0.5f) {
            lastSpark = (int) time;
            var r = Minecraft.getInstance().level.random;
            int side = r.nextBoolean() ? 1 : -1;
            float[] q = tp[r.nextInt(4)];
            Vec3 c = wingPos.add(0, extraRise(w), 0);
            float px = q[0] * side * S, py = q[1] * S;
            ClientVfx.P sp = ClientVfx.add(3, c.x + WING_L.x * px, c.y + py, c.z + WING_L.z * px, r.nextBoolean() ? 0xE8B8FF : 0xFFFFFF, 0.12f, 18 + r.nextInt(14));
            sp.vy = -0.05 - r.nextDouble() * 0.08; sp.vx = (r.nextDouble() - 0.5) * 0.1; sp.vz = (r.nextDouble() - 0.5) * 0.1; sp.drag = 0.95f;
        }
    }

    private static int lastSpark;

    /** 1.0.2h: hilera de puntos de luz de a hasta a+(b-a)*g (un hueso). Devuelve la semilla siguiente. */
    private static int dots(Plane p, float[] a, float[] b, float sx, float S, float g, float al, float size, int pass, float time, int seed, int col) {
        if (g <= 0) return seed;
        float dx = (b[0] - a[0]) * g, dy = (b[1] - a[1]) * g, len = Mth.sqrt(dx * dx * sx * sx + dy * dy * S * S);
        int n = Math.max(2, (int) (len / (size * 0.9f)));
        for (int i = 0; i <= n; i++) {
            float f = i / (float) n;
            pdot(p, (a[0] + dx * f) * sx, (a[1] + dy * f) * S, size, col, al, pass, time, seed + i);
        }
        return seed + n + 1;
    }

    /** 1.0.2h: un punto de las alas: halo (pase 0) o estrellita pixelada que titila (pase 3). */
    private static void pdot(Plane p, float x, float y, float size, int col, float a, int pass, float time, int seed) {
        float tw = 0.6f + 0.4f * Mth.sin(time * 0.35f + (seed & 63) * 0.7f);
        if (pass == 0) p.sprite(x, y, size * 3.2f, 0, 1, col, a * 0.32f * tw);
        else p.sprite(x, y, size * (0.8f + 0.5f * tw), 0, 1, 0xFFFFFF, a * tw);
    }


    /** Estelas de las puntas de las alas al subir: dos hilos de luz que se apagan despues. */
    private static void drawTrails(VertexConsumer vc, Matrix4f m, Vec3 cp, float pt) {
        float fade = trailAge < 0 ? 1f : Math.max(0f, 1f - (trailAge + pt) / 60f);
        for (var tr : java.util.List.of(TRAIL_A, TRAIL_B)) {
            int n = tr.size();
            for (int i = 0; i + 1 < n; i++) {
                float a = fade * (0.35f + 0.65f * (i + 1f) / n);
                ribbon(vc, m, tr.get(i).subtract(cp), tr.get(i + 1).subtract(cp), 2.2f, 0x9A40FF, a * 0.3f);
                ribbon(vc, m, tr.get(i).subtract(cp), tr.get(i + 1).subtract(cp), 0.55f, 0xF4E4FF, a);
            }
        }
    }

    /** Cinta 3D de "a" a "b" (relativas a la camara) de cara a la camara. */
    private static void ribbon(VertexConsumer vc, Matrix4f m, Vec3 a, Vec3 b, float w, int c, float al) {
        Vec3 d = b.subtract(a), n = d.cross(a.add(b).scale(0.5));
        if (n.lengthSqr() < 1e-8) return;
        n = n.normalize().scale(w * 0.5);
        int r = (c >> 16) & 255, g = (c >> 8) & 255, bl = c & 255, aa = (int) (Mth.clamp(al, 0f, 1f) * 255);
        if (aa <= 0) return;
        vc.addVertex(m, (float) (a.x - n.x), (float) (a.y - n.y), (float) (a.z - n.z)).setUv(0.5f, 0).setColor(r, g, bl, aa).setLight(ClientVfx.FULL_LIGHT);
        vc.addVertex(m, (float) (b.x - n.x), (float) (b.y - n.y), (float) (b.z - n.z)).setUv(0.5f, 0).setColor(r, g, bl, aa).setLight(ClientVfx.FULL_LIGHT);
        vc.addVertex(m, (float) (b.x + n.x), (float) (b.y + n.y), (float) (b.z + n.z)).setUv(0.5f, 1).setColor(r, g, bl, aa).setLight(ClientVfx.FULL_LIGHT);
        vc.addVertex(m, (float) (a.x + n.x), (float) (a.y + n.y), (float) (a.z + n.z)).setUv(0.5f, 1).setColor(r, g, bl, aa).setLight(ClientVfx.FULL_LIGHT);
    }

    /** Cilindro de luz tenue (radio 6) hasta el cielo: aparece suave al subir y se apaga despues de la explosion. */
    private static void drawPillar(VertexConsumer vc, Matrix4f m, Vec3 cp, float pt) {
        float in = sm((pillarAge + pt) / 15f), out = pillarOut < 0 ? 1f : 1f - sm((pillarOut + pt) / 70f), a = in * out;
        if (a <= 0) return;
        Vec3 base = pillar.subtract(cp);
        double hx = base.z, hz = -base.x, hl = Math.sqrt(hx * hx + hz * hz);   // horizontal, perpendicular a la vista
        if (hl < 1e-4) return;
        hx /= hl; hz /= hl;
        int segs = 24;
        float H = 700;
        for (int i = 0; i < segs; i++) {
            float y0 = H * i / segs, y1 = H * (i + 1) / segs;
            float f0 = sm(y0 / 25f) * (1 - sm((y0 - 380) / 320f)), f1 = sm(y1 / 25f) * (1 - sm((y1 - 380) / 320f));
            for (int layer = 0; layer < 2; layer++) {
                float r = layer == 0 ? 6f : 2.4f, al = layer == 0 ? 0.16f : 0.2f;
                int c = layer == 0 ? 0xA050FF : 0xF0DCFF;
                int cr = (c >> 16) & 255, cg = (c >> 8) & 255, cb = c & 255;
                int a0 = (int) (Mth.clamp(a * al * f0, 0f, 1f) * 255), a1 = (int) (Mth.clamp(a * al * f1, 0f, 1f) * 255);
                vc.addVertex(m, (float) (base.x - hx * r), (float) base.y + y0, (float) (base.z - hz * r)).setUv(0, 0.5f).setColor(cr, cg, cb, a0).setLight(ClientVfx.FULL_LIGHT);
                vc.addVertex(m, (float) (base.x + hx * r), (float) base.y + y0, (float) (base.z + hz * r)).setUv(1, 0.5f).setColor(cr, cg, cb, a0).setLight(ClientVfx.FULL_LIGHT);
                vc.addVertex(m, (float) (base.x + hx * r), (float) base.y + y1, (float) (base.z + hz * r)).setUv(1, 0.5f).setColor(cr, cg, cb, a1).setLight(ClientVfx.FULL_LIGHT);
                vc.addVertex(m, (float) (base.x - hx * r), (float) base.y + y1, (float) (base.z - hz * r)).setUv(0, 0.5f).setColor(cr, cg, cb, a1).setLight(ClientVfx.FULL_LIGHT);
            }
        }
    }

    // ============================================================================================ onda de la explosion

    private static void drawShock(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 o, float time, float pt, Vector3f l, Vector3f u) {
        float t = shAge + pt, reach = shLife * 0.55f;
        VertexConsumer g = bs.getBuffer(ClientVfx.spriteType("glow", false, true));   // mismo tipo que el pase 0: no cambia de buffer
        float x = (float) o.x, y = (float) o.y, z = (float) o.z;
        flare(new Plane(g, m, o, l, u), t, time);
        // 1.0.2c: 3 ondas de eco detras de la principal, cada una mas tenue, mas lenta y con menos anillos
        for (int w = 3; w >= 0; w--) {
            float delay = w * 7f, slow = 1f + w * 0.28f, dim = w == 0 ? 1f : 0.42f / w;
            float tw = t - delay;
            if (tw <= 0) continue;
            float k = Mth.clamp(tw / (reach * slow), 0f, 1f), front = shR * (1 - (1 - k) * (1 - k) * (1 - k)) * (w == 0 ? 1f : 1f - w * 0.06f);
            float fade = Mth.clamp((shLife + delay - tw * 0.85f - delay) / (shLife * 0.45f), 0f, 1f);
            wave(g, m, x, y, z, front, fade * dim, w == 0 ? 22 : 12 - w * 2, w == 0, time, l, u);
        }
    }

    /**
     * 1.0.2h: destello de estrella en el centro de la explosion (idea de los destellos del mod The Shooting Star, hecho
     * aqui): nucleo blanco, halo morado y 8 rayos finos (4 largos en cruz, 4 cortos en diagonal) que giran muy despacio
     * y se apagan en ~2 s.
     */
    private static void flare(Plane p, float t, float time) {
        float a = t < 2 ? t / 2f : Math.max(0f, 1f - (t - 2) / 40f);
        if (a <= 0) return;
        a = a * a * (3 - 2 * a);
        float rot = time * 0.004f, grow = 1f + t * 0.02f;
        p.sprite(0, 0, 90 * grow, 0, 1, 0xB060FF, a * 0.35f);
        p.sprite(0, 0, 36 * grow, 0, 1, 0xF4E8FF, a * 0.8f);
        p.sprite(0, 0, 12, 0, 1, 0xFFFFFF, a);
        for (int i = 0; i < 8; i++) {
            float ang = rot + i * Mth.PI / 4, len = (i % 2 == 0 ? 260f : 110f) * grow;
            float cx = Mth.cos(ang) * len, cy = Mth.sin(ang) * len;
            p.line(0, 0, cx, cy, i % 2 == 0 ? 7f : 4f, 0xC070FF, a * 0.35f);
            p.line(0, 0, cx, cy, i % 2 == 0 ? 2.2f : 1.4f, 0xFFFFFF, a * 0.9f);
        }
    }

    private static void wave(VertexConsumer g, Matrix4f m, float x, float y, float z, float front, float fade, int n, boolean sparks, float time, Vector3f l, Vector3f u) {
        if (front < 0.5f || fade <= 0) return;
        final int[] COL = {0xF0E0FF, 0xD060FF, 0xFF5CE8, 0x9A3CFF, 0xE89CFF, 0xB04CFF};
        int seg = Mth.clamp((int) (front * 0.5f), 48, 320);
        for (int i = 0; i < n; i++) {
            float f = i / (float) n, r = front * (1 - f * 0.93f);
            float w = (0.35f + r * 0.0045f) * (i == 0 ? 2.6f : 1 - f * 0.5f);
            float a = fade * (float) Math.pow(1 - f, 1.7) * (i == 0 ? 1f : 0.8f);
            int c = COL[i % COL.length];
            annulus(g, m, x, y, z, r, w * 4f, seg, c, a * 0.22f);   // brillo leve
            annulus(g, m, x, y, z, r, w, seg, i == 0 ? 0xFFF4FF : c, a);
        }
        if (!sparks) return;
        for (int j = 0; j < 48; j++) {   // chispas de ambiente en el frente
            float h = Mth.sin(j * 12.9898f) * 43758.547f; h -= Mth.floor(h);
            float a = j / 48f * Mth.TWO_PI + h * 0.4f, rr = front * (0.86f + 0.12f * h);
            float py = (h - 0.5f) * (2 + front * 0.02f) + Mth.sin(time * 0.2f + j) * 0.5f;
            float ss = 0.5f + front * 0.006f;
            bill(g, m, x + Mth.cos(a) * rr, y + py, z + Mth.sin(a) * rr, l, u, ss, ss, 0, 1, j % 3 == 0 ? 0xFFF0A0 : 0xE070FF, 0.7f * fade);
        }
    }

    /** Anillo horizontal de radio r y ancho w; la textura glow se lee de canto (v a lo ancho) para dar bordes suaves. */
    private static void annulus(VertexConsumer vc, Matrix4f m, float x, float y, float z, float r, float w, int seg, int c, float a) {
        int cr = (c >> 16) & 255, cg = (c >> 8) & 255, cb = c & 255, al = (int) (Mth.clamp(a, 0f, 1f) * 255);
        if (al <= 0) return;
        float r0 = Math.max(0, r - w * 0.5f), r1 = r + w * 0.5f;
        for (int i = 0; i < seg; i++) {
            float a0 = i / (float) seg * Mth.TWO_PI, a1 = (i + 1) / (float) seg * Mth.TWO_PI;
            float c0 = Mth.cos(a0), s0 = Mth.sin(a0), c1 = Mth.cos(a1), s1 = Mth.sin(a1);
            vc.addVertex(m, x + c0 * r0, y, z + s0 * r0).setUv(0.5f, 0).setColor(cr, cg, cb, al).setLight(ClientVfx.FULL_LIGHT);
            vc.addVertex(m, x + c1 * r0, y, z + s1 * r0).setUv(0.5f, 0).setColor(cr, cg, cb, al).setLight(ClientVfx.FULL_LIGHT);
            vc.addVertex(m, x + c1 * r1, y, z + s1 * r1).setUv(0.5f, 1).setColor(cr, cg, cb, al).setLight(ClientVfx.FULL_LIGHT);
            vc.addVertex(m, x + c0 * r1, y, z + s0 * r1).setUv(0.5f, 1).setColor(cr, cg, cb, al).setLight(ClientVfx.FULL_LIGHT);
        }
    }

    /** Rectangulo w x h de frente a la camara (l = izquierda, u = arriba), centrado en (x,y,z), franja v0..v1. */
    private static void bill(VertexConsumer vc, Matrix4f m, float x, float y, float z, Vector3f l, Vector3f u, float w, float h, float v0, float v1, int c, float a) {
        int r = (c >> 16) & 255, gg = (c >> 8) & 255, b = c & 255, al = (int) (Mth.clamp(a, 0f, 1f) * 255);
        if (al <= 0) return;
        float lx = l.x * w * 0.5f, ly = l.y * w * 0.5f, lz = l.z * w * 0.5f, ux = u.x * h * 0.5f, uy = u.y * h * 0.5f, uz = u.z * h * 0.5f;
        vc.addVertex(m, x + lx - ux, y + ly - uy, z + lz - uz).setUv(0, v1).setColor(r, gg, b, al).setLight(ClientVfx.FULL_LIGHT);
        vc.addVertex(m, x - lx - ux, y - ly - uy, z - lz - uz).setUv(1, v1).setColor(r, gg, b, al).setLight(ClientVfx.FULL_LIGHT);
        vc.addVertex(m, x - lx + ux, y - ly + uy, z - lz + uz).setUv(1, v0).setColor(r, gg, b, al).setLight(ClientVfx.FULL_LIGHT);
        vc.addVertex(m, x + lx + ux, y + ly + uy, z + lz + uz).setUv(0, v0).setColor(r, gg, b, al).setLight(ClientVfx.FULL_LIGHT);
    }

}
