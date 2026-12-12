package dpb.vfx.client;

import com.mojang.blaze3d.vertex.VertexConsumer;
import dpb.vfx.VfxPayload;
import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.util.Mth;
import net.minecraft.world.level.levelgen.Heightmap;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.client.event.ClientTickEvent;
import net.neoforged.neoforge.client.event.RenderLevelStageEvent;
import org.joml.Matrix4f;
import org.joml.Vector3f;

import java.util.ArrayList;
import java.util.List;

/**
 * DPB mod 1.0.28: VFX de lineas (sin particulas ni sprites sueltos) para GOLDEN SPEAR, FISSION / FURIOUS FISSION y el laser de
 * TRU.E. Llega por /dpbvfx lines <tipo> <pos> <a> <b> <color> <vida> (VfxPayload.LINES, count = tipo, ent = clave para refrescar).
 * Tipos: spear (lanza dorada: a = largo, b 0 en el aire / 1 clavada; eje = giro del ejecutor), drop (columna de luz de la caida e
 * impacto), mark (marca en el suelo), hex (prisma hexagonal: a = apotema, b = media altura; 0 = solo el contorno), ring (circulo en
 * el suelo de radio a), implode (lineas que convergen), blast (explosion de rayos y ondas), wave (onda expansiva), nova (supernova),
 * tbeam (laser de TRU.E: el servidor busca el choque; colores complementarios de Duo).
 * Ejecutor: cliente. Forzar: /dpb attack golden_spear, ender_fission, furious_fission; el laser en la Chaos Prison (TRU.E).
 */
final class AttackLines {
    private AttackLines() {}

    static final int SPEAR = 0, DROP = 1, MARK = 2, HEX = 3, RING = 4, IMPLODE = 5, BLAST = 6, WAVE = 7, NOVA = 8, TBEAM = 9;
    private static final int GOLD = 0xFFB43D, AMBER = 0xFF8A2A, PALE = 0xFFF2C0, WHITE = 0xFFFFFF;
    private static final int[] NOVA_COLS = {0xFF2619, 0xFF8C19, 0xFFF24D, 0x4D99FF, 0xCC4DFF, 0x4DFFE6, 0xFFFFFF};

    private static final class One { int kind, key, color, age, life, upd, seed; float a, b; Vec3 p, p0, d, d0; double ground = Double.NaN; }
    private static final List<One> LIST = new ArrayList<>();
    private static int seeds;

    // DPB mod 1.0.28: se apunta al repartidor del cliente / ejecutor: cliente (Intro.init) / forzar: -
    static void init() {
        ClientHub.tick(AttackLines::onTick);
        ClientHub.render(AttackLines::onRender);
    }

    private static float sm(float x) { return Intro.sm(x); }
    private static float rnd(int a, int b) { return (Intro.hash(a, b) >>> 8 & 0xFFFF) / 65535f; }

    // DPB mod 1.0.28: alta o refresco (misma clave y tipo: se mueve con interpolacion y se alarga la vida) / ejecutor: cliente
    // (ClientVfx.onPayloads) / forzar: /dpbvfx lines ...
    static void add(VfxPayload pl) {
        int kind = pl.count();
        Vec3 p = new Vec3(pl.x(), pl.y(), pl.z()), d = new Vec3(pl.x2(), pl.y2(), pl.z2());
        if (pl.ent() != 0) for (One o : LIST) if (o.kind == kind && o.key == pl.ent() && (kind != TBEAM || o.b == pl.size2())) {
            float k = Mth.clamp(o.age - o.upd, 0, 1);
            o.p0 = o.p0.lerp(o.p, k); o.d0 = o.d0.lerp(o.d, k); o.p = p; o.d = d; o.upd = o.age;
            o.a = pl.size(); o.b = pl.size2(); o.color = pl.color(); o.life = o.age + Math.max(1, pl.life());
            return;
        }
        if (LIST.size() > 200) return;
        One o = new One();
        o.kind = kind; o.key = pl.ent(); o.color = pl.color(); o.a = pl.size(); o.b = pl.size2(); o.life = Math.max(1, pl.life());
        o.p = o.p0 = p; o.d = o.d0 = d; o.seed = ++seeds * 131;
        LIST.add(o);
    }

    private static int tail(int kind) { return kind == SPEAR || kind == MARK || kind == HEX || kind == TBEAM ? 3 : 0; }

    private static void onTick(ClientTickEvent.Post e) {
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) { LIST.clear(); return; }
        if (mc.isPaused()) return;
        LIST.removeIf(o -> ++o.age >= o.life + tail(o.kind));
    }

    private static void onRender(RenderLevelStageEvent e) {
        if (LIST.isEmpty() || e.getStage() != RenderLevelStageEvent.Stage.AFTER_PARTICLES) return;
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) return;
        MultiBufferSource.BufferSource bs = VfxBuffers.get();
        Matrix4f m = e.getPoseStack().last().pose();
        Vec3 cp = e.getCamera().getPosition();
        Vector3f l = e.getCamera().getLeftVector(), u = e.getCamera().getUpVector();
        float pt = e.getPartialTick().getGameTimeDeltaPartialTick(false), time = (mc.level.getGameTime() % 100000L) + pt;
        VertexConsumer g = bs.getBuffer(ClientVfx.spriteType("glow", false, true)), px = bs.getBuffer(ClientVfx.spriteType("px", false, false));
        for (One o : LIST) {
            float t = o.age + pt, k = Mth.clamp(o.age - o.upd + pt, 0, 1);
            float fade = o.age >= o.life ? 1 - (o.age - o.life + pt) / Math.max(1, tail(o.kind)) : 1;
            if (fade <= 0) continue;
            Vec3 p = o.p0.lerp(o.p, k), d = o.d0.lerp(o.d, k);
            if (Double.isNaN(o.ground) && (o.kind == DROP || o.kind == MARK))
                o.ground = mc.level.getHeight(Heightmap.Types.MOTION_BLOCKING, Mth.floor(p.x), Mth.floor(p.z)) + 0.06;
            switch (o.kind) {
                case SPEAR -> spear(g, px, m, cp, p, d, o, t, fade, time);
                case DROP -> drop(g, px, m, cp, p, o, t);
                case MARK -> mark(g, px, m, cp, new Vec3(p.x, o.ground, p.z), o, t, fade, time);
                case HEX -> hex(g, px, m, cp, p, o, fade, time);
                case RING -> ring(g, px, m, cp, p, o.a, o.color, fade * sm(t / 1.5f));
                case IMPLODE -> implode(g, px, m, cp, p, o, t);
                case BLAST -> blast(g, px, m, cp, l, u, p, o, t);
                case WAVE -> wave(g, px, m, cp, p, o, t);
                case NOVA -> nova(g, px, m, cp, l, u, p, o, t);
                case TBEAM -> tbeam(g, px, m, cp, l, u, p, d, o, fade, time);
                default -> { }
            }
        }
        VfxBuffers.flush();
    }

    // ------------------------------------------------------------------ piezas comunes

    /** Linea con halo: cinta suave ancha (glow) y nucleo fino (px). Puntos en el mundo. */
    private static void line(VertexConsumer g, VertexConsumer px, Matrix4f m, Vec3 cp, Vec3 a, Vec3 b, float w, int halo, int core, float al) {
        if (al <= 0.004f) return;
        Vec3 ra = a.subtract(cp), rb = b.subtract(cp);
        Intro.ribbon(g, m, ra, rb, w * 4f, halo, al * 0.55f);
        Intro.ribbon(px, m, ra, rb, w, core, al);
    }

    /** Circulo horizontal de segmentos de linea. */
    private static void circle(VertexConsumer g, VertexConsumer px, Matrix4f m, Vec3 cp, Vec3 c, float r, float w, int halo, int core, float al, int seg) {
        if (r <= 0.05f || al <= 0.004f) return;
        Vec3 prev = null;
        for (int i = 0; i <= seg; i++) {
            float an = i * Mth.TWO_PI / seg;
            Vec3 q = c.add(Mth.cos(an) * r, 0, Mth.sin(an) * r);
            if (prev != null) line(g, px, m, cp, prev, q, w, halo, core, al);
            prev = q;
        }
    }

    /** Circulo en el plano (e1, e2). */
    private static void loop(VertexConsumer g, VertexConsumer px, Matrix4f m, Vec3 cp, Vec3 c, Vec3 e1, Vec3 e2, float r, float w, int halo, int core, float al, int seg) {
        if (r <= 0.05f || al <= 0.004f) return;
        Vec3 prev = null;
        for (int i = 0; i <= seg; i++) {
            float an = i * Mth.TWO_PI / seg;
            Vec3 q = c.add(e1.scale(Mth.cos(an) * r)).add(e2.scale(Mth.sin(an) * r));
            if (prev != null) line(g, px, m, cp, prev, q, w, halo, core, al);
            prev = q;
        }
    }

    private static Vec3 sphere(int seed, int i) {
        float an = rnd(seed + i, 1) * Mth.TWO_PI, el = rnd(seed + i, 2) * 2 - 1, h = Mth.sqrt(1 - el * el);
        return new Vec3(Mth.cos(an) * h, el, Mth.sin(an) * h);
    }

    private static Intro.Plane bill(VertexConsumer vc, Matrix4f m, Vec3 cp, Vec3 at, Vector3f l, Vector3f u) { return new Intro.Plane(vc, m, at.subtract(cp), l, u); }

    // ------------------------------------------------------------------ GOLDEN SPEAR

    // DPB mod 1.0.28: lanza dorada de lineas: punta en piramide invertida (vertice en p, base de 1,5x1,5 a 1,6) y mango hasta "a"
    // bloques por el eje d; pulsos de luz que corren hacia la punta; clavada (b 1) late mas / ejecutor: cliente / forzar: /dpb attack golden_spear
    private static void spear(VertexConsumer g, VertexConsumer px, Matrix4f m, Vec3 cp, Vec3 p, Vec3 d, One o, float t, float fade, float time) {
        if (d.lengthSqr() < 1e-6) return;
        Vec3 f = d.normalize(), ref = Math.abs(f.y) > 0.95 ? new Vec3(1, 0, 0) : new Vec3(0, 1, 0);
        Vec3 r = f.cross(ref).normalize().scale(0.75), up = r.cross(f).normalize().scale(0.75);
        float a = fade * sm(t / 3f), beat = o.b >= 1 ? 0.75f + 0.25f * Mth.sin(time * 0.35f + o.seed) : 0.9f + 0.1f * Mth.sin(time * 0.8f);
        Vec3 base = p.add(f.scale(1.6)), tail = p.add(f.scale(Math.max(2, o.a)));
        Vec3[] c = {base.add(r).add(up), base.add(r).subtract(up), base.subtract(r).subtract(up), base.subtract(r).add(up)};
        for (int i = 0; i < 4; i++) {
            line(g, px, m, cp, p, c[i], 0.13f, AMBER, GOLD, a * beat);
            line(g, px, m, cp, c[i], c[(i + 1) & 3], 0.13f, AMBER, GOLD, a * beat);
        }
        line(g, px, m, cp, c[0], c[2], 0.07f, AMBER, PALE, a * 0.6f);
        line(g, px, m, cp, c[1], c[3], 0.07f, AMBER, PALE, a * 0.6f);
        line(g, px, m, cp, base, tail, 0.16f, GOLD, PALE, a * beat);
        for (int i = 0; i < 3; i++) {                  // pulsos que bajan por el mango hacia la punta
            float q = 1 - (time * 0.05f + i / 3f) % 1f;
            Vec3 s0 = base.lerp(tail, q), s1 = base.lerp(tail, Math.max(0, q - 0.12f));
            line(g, px, m, cp, s0, s1, 0.24f, GOLD, WHITE, a * Mth.sin(q * Mth.PI));
        }
        for (int i = 0; i < 2; i++) {                  // anillos que giran en la base de la punta
            float an = time * 0.12f * (i == 0 ? 1 : -1);
            Vec3 e1 = r.normalize().scale(Mth.cos(an)).add(up.normalize().scale(Mth.sin(an))), e2 = f.cross(e1);
            loop(g, px, m, cp, base.add(f.scale(0.4 + i * 0.6)), e1, e2, 1.15f - i * 0.25f, 0.05f, AMBER, GOLD, a * 0.55f, 16);
        }
    }

    // DPB mod 1.0.28: caida de la lanza: columna de luz del cielo al suelo que se estrecha, impacto con rayas por el suelo, anillos
    // planos y chispas en linea que suben (14 ticks) / ejecutor: cliente / forzar: /dpb attack golden_spear
    private static void drop(VertexConsumer g, VertexConsumer px, Matrix4f m, Vec3 cp, Vec3 p, One o, float t) {
        float q = t / o.life, a = 1 - sm(q);
        if (a <= 0) return;
        Vec3 gr = new Vec3(p.x, o.ground, p.z), top = new Vec3(p.x, Math.max(o.ground + 6, p.y + 10), p.z);
        line(g, px, m, cp, top, gr, (0.5f * o.a) * (1 - q * 0.8f), GOLD, PALE, a);
        for (int i = 0; i < 3; i++) {
            float k = Mth.clamp(q * 1.6f - i * 0.15f, 0, 1);
            circle(g, px, m, cp, gr.add(0, 0.05 + i * 0.02, 0), 0.6f + 6.5f * sm(k) * o.a, 0.09f, AMBER, i == 0 ? WHITE : GOLD, a * (1 - k), 40);
        }
        for (int i = 0; i < 14; i++) {                 // rayas que corren por el suelo
            float an = (i + rnd(o.seed + i, 3)) / 14f * Mth.TWO_PI, d0 = 0.8f + 7 * sm(q * 1.3f) * o.a, d1 = d0 + 1.5f + 2.5f * rnd(o.seed + i, 4);
            line(g, px, m, cp, gr.add(Mth.cos(an) * d0, 0.08, Mth.sin(an) * d0), gr.add(Mth.cos(an) * d1, 0.08, Mth.sin(an) * d1), 0.08f, AMBER, GOLD, a);
        }
        for (int i = 0; i < 16; i++) {                 // chispas en linea que saltan
            Vec3 dir = sphere(o.seed, i);
            dir = new Vec3(dir.x, Math.abs(dir.y) + 0.4, dir.z).normalize();
            float s = 0.5f + 5 * sm(q * 1.5f) * (0.6f + 0.6f * rnd(o.seed + i, 5));
            Vec3 h = gr.add(dir.scale(s)).add(0, -0.5 * q * q * 6, 0);
            line(g, px, m, cp, h, h.subtract(dir.scale(0.8)), 0.06f, GOLD, i % 3 == 0 ? WHITE : PALE, a);
        }
    }

    // DPB mod 1.0.28: marca dorada donde caera la lanza: circulo que late, cruz que gira y 4 flechas hacia dentro / ejecutor: cliente
    // / forzar: /dpb attack golden_spear
    private static void mark(VertexConsumer g, VertexConsumer px, Matrix4f m, Vec3 cp, Vec3 c, One o, float t, float fade, float time) {
        float a = fade * sm(t / 3f), r = Math.max(0.6f, o.a), pulse = 0.85f + 0.15f * Mth.sin(time * 0.6f);
        circle(g, px, m, cp, c, r * pulse, 0.07f, AMBER, GOLD, a, 28);
        circle(g, px, m, cp, c, r * 0.45f, 0.05f, AMBER, PALE, a * 0.7f, 18);
        float sp = time * 0.08f;
        for (int i = 0; i < 4; i++) {
            float an = sp + i * Mth.HALF_PI, cs = Mth.cos(an), sn = Mth.sin(an);
            line(g, px, m, cp, c.add(cs * r * 0.2, 0.02, sn * r * 0.2), c.add(cs * r * 0.75, 0.02, sn * r * 0.75), 0.05f, AMBER, GOLD, a);
            float in = r * (1.6f - 0.4f * ((time * 0.05f) % 1f));
            line(g, px, m, cp, c.add(cs * in, 0.02, sn * in), c.add(cs * (in - 0.5), 0.02, sn * (in - 0.5)), 0.06f, AMBER, WHITE, a * 0.8f);
        }
    }

    // ------------------------------------------------------------------ FISSION

    private static Vec3[] hexPts(Vec3 c, float ap, double y) {
        float rr = ap * 1.1547f;
        return new Vec3[]{c.add(0, y, -rr), c.add(ap, y, -rr / 2), c.add(ap, y, rr / 2), c.add(0, y, rr), c.add(-ap, y, rr / 2), c.add(-ap, y, -rr / 2)};
    }

    // DPB mod 1.0.28: prisma hexagonal de FISSION de lineas (piso, techo y 6 aristas) con rayos azules que suben por las aristas;
    // b 0 = solo el contorno (anillo que sube de FURIOUS FISSION) con nodos blancos / ejecutor: cliente / forzar: /dpb attack ender_fission
    private static void hex(VertexConsumer g, VertexConsumer px, Matrix4f m, Vec3 cp, Vec3 c, One o, float fade, float time) {
        float w = 0.12f + o.a * 0.008f, beat = 0.8f + 0.2f * Mth.sin(time * 0.9f);
        int col = o.color, core = Duo.mix(col, WHITE, 0.45f);
        if (o.b <= 0) {
            Vec3[] h = hexPts(c, o.a, 0);
            for (int i = 0; i < 6; i++) {
                line(g, px, m, cp, h[i], h[(i + 1) % 6], w * 1.3f, col, core, fade * beat);
                line(g, px, m, cp, h[i].add(0, -0.8, 0), h[i].add(0, 0.8, 0), w, WHITE, WHITE, fade);
            }
            return;
        }
        Vec3[] lo = hexPts(c, o.a, -o.b), hi = hexPts(c, o.a, o.b);
        for (int i = 0; i < 6; i++) {
            line(g, px, m, cp, lo[i], lo[(i + 1) % 6], w, col, core, fade * beat);
            line(g, px, m, cp, hi[i], hi[(i + 1) % 6], w, col, core, fade * beat);
            line(g, px, m, cp, lo[i], hi[i], w, col, core, fade * beat * 0.85f);
            for (int k = 0; k < 2; k++) {              // descargas que suben por la arista
                float q = (time * 0.045f + rnd(o.seed + i, k) + k * 0.5f) % 1f;
                Vec3 s0 = lo[i].lerp(hi[i], q), s1 = lo[i].lerp(hi[i], Math.min(1, q + 0.1f));
                line(g, px, m, cp, s0, s1, w * 1.6f, 0x58C8FF, 0xA0E8FF, fade * Mth.sin(q * Mth.PI));
            }
        }
    }

    // DPB mod 1.0.28: circulo en el suelo (cuenta atras de FISSION, que se cierra) / ejecutor: cliente / forzar: /dpb attack ender_fission
    private static void ring(VertexConsumer g, VertexConsumer px, Matrix4f m, Vec3 cp, Vec3 c, float r, int col, float a) {
        circle(g, px, m, cp, c.add(0, 0.12, 0), r, 0.1f, col, Duo.mix(col, WHITE, 0.35f), a, Math.max(16, (int) (r * 5)));
    }

    // DPB mod 1.0.28: lineas que convergen al centro desde una esfera de radio a / ejecutor: cliente / forzar: /dpb attack ender_fission
    private static void implode(VertexConsumer g, VertexConsumer px, Matrix4f m, Vec3 cp, Vec3 c, One o, float t) {
        for (int i = 0; i < 26; i++) {
            Vec3 dir = sphere(o.seed, i);
            float q = Mth.clamp(t / o.life + rnd(o.seed + i, 6) * 0.3f, 0, 1), d0 = o.a * (1 - q), d1 = d0 + 1.2f + 2 * (1 - q);
            line(g, px, m, cp, c.add(dir.scale(d0)), c.add(dir.scale(d1)), 0.07f, o.color, i % 3 == 0 ? WHITE : Duo.mix(o.color, WHITE, 0.3f), Mth.sin(q * Mth.PI));
        }
    }

    // DPB mod 1.0.28: explosion de lineas: destello, rayos en todas direcciones que salen y frenan, 3 ondas planas y un aro vertical
    // (a = tamano) / ejecutor: cliente / forzar: /dpb attack ender_fission
    private static void blast(VertexConsumer g, VertexConsumer px, Matrix4f m, Vec3 cp, Vector3f l, Vector3f u, Vec3 c, One o, float t) {
        float q = t / o.life, a = 1 - sm(q), s = o.a, fl = 1 - sm(t / 7f);
        int col = o.color, hot = Duo.mix(col, WHITE, 0.5f);
        if (fl > 0) {
            bill(g, m, cp, c, l, u).sprite(0, 0, 16 * s * (1.2f - 0.5f * fl), 0, 1, col, 0.8f * fl);
            bill(g, m, cp, c, l, u).sprite(0, 0, 8 * s * fl, 0, 1, WHITE, fl);
        }
        for (int i = 0; i < 44; i++) {
            Vec3 dir = sphere(o.seed, i);
            float sp = 0.6f + 0.6f * rnd(o.seed + i, 7), d0 = s * 13 * sp * (1 - (float) Math.pow(1 - Math.min(1, q * 1.4f), 3)), len = s * (1.2f + 3.5f * (1 - q)) * sp;
            line(g, px, m, cp, c.add(dir.scale(d0)), c.add(dir.scale(Math.max(0, d0 - len))), 0.06f + 0.05f * s, col, i % 3 == 0 ? WHITE : hot, a);
        }
        for (int i = 0; i < 3; i++) {
            float k = Mth.clamp(q * 1.5f - i * 0.12f, 0, 1);
            circle(g, px, m, cp, c, s * (1 + 16 * sm(k)), 0.09f + 0.05f * s, col, i == 1 ? WHITE : hot, (1 - k) * 0.9f, 48);
        }
        float k = Mth.clamp(q * 1.3f, 0, 1);
        loop(g, px, m, cp, c, new Vec3(l.x(), l.y(), l.z()), new Vec3(0, 1, 0), s * (1 + 11 * sm(k)), 0.08f + 0.04f * s, col, WHITE, (1 - k) * 0.8f, 40);
    }

    // DPB mod 1.0.28: onda expansiva de FURIOUS FISSION: anillos horizontales y dos aros verticales que se abren hasta a, con rayas
    // por el suelo / ejecutor: cliente / forzar: /dpb attack furious_fission
    private static void wave(VertexConsumer g, VertexConsumer px, Matrix4f m, Vec3 cp, Vec3 c, One o, float t) {
        float q = Mth.clamp(t / o.life, 0, 1), a = 1 - sm((q - 0.6f) / 0.4f), r = o.a * sm(q * 0.5f + 0.5f * q);
        int col = o.color, hot = Duo.mix(col, WHITE, 0.5f);
        for (int i = 0; i < 4; i++) circle(g, px, m, cp, c.add(0, (i - 1.5) * 2.2 * q, 0), r * (1 - i * 0.06f), 0.16f, col, i == 0 ? WHITE : hot, a * (1 - i * 0.18f), 72);
        loop(g, px, m, cp, c, new Vec3(1, 0, 0), new Vec3(0, 1, 0), r * 0.8f, 0.14f, col, hot, a * 0.75f, 56);
        loop(g, px, m, cp, c, new Vec3(0, 0, 1), new Vec3(0, 1, 0), r * 0.8f, 0.14f, col, hot, a * 0.75f, 56);
        for (int i = 0; i < 24; i++) {
            float an = (i + rnd(o.seed + i, 8)) / 24f * Mth.TWO_PI, d0 = r * (0.7f + 0.3f * rnd(o.seed + i, 9));
            line(g, px, m, cp, c.add(Mth.cos(an) * d0, 0, Mth.sin(an) * d0), c.add(Mth.cos(an) * (d0 + 4), 0, Mth.sin(an) * (d0 + 4)), 0.1f, col, WHITE, a * 0.8f);
        }
    }

    // DPB mod 1.0.28: supernova de la ultima FURIOUS FISSION (46 ticks, como los marcadores de antes): nucleo que crece y cambia de
    // blanco a naranja y violeta, 60 fragmentos de colores con estela que salen y frenan, 3 anillos de choque inclinados y 2 chorros
    // arriba y abajo / ejecutor: cliente / forzar: /dpb attack furious_fission
    private static void nova(VertexConsumer g, VertexConsumer px, Matrix4f m, Vec3 cp, Vector3f l, Vector3f u, Vec3 c, One o, float t) {
        float q = Mth.clamp(t / o.life, 0, 1), end = 1 - sm((q - 0.7f) / 0.3f), s = Math.max(0.3f, o.a);
        int core = t < 10 ? WHITE : t < 26 ? 0xFFCC33 : 0xCC4DFF;
        bill(g, m, cp, c, l, u).sprite(0, 0, s * (10 + 26 * sm(q * 1.6f)), 0, 1, core, 0.75f * end);
        bill(g, m, cp, c, l, u).sprite(0, 0, s * (5 + 6 * sm(q * 2)), 0, 1, WHITE, end);
        for (int i = 0; i < 60; i++) {
            Vec3 dir = sphere(o.seed, i);
            float d = s * (t <= 8 ? t * 3.2f : t <= 22 ? 25.6f + (t - 8) * 1.6f : 48 + (t - 22) * 0.6f), tl = Math.min(d, s * (t <= 8 ? 9 : t <= 22 ? 5 : 2.5f));
            int col = NOVA_COLS[i % 7];
            line(g, px, m, cp, c.add(dir.scale(d)), c.add(dir.scale(d - tl)), 0.1f, col, Duo.mix(col, WHITE, 0.4f), end);
        }
        for (int i = 0; i < 3; i++) {
            double an = i * Math.PI / 3 + 0.4;
            Vec3 ax = new Vec3(Math.cos(an), 0.2 * (i - 1), Math.sin(an)).normalize(), e1 = ax.cross(new Vec3(0, 1, 0)).normalize(), e2 = ax.cross(e1);
            loop(g, px, m, cp, c, e1.add(e2.scale(0.15)).normalize(), e2, s * 2.6f * t, 0.15f, NOVA_COLS[i * 2], WHITE, end * (1 - q), 64);
        }
        for (int k = -1; k <= 1; k += 2) {
            float d = s * 3.5f * t;
            line(g, px, m, cp, c.add(0, k * Math.max(0, d - 18 * s), 0), c.add(0, k * d, 0), 0.5f * s, 0xE060FF, WHITE, end);
        }
    }

    // ------------------------------------------------------------------ TRU.E

    // DPB mod 1.0.28: laser de TRU.E de p a d (el choque lo calcula el servidor): halo y cuerpo de una pareja complementaria de Duo,
    // nucleo blanco, helice de dos hebras (un color cada una), pulsos que corren y estallido en el choque / ejecutor: cliente /
    // forzar: el ataque laser de TRU.E en la Chaos Prison
    private static void tbeam(VertexConsumer g, VertexConsumer px, Matrix4f m, Vec3 cp, Vector3f l, Vector3f u, Vec3 a, Vec3 b, One o, float fade, float time) {
        Vec3 dv = b.subtract(a);
        double len = dv.length();
        if (len < 0.5) return;
        float dx = time / 70f + o.b * 2.5f, w = Math.max(0.2f, o.a) * (0.9f + 0.1f * Mth.sin(time * 1.9f)), al = fade * Mth.clamp(o.age / 2f + 0.5f, 0, 1);
        int ca = Duo.at(dx, 0), cb = Duo.at(dx, 1);
        Vec3 ra = a.subtract(cp), rb = b.subtract(cp);
        Intro.ribbon(g, m, ra, rb, w * 3.4f, cb, al * 0.45f);
        Intro.ribbon(g, m, ra, rb, w * 1.6f, ca, al * 0.8f);
        Intro.ribbon(px, m, ra, rb, w * 0.55f, Duo.mix(ca, WHITE, 0.5f), al);
        Intro.ribbon(px, m, ra, rb, w * 0.22f, WHITE, al);
        Vec3 dn = dv.scale(1 / len), ref = Math.abs(dn.y) > 0.9 ? new Vec3(1, 0, 0) : new Vec3(0, 1, 0);
        Vec3 e1 = dn.cross(ref).normalize(), e2 = dn.cross(e1).normalize();
        int steps = (int) Math.min(160, len * 1.5);
        for (int h = 0; h < 2; h++) {
            Vec3 prev = null;
            for (int i = 0; i <= steps; i++) {
                double s = i * len / steps, an = s * 0.9 - time * 0.5 + h * Math.PI;
                Vec3 q = a.add(dn.scale(s)).add(e1.scale(Math.cos(an) * w * 0.9)).add(e2.scale(Math.sin(an) * w * 0.9));
                if (prev != null) Intro.ribbon(px, m, prev.subtract(cp), q.subtract(cp), 0.07f, h == 0 ? ca : cb, al * 0.9f);
                prev = q;
            }
        }
        for (int i = 0; i < 4; i++) {                  // pulsos que corren hacia el choque
            double q = ((time * 0.06 + i / 4.0) % 1.0) * len;
            Vec3 s0 = a.add(dn.scale(q)), s1 = a.add(dn.scale(Math.min(len, q + 3)));
            line(g, px, m, cp, s0, s1, w * 0.5f, i % 2 == 0 ? ca : cb, WHITE, al);
        }
        float beat = 0.7f + 0.3f * Mth.sin(time * 1.3f);
        bill(g, m, cp, b, l, u).sprite(0, 0, w * 9 * beat, 0, 1, cb, al * 0.7f);
        bill(g, m, cp, b, l, u).sprite(0, 0, w * 4 * beat, 0, 1, WHITE, al * 0.9f);
        bill(g, m, cp, a, l, u).sprite(0, 0, w * 5, 0, 1, ca, al * 0.6f);
        for (int i = 0; i < 10; i++) {                 // rayas que saltan del choque
            Vec3 dir = sphere(o.seed + (int) (time / 3), i);
            float q = (time * 0.15f + i * 0.1f) % 1f;
            Vec3 s0 = b.add(dir.scale(0.3 + q * 3.5)), s1 = b.add(dir.scale(0.3 + q * 3.5 + 0.9));
            line(g, px, m, cp, s0, s1, 0.05f, i % 2 == 0 ? ca : cb, WHITE, al * (1 - q));
        }
    }
}
