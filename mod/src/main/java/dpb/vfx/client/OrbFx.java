package dpb.vfx.client;

import com.mojang.blaze3d.vertex.VertexConsumer;
import dpb.vfx.VfxPayload;
import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.client.renderer.RenderType;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.util.Mth;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.client.event.ClientTickEvent;
import net.neoforged.neoforge.client.event.RenderLevelStageEvent;
import org.joml.Matrix4f;
import org.joml.Vector3f;

import java.util.HashMap;
import java.util.Map;

/**
 * DPB mod 1.0.42: orbes de energia dibujados por el mod (texturas orb_* de kit/tools/gen_orb.py, blanco tenido con el color).
 * Estilos (count del paquete ORBFX): 1 STAR (estallido dorado con halo de arcoiris y chispas), 2 BUBBLE (esfera con borde
 * brillante y anillo fino), 3 VORTEX (remolino de capas que giran con lenguas en el borde), 4 WISP (esfera con lenguas de
 * energia que suben), 10 BURST (explosion de un golpe). Cada orbe tiene una clave (tex del paquete): otro paquete con la
 * misma clave lo mueve o lo cambia; life 0 lo apaga. ent >= 0 = sigue a esa entidad (size2 = altura sobre ella).
 * Lo usan: island.RaidChest (orbe que golpea al cofre), island.Relics (aura del fragmento y la estrella), el ojo del final de
 * Set of Fools y ChestFairy (carga del cofre, draw directo). Ejecutor: cliente. Forzar: /dpbvfx orb <clave> <estilo> ...
 */
public final class OrbFx {
    private OrbFx() {}

    public static final int STAR = 1, BUBBLE = 2, VORTEX = 3, WISP = 4, RING = 5, HALO = 6, BURST = 10, SPARK = 11;   // DPB mod 1.0.44: RING, HALO, SPARK
    private static final int FADE = 10;

    private static final class Orb {
        int ent = -1, style, color, life, age, out = -1;
        float size, k, kO, kT, lift;
        Vec3 pos = Vec3.ZERO, prev = Vec3.ZERO;
    }

    private static final Map<String, Orb> ORBS = new HashMap<>();
    private static int n;

    static void init() {
        ClientHub.tick(OrbFx::onTick);
        ClientHub.render(OrbFx::onRender);
    }

    // DPB mod 1.0.42: paquete del servidor: crea, mueve, cambia o apaga (life 0) el orbe de esa clave / ejecutor: cliente
    static void handle(VfxPayload p) {
        String key = p.tex().isEmpty() ? "orb" + (n++) : p.tex();
        Orb o = ORBS.get(key);
        if (p.life() == 0) { if (o != null && o.out < 0) o.out = 0; return; }
        Vec3 at = new Vec3(p.x(), p.y(), p.z());
        if (o == null || o.out >= 0) {
            o = new Orb();
            o.pos = o.prev = at;
            o.k = o.kO = p.speed();
            ORBS.put(key, o);
        } else o.pos = at;                                 // se mueve: el dibujo interpola desde la posicion anterior
        o.ent = p.ent(); o.style = p.count(); o.color = p.color(); o.size = p.size(); o.kT = p.speed(); o.lift = p.size2();
        o.life = p.life() < 0 ? -1 : o.age + p.life();
    }

    private static void onTick(ClientTickEvent.Post e) {
        if (ORBS.isEmpty()) return;
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) { ORBS.clear(); return; }
        if (mc.isPaused()) return;
        ORBS.values().removeIf(o -> {
            o.prev = o.pos;
            o.kO = o.k;
            o.k += (o.kT - o.k) * 0.15f;
            o.age++;
            if (o.life >= 0 && o.age >= o.life && o.out < 0) o.out = 0;
            if (o.out >= 0 && ++o.out > FADE) return true;
            return o.ent >= 0 && mc.level.getEntity(o.ent) == null && o.age > 40;   // la entidad ya no esta
        });
    }

    private static void onRender(RenderLevelStageEvent e) {
        if (ORBS.isEmpty() || e.getStage() != RenderLevelStageEvent.Stage.AFTER_PARTICLES) return;
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) return;
        float pt = e.getPartialTick().getGameTimeDeltaPartialTick(false);
        MultiBufferSource.BufferSource bs = VfxBuffers.get();
        RenderType[] now = new RenderType[1];
        IntroFx.Sink s = (tex, alpha) -> {
            var t = tex.indexOf(':') > 0 ? ClientVfx.textureType(ResourceLocation.parse(tex)) : ClientVfx.spriteType(tex, alpha, true);
            if (now[0] != null && now[0] != t) bs.endBatch(now[0]);
            now[0] = t;
            return bs.getBuffer(t);
        };
        Matrix4f m = e.getPoseStack().last().pose();
        Vec3 cp = e.getCamera().getPosition();
        Vector3f l = e.getCamera().getLeftVector(), u = e.getCamera().getUpVector();
        for (Orb o : ORBS.values()) {
            Vec3 c = o.prev.lerp(o.pos, pt);
            if (o.ent >= 0) {
                Entity en = mc.level.getEntity(o.ent);
                if (en != null) c = en.getPosition(pt).add(0, o.lift, 0);
            }
            float t = o.age + pt, fade = o.out < 0 ? Math.min(1, t / 6f) : 1 - (o.out + pt) / FADE;
            if (o.style == BURST || o.style == SPARK) fade = 1;
            draw(s, m, c.subtract(cp), l, u, o.style, o.color, o.size, t, Mth.lerp(pt, o.kO, o.k), Math.max(0, fade), o.life);
        }
        if (now[0] != null) bs.endBatch(now[0]);
        VfxBuffers.flush();
    }

    private static float rnd(int a, int b) { return (Intro.hash(a, b) >>> 8 & 0xFFFF) / 65535f; }

    /** Cuadro de frente a la camara girado "rot" radianes. */
    private static void spr(Intro.Plane p, float x, float y, float s, float rot, int c, float a) {
        float h = s * 0.5f, cs = Mth.cos(rot) * h, sn = Mth.sin(rot) * h;
        p.quad(x, y, cs, sn, -sn, cs, 0, 1, c, a);
    }

    /** Lengua (orb_wisp) que sale del centro hacia el angulo "an" (en el plano de la pantalla), con base en r0. */
    private static void wisp(Intro.Plane p, float an, float r0, float len, float w, int c, float a) {
        float dx = Mth.cos(an), dy = Mth.sin(an), cx = dx * (r0 + len * 0.5f), cy = dy * (r0 + len * 0.5f);
        // eje "arriba" de la textura = hacia fuera (la punta, v = 0, queda lejos del centro)
        p.quad(cx, cy, -dy * w * 0.5f, dx * w * 0.5f, dx * len * 0.5f, dy * len * 0.5f, 0, 1, c, a);
    }

    /**
     * DPB mod 1.0.42: dibuja un orbe. c = centro relativo a la camara; k = intensidad 0..1 (carga); fade = 0..1; life = vida
     * total (para BURST). Ejecutor: cliente (OrbFx, ChestFairy). Forzar: /dpbvfx orb.
     */
    static void draw(IntroFx.Sink s, Matrix4f m, Vec3 c, Vector3f l, Vector3f u, int style, int color, float size, float t, float k, float fade, int life) {
        if (fade <= 0.01f) return;
        int white = IntroFx.mix(color, 0xFFFFFF, 0.65f);
        switch (style) {
            case STAR -> {   // orbe 3 de "orb recurso": nucleo blanco, rayitas doradas que giran, halo de arcoiris y chispas
                float beat = 0.5f + 0.5f * Mth.sin(t * (0.2f + 0.5f * k)), r = size * (0.55f + 0.45f * k) * (0.94f + 0.06f * beat), a = fade;
                Intro.Plane p = new Intro.Plane(s.get("glow", false), m, c, l, u);
                p.sprite(0, 0, r * 4.2f, 0, 1, color, 0.35f * a);
                p.sprite(0, 0, r * 2.2f, 0, 1, white, 0.6f * a);
                p.sprite(0, 0, r * 1.1f, 0, 1, 0xFFFFFF, a);
                VertexConsumer g = s.get("orb_rays", false);
                p = new Intro.Plane(g, m, c, l, u);
                spr(p, 0, 0, r * 3.4f, t * 0.03f, color, 0.85f * a);
                spr(p, 0, 0, r * 2.6f, -t * 0.045f + 1, white, 0.7f * a);
                p = new Intro.Plane(s.get("orb_flare", false), m, c, l, u);
                spr(p, 0, 0, r * (5.5f + 1.5f * beat), 0.12f * Mth.sin(t * 0.05f), 0xFFFFFF, 0.9f * a);
                spr(p, 0, 0, r * 3f, Mth.PI / 4, white, 0.5f * a);
                p = new Intro.Plane(s.get("glow", false), m, c, l, u);
                float rr = r * 1.55f;                      // halo de arcoiris
                for (int i = 0; i < 36; i++) {
                    float a0 = i * Mth.TWO_PI / 36 + t * 0.02f, a1 = a0 + Mth.TWO_PI / 36 * 1.05f;
                    int hue = Mth.hsvToRgb((i / 36f + t * 0.004f) % 1f, 0.55f, 1f);
                    p.line(Mth.cos(a0) * rr, Mth.sin(a0) * rr, Mth.cos(a1) * rr, Mth.sin(a1) * rr, r * 0.18f, hue, 0.45f * a);
                }
                int nm = 14 + (int) (16 * k);              // chispas doradas que titilan alrededor
                for (int i = 0; i < nm; i++) {
                    float an = rnd(i, 1) * Mth.TWO_PI + t * (0.01f + 0.02f * rnd(i, 2)) * (i % 2 == 0 ? 1 : -1), d = r * (1.2f + 0.9f * rnd(i, 3));
                    float tw = 0.5f + 0.5f * Mth.sin(t * (0.3f + 0.3f * rnd(i, 4)) + i), sz = r * (0.08f + 0.1f * rnd(i, 5)) * (0.6f + tw);
                    float x = Mth.cos(an) * d, y = Mth.sin(an) * d;
                    p.sprite(x, y, sz * 2.4f, 0, 1, color, 0.6f * tw * a);
                    p.sprite(x, y, sz, 0, 1, 0xFFFFFF, tw * a);
                }
            }
            case BUBBLE -> {   // orbe 6 de "orb recurso": esfera con borde brillante, anillo fino y nucleo con destello
                float beat = 0.5f + 0.5f * Mth.sin(t * 0.12f), r = size * (0.9f + 0.08f * beat), a = fade * (0.7f + 0.3f * k);
                Intro.Plane p = new Intro.Plane(s.get("glow", false), m, c, l, u);
                p.sprite(0, 0, r * 3.2f, 0, 1, color, 0.22f * a);
                p.sprite(0, 0, r * 0.9f, 0, 1, white, 0.8f * a);
                p.sprite(0, 0, r * 0.4f, 0, 1, 0xFFFFFF, a);
                p = new Intro.Plane(s.get("orb_shell", false), m, c, l, u);
                spr(p, 0, 0, r * 2.1f, 0, color, 0.9f * a);
                spr(p, 0, 0, r * 2.05f, 0, white, 0.35f * a);
                p = new Intro.Plane(s.get("ring", false), m, c, l, u);
                spr(p, 0, 0, r * (2.9f + 0.15f * beat), t * 0.01f, color, 0.35f * a);
                p = new Intro.Plane(s.get("orb_flare", false), m, c, l, u);
                spr(p, 0, 0, r * 2.4f, t * 0.015f, 0xFFFFFF, 0.75f * a);
                p = new Intro.Plane(s.get("glow", false), m, c, l, u);
                for (int i = 0; i < 7; i++) {             // motas dentro de la esfera
                    float an = rnd(i, 7) * Mth.TWO_PI + t * 0.03f * (0.5f + rnd(i, 8)), d = r * 0.75f * rnd(i, 9);
                    float tw = 0.5f + 0.5f * Mth.sin(t * 0.25f + i * 1.7f);
                    p.sprite(Mth.cos(an) * d, Mth.sin(an) * d, r * 0.14f, 0, 1, 0xFFFFFF, tw * a);
                }
            }
            case VORTEX -> {   // orbe 13 de "orb recurso 2": remolino de capas que giran a distinta velocidad y lenguas en el borde
                float beat = 0.5f + 0.5f * Mth.sin(t * 0.1f), r = size * (0.92f + 0.08f * beat), a = fade * (0.75f + 0.25f * k);
                int deep = IntroFx.mix(color, 0x000000, 0.35f), pale = IntroFx.mix(color, 0xFFFFFF, 0.4f);
                Intro.Plane p = new Intro.Plane(s.get("glow", false), m, c, l, u);
                p.sprite(0, 0, r * 4.4f, 0, 1, deep, 0.3f * a);
                p.sprite(0, 0, r * 2.3f, 0, 1, color, 0.45f * a);
                p = new Intro.Plane(s.get("orb_wisp", false), m, c, l, u);
                for (int i = 0; i < 9; i++) {             // lenguas que salen del borde y giran despacio
                    float an = i * Mth.TWO_PI / 9 + t * 0.012f + 0.3f * Mth.sin(t * 0.05f + i), len = r * (0.7f + 0.5f * (0.5f + 0.5f * Mth.sin(t * 0.13f + i * 2.3f)));
                    wisp(p, an, r * 0.75f, len, r * 0.55f, i % 2 == 0 ? color : pale, 0.5f * a);
                }
                p = new Intro.Plane(s.get("orb_swirl", false), m, c, l, u);
                spr(p, 0, 0, r * 2.4f, t * 0.05f, deep, 0.9f * a);
                spr(p, 0, 0, r * 2.0f, -t * 0.07f + 1.3f, color, 0.85f * a);
                spr(p, 0, 0, r * 1.5f, t * 0.11f + 2.1f, pale, 0.8f * a);
                p = new Intro.Plane(s.get("orb_shell", false), m, c, l, u);
                spr(p, 0, 0, r * 2.2f, 0, color, 0.45f * a);
                p = new Intro.Plane(s.get("glow", false), m, c, l, u);
                p.sprite(0, 0, r * 0.9f, 0, 1, pale, 0.85f * a);
                p.sprite(0, 0, r * 0.35f, 0, 1, 0xFFFFFF, a);
            }
            case WISP -> {   // orbe 4 de "orb recurso 2": esfera con remolino dentro y lenguas de energia que suben y ondean
                float beat = 0.5f + 0.5f * Mth.sin(t * 0.14f), r = size * (0.9f + 0.1f * beat), a = fade * (0.7f + 0.3f * k);
                int pale = IntroFx.mix(color, 0xFFFFFF, 0.5f);
                Intro.Plane p = new Intro.Plane(s.get("glow", false), m, c, l, u);
                p.sprite(0, 0, r * 3.6f, 0, 1, color, 0.3f * a);
                p = new Intro.Plane(s.get("orb_wisp", false), m, c, l, u);
                for (int i = 0; i < 5; i++) {             // suben por encima, cada una con su vaiven
                    float an = Mth.HALF_PI + (i - 2) * 0.32f + 0.22f * Mth.sin(t * 0.09f + i * 1.9f), len = r * (1.6f + 0.9f * (0.5f + 0.5f * Mth.sin(t * 0.07f + i)));
                    wisp(p, an, r * 0.5f, len, r * 0.7f, i % 2 == 0 ? color : pale, 0.55f * a);
                }
                p = new Intro.Plane(s.get("orb_shell", false), m, c, l, u);
                spr(p, 0, 0, r * 2.1f, 0, color, 0.85f * a);
                p = new Intro.Plane(s.get("orb_swirl", false), m, c, l, u);
                spr(p, 0, 0, r * 1.8f, t * 0.06f, pale, 0.7f * a);
                spr(p, 0, 0, r * 1.3f, -t * 0.09f, 0xFFFFFF, 0.45f * a);
                p = new Intro.Plane(s.get("glow", false), m, c, l, u);
                p.sprite(0, 0, r * 1.0f, 0, 1, pale, 0.8f * a);
                p.sprite(0, 0, r * 0.4f, 0, 1, 0xFFFFFF, a);
            }
            case BURST -> {   // explosion: destello, rayitas que se abren y anillo
                float q = life > 0 ? Mth.clamp(t / life, 0, 1) : 1, f = 1 - Intro.sm(q), r = size;
                Intro.Plane p = new Intro.Plane(s.get("glow", false), m, c, l, u);
                p.sprite(0, 0, r * (3 + 4 * q), 0, 1, color, 0.8f * f);
                p.sprite(0, 0, r * 2.5f * f, 0, 1, 0xFFFFFF, f);
                p = new Intro.Plane(s.get("orb_rays", false), m, c, l, u);
                spr(p, 0, 0, r * (2 + 7 * Intro.sm(q)), 0.7f, white, f);
                spr(p, 0, 0, r * (1.5f + 5 * Intro.sm(q)), 2.1f, color, f);
                p = new Intro.Plane(s.get("ring", false), m, c, l, u);
                spr(p, 0, 0, r * (1 + 9 * Intro.sm(q)), 0, color, 0.8f * f);
                p = new Intro.Plane(s.get("orb_flare", false), m, c, l, u);
                spr(p, 0, 0, r * 8 * f, 0, 0xFFFFFF, f);
            }
            case RING -> {   // DPB mod 1.0.44: orbe 17 de "orb recurso": aro fino brillante, interior oscuro con motas que titilan y halo suave
                float beat = 0.5f + 0.5f * Mth.sin(t * 0.13f), r = size * (0.93f + 0.07f * beat), a = fade * (0.75f + 0.25f * k);
                int pale = IntroFx.mix(color, 0xFFFFFF, 0.55f);
                Intro.Plane p = new Intro.Plane(s.get("glow", false), m, c, l, u);
                p.sprite(0, 0, r * 3.3f, 0, 1, color, 0.22f * a);
                p = new Intro.Plane(s.get("ring", false), m, c, l, u);
                spr(p, 0, 0, r * 2.15f, t * 0.01f, color, 0.95f * a);
                spr(p, 0, 0, r * 2.05f, -t * 0.013f, pale, 0.7f * a);
                spr(p, 0, 0, r * (2.5f + 0.2f * beat), 0, color, 0.25f * a);
                p = new Intro.Plane(s.get("glow", false), m, c, l, u);
                for (int i = 0; i < 28; i++) {            // motas dentro del aro y alguna fuera
                    float an = rnd(i, 21) * Mth.TWO_PI + t * 0.008f * (i % 2 == 0 ? 1 : -1), d = r * (i < 24 ? 0.95f * Mth.sqrt(rnd(i, 22)) : 1.15f + 0.3f * rnd(i, 23));
                    float tw = 0.4f + 0.6f * (0.5f + 0.5f * Mth.sin(t * (0.2f + 0.3f * rnd(i, 24)) + i * 2.1f));
                    float x = Mth.cos(an) * d, y = Mth.sin(an) * d, sz = r * (0.05f + 0.07f * rnd(i, 25));
                    p.sprite(x, y, sz * 3, 0, 1, color, 0.5f * tw * a);
                    p.sprite(x, y, sz, 0, 1, 0xFFFFFF, tw * a);
                }
            }
            case HALO -> {   // DPB mod 1.0.44: orbe 2 de "orb recurso": anillos concentricos que giran, nucleo blanco y motas doradas/moradas
                float beat = 0.5f + 0.5f * Mth.sin(t * 0.11f), r = size * (0.92f + 0.08f * beat), a = fade * (0.7f + 0.3f * k);
                int pale = IntroFx.mix(color, 0xFFFFFF, 0.5f), gold = 0xFFC860;
                Intro.Plane p = new Intro.Plane(s.get("glow", false), m, c, l, u);
                p.sprite(0, 0, r * 3.8f, 0, 1, color, 0.25f * a);
                p.sprite(0, 0, r * 1.3f, 0, 1, pale, 0.75f * a);
                p.sprite(0, 0, r * 0.55f, 0, 1, 0xFFFFFF, a);
                p = new Intro.Plane(s.get("ring", false), m, c, l, u);
                for (int i = 0; i < 4; i++) {
                    float rr = r * (1.2f + 0.45f * i + 0.05f * Mth.sin(t * 0.08f + i));
                    spr(p, 0, 0, rr * 2, t * (0.01f + 0.006f * i) * (i % 2 == 0 ? 1 : -1), i % 2 == 0 ? pale : gold, (0.75f - 0.13f * i) * a);
                }
                p = new Intro.Plane(s.get("orb_flare", false), m, c, l, u);
                spr(p, 0, 0, r * (3 + 0.6f * beat), t * 0.01f, 0xFFFFFF, 0.6f * a);
                p = new Intro.Plane(s.get("glow", false), m, c, l, u);
                for (int i = 0; i < 22; i++) {
                    float an = rnd(i, 31) * Mth.TWO_PI + t * (0.01f + 0.015f * rnd(i, 32)), d = r * (1.3f + 1.4f * rnd(i, 33));
                    float tw = 0.5f + 0.5f * Mth.sin(t * 0.3f + i * 1.3f), sz = r * (0.06f + 0.06f * rnd(i, 34));
                    p.sprite(Mth.cos(an) * d, Mth.sin(an) * d, sz * 2.5f, 0, 1, i % 3 == 0 ? color : gold, 0.6f * tw * a);
                    p.sprite(Mth.cos(an) * d, Mth.sin(an) * d, sz, 0, 1, 0xFFFFFF, tw * a);
                }
            }
            case SPARK -> {   // DPB mod 1.0.44: orbe 16 de "orb recurso" como explosion: destello en cruz, nube de chispas que se abre y halo
                float q = life > 0 ? Mth.clamp(t / life, 0, 1) : 1, f = 1 - Intro.sm(q), e = Intro.sm(Math.min(1, q * 1.6f)), r = size;
                Intro.Plane p = new Intro.Plane(s.get("glow", false), m, c, l, u);
                p.sprite(0, 0, r * (2.5f + 4.5f * e), 0, 1, color, 0.55f * f);
                p.sprite(0, 0, r * 2.2f * f, 0, 1, white, 0.9f * f);
                p = new Intro.Plane(s.get("orb_flare", false), m, c, l, u);
                spr(p, 0, 0, r * (6 + 5 * e) * f, 0, 0xFFFFFF, f);
                spr(p, 0, 0, r * (3 + 3 * e) * f, Mth.PI / 4, white, 0.6f * f);
                p = new Intro.Plane(s.get("glow", false), m, c, l, u);
                for (int i = 0; i < 70; i++) {            // chispas que salen y titilan
                    float an = rnd(i, 41) * Mth.TWO_PI, d = r * (0.3f + 3.6f * rnd(i, 42)) * e;
                    float tw = 0.5f + 0.5f * Mth.sin(t * (0.5f + 0.4f * rnd(i, 43)) + i), sz = r * (0.05f + 0.08f * rnd(i, 44));
                    float x = Mth.cos(an) * d, y = Mth.sin(an) * d - r * 0.4f * q * q * rnd(i, 45);
                    p.sprite(x, y, sz * 3, 0, 1, i % 4 == 0 ? 0xFF7AE0 : color, 0.6f * tw * f);
                    p.sprite(x, y, sz, 0, 1, 0xFFFFFF, tw * f);
                }
            }
            default -> {}
        }
    }
}
