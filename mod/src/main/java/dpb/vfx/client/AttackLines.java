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
 * DPB mod 1.0.32: xcut (X gigante de UGLY IMPACT: a = largo de cada tajo, plano vertical de lado a lado del ejecutor) y sqboom
 * (onda expansiva cuadrada que explota: a = medio lado, alineada con el giro del ejecutor).
 * DPB mod 1.0.33: inkx (X dibujada a pincel de UGLY IMPACT: a = largo de cada trazo), charge (carga de FISSION: a = escala, vida =
 * duracion de la carga), crown (corona de CORONA SHOTGUN: a = radio), zap (impacto electrico de un tridente: a = tamano), atom (atomo
 * del disparo de la Chaos Prison: a = tamano) y uiring (aviso de UGLY IMPACT: a = radio, b = radio final del anillo que se cierra).
 * En todos: color = principal; el segundo color es su complementario (Duo.comp). Sin sprites de particulas pixeladas.
 * Ejecutor: cliente. Forzar: /dpb attack golden_spear, ender_fission, furious_fission; el laser en la Chaos Prison (TRU.E).
 */
final class AttackLines {
    private AttackLines() {}

    static final int SPEAR = 0, DROP = 1, MARK = 2, HEX = 3, RING = 4, IMPLODE = 5, BLAST = 6, WAVE = 7, NOVA = 8, TBEAM = 9, XCUT = 10, SQBOOM = 11,
            INKX = 12, CHARGE = 13, CROWN = 14, ZAP = 15, ATOM = 16, UIRING = 17,   // DPB mod 1.0.33
            FLARE = 18, EYE = 19,   // DPB mod 1.0.34
            PDOME = 20;   // DPB mod 1.0.44: explosion de la intro de Prime
    private static final int GOLD = 0xFFB43D, AMBER = 0xFF8A2A, PALE = 0xFFF2C0, WHITE = 0xFFFFFF;
    private static final int[] NOVA_COLS = {0xFF2619, 0xFF8C19, 0xFFF24D, 0x4D99FF, 0xCC4DFF, 0x4DFFE6, 0xFFFFFF};

    private static final class One { int kind, key, color, age, life, upd, seed; float a, b; Vec3 p, p0, d, d0; double ground = Double.NaN; double[] gh; }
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
        if (kind == FLARE) flareEmbers(p, o.a, o.color);
    }

    private static int tail(int kind) { return kind == SPEAR || kind == MARK || kind == HEX || kind == TBEAM || kind == ATOM || kind == CROWN || kind == UIRING ? 3 : 0; }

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
                case XCUT -> xcut(g, px, m, cp, l, u, p, d, o, t);
                case SQBOOM -> sqboom(g, px, m, cp, l, u, p, d, o, t);
                case INKX -> inkx(g, px, m, cp, l, u, p, d, o, t);
                case CHARGE -> charge(g, px, m, cp, l, u, p, o, t, time);
                case CROWN -> crown(g, px, m, cp, l, u, p, o, fade, time);
                case ZAP -> zap(g, px, m, cp, l, u, p, o, t);
                case ATOM -> atom(g, px, m, cp, l, u, p, o, fade, time);
                case UIRING -> uiring(g, px, m, cp, p, o, t, fade, time);
                case FLARE -> flare(bs, g, m, cp, l, u, p, o, t);
                case EYE -> eye(g, px, m, cp, l, u, p, o, fade, time);
                case PDOME -> pdome(g, px, m, cp, l, u, p, o, t, time);
                default -> { }
            }
        }
        VfxBuffers.flush();
    }

    // ------------------------------------------------------------------ DPB mod 1.0.34: llamarada

    // DPB mod 1.0.34: brasas redondas que salen disparadas al nacer la llamarada / ejecutor: cliente (add) / forzar: /dpbvfx lines flare ~ ~ ~ 7 1.2 ff5a00 16
    private static void flareEmbers(Vec3 p, float h, int col) {
        var r = Minecraft.getInstance().level == null ? null : Minecraft.getInstance().level.random;
        if (r == null) return;
        for (int i = 0; i < 18; i++) {
            double an = r.nextDouble() * Math.PI * 2, v = 0.05 + r.nextDouble() * 0.12;
            var q = ClientVfx.add(8, p.x, p.y + 0.3, p.z, i % 3 == 0 ? 0xFFF2B0 : col, 0.1f + r.nextFloat() * 0.08f, 14 + r.nextInt(14));
            q.vx = Math.cos(an) * v; q.vz = Math.sin(an) * v; q.vy = 0.25 + r.nextDouble() * 0.3 * Math.max(1, h / 6); q.drag = 0.93f; q.grav = 0.012f; q.round = true;
        }
    }

    // DPB mod 1.0.34: LLAMARADA (lines flare): a = alto, b = ancho. Columna de lenguas de fuego (textura flame animada, 8 fotogramas)
    // que se retuercen hacia arriba, nucleo blanco, halo y onda en el suelo; sube en 4 ticks y se apaga al final. Sin particulas
    // cuadradas / ejecutor: cliente / forzar: /dpbvfx lines flare ~ ~ ~ 7 1.2 ff5a00 16
    private static void flare(MultiBufferSource.BufferSource bs, VertexConsumer g, Matrix4f m, Vec3 cp, Vector3f l, Vector3f u, Vec3 p, One o, float t) {
        float L = o.life, rise = sm(t / 4f), out = 1 - sm((t - L * 0.55f) / (L * 0.45f)), H = o.a * rise * (0.7f + 0.3f * out), W = Math.max(0.4f, o.b);
        if (out <= 0.01f) return;
        int hot = IntroFx.mix(o.color, 0xFFF2B0, 0.6f);
        Vec3 c = p.subtract(cp);
        // onda y destello en el suelo
        float q = Mth.clamp(t / 10f, 0, 1);
        Intro.annulus(g, m, (float) c.x, (float) c.y + 0.05f, (float) c.z, W * (0.8f + 2.6f * sm(q)), W * 0.5f * (1 - q), 32, o.color, 0.8f * (1 - q));
        new Intro.Plane(g, m, c.add(0, 0.4, 0), l, u).sprite(0, 0, W * 5 * out, 0, 1, o.color, 0.55f * out);
        // halo a lo largo de la columna
        for (int i = 0; i < 4; i++) new Intro.Plane(g, m, c.add(0, H * (i + 0.5) / 4, 0), l, u).sprite(0, 0, W * (3.2f - i * 0.5f), 0, 1, o.color, 0.3f * out);
        // lenguas de fuego
        VertexConsumer fl = bs.getBuffer(ClientVfx.spriteType("flame", false, false));
        final int N = 12, frames = 8;
        for (int i = 0; i < N; i++) {
            float k = (i + 0.5f) / N, y = H * k, sz = W * (2.2f - 1.5f * k) * (0.85f + 0.3f * rnd(o.seed + i, 1));
            float sw = t * 0.6f + i * 0.9f, ox = Mth.cos(sw) * W * 0.35f * k, oz = Mth.sin(sw) * W * 0.35f * k;
            int fi = Math.floorMod((int) (t / 1.5f) + i * 3, frames);
            float v0 = (float) fi / frames, v1 = (float) (fi + 1) / frames, h = sz * 0.5f, al = out * (k < 0.85f ? 1 : (1 - k) / 0.15f);
            int col = k < 0.35f ? hot : k < 0.7f ? o.color : IntroFx.mix(o.color, 0x3A0000, 0.3f);
            Vec3 e = c.add(ox, y, oz);
            fl.addVertex(m, (float) (e.x - l.x() * h - u.x() * h), (float) (e.y - l.y() * h - u.y() * h), (float) (e.z - l.z() * h - u.z() * h)).setUv(1, v1).setColor(col >> 16 & 255, col >> 8 & 255, col & 255, (int) (al * 255)).setLight(ClientVfx.FULL_LIGHT);
            fl.addVertex(m, (float) (e.x + l.x() * h - u.x() * h), (float) (e.y + l.y() * h - u.y() * h), (float) (e.z + l.z() * h - u.z() * h)).setUv(0, v1).setColor(col >> 16 & 255, col >> 8 & 255, col & 255, (int) (al * 255)).setLight(ClientVfx.FULL_LIGHT);
            fl.addVertex(m, (float) (e.x + l.x() * h + u.x() * h), (float) (e.y + l.y() * h + u.y() * h), (float) (e.z + l.z() * h + u.z() * h)).setUv(0, v0).setColor(col >> 16 & 255, col >> 8 & 255, col & 255, (int) (al * 255)).setLight(ClientVfx.FULL_LIGHT);
            fl.addVertex(m, (float) (e.x - l.x() * h + u.x() * h), (float) (e.y - l.y() * h + u.y() * h), (float) (e.z - l.z() * h + u.z() * h)).setUv(1, v0).setColor(col >> 16 & 255, col >> 8 & 255, col & 255, (int) (al * 255)).setLight(ClientVfx.FULL_LIGHT);
        }
        // nucleo blanco que sube
        Intro.ribbon(g, m, c.add(0, 0.2, 0), c.add(0, H * 0.75, 0), W * 0.9f * out, hot, 0.7f * out);
        Intro.ribbon(g, m, c.add(0, 0.2, 0), c.add(0, H * 0.5, 0), W * 0.35f * out, 0xFFFFFF, 0.9f * out);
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
        boolean tint = o.color != WHITE;   // DPB mod 1.0.33: con color (FISSION normal) usa ese color y su complementario
        int ca = o.color, cb = Duo.comp(o.color);
        int[] cols = tint ? new int[]{ca, cb, Duo.mix(ca, WHITE, 0.4f), Duo.mix(cb, WHITE, 0.4f), ca, cb, WHITE} : NOVA_COLS;
        int core = t < 10 ? WHITE : t < 26 ? (tint ? Duo.mix(ca, WHITE, 0.5f) : 0xFFCC33) : (tint ? cb : 0xCC4DFF);
        bill(g, m, cp, c, l, u).sprite(0, 0, s * (10 + 26 * sm(q * 1.6f)), 0, 1, core, 0.75f * end);
        bill(g, m, cp, c, l, u).sprite(0, 0, s * (5 + 6 * sm(q * 2)), 0, 1, WHITE, end);
        for (int i = 0; i < 60; i++) {
            Vec3 dir = sphere(o.seed, i);
            float d = s * (t <= 8 ? t * 3.2f : t <= 22 ? 25.6f + (t - 8) * 1.6f : 48 + (t - 22) * 0.6f), tl = Math.min(d, s * (t <= 8 ? 9 : t <= 22 ? 5 : 2.5f));
            int col = cols[i % 7];
            line(g, px, m, cp, c.add(dir.scale(d)), c.add(dir.scale(d - tl)), 0.1f, col, Duo.mix(col, WHITE, 0.4f), end);
        }
        for (int i = 0; i < 3; i++) {
            double an = i * Math.PI / 3 + 0.4;
            Vec3 ax = new Vec3(Math.cos(an), 0.2 * (i - 1), Math.sin(an)).normalize(), e1 = ax.cross(new Vec3(0, 1, 0)).normalize(), e2 = ax.cross(e1);
            loop(g, px, m, cp, c, e1.add(e2.scale(0.15)).normalize(), e2, s * 2.6f * t, 0.15f, cols[i * 2], WHITE, end * (1 - q), 64);
        }
        for (int k = -1; k <= 1; k += 2) {
            float d = s * 3.5f * t;
            line(g, px, m, cp, c.add(0, k * Math.max(0, d - 18 * s), 0), c.add(0, k * d, 0), 0.5f * s, tint ? cb : 0xE060FF, WHITE, end);
        }
    }

    // DPB mod 1.0.44: explosion de la intro de Prime (capturas/prime explosion intro.png): cupula violeta que se hincha hasta radio a
    // con el borde electrico (zigzag que tiembla), meridianos tenues, 3 orbitas rosas que la cruzan, nucleo de anillo naranja con
    // pinchos y chispas que salen disparadas; se apaga en el ultimo 35 % de la vida / ejecutor: cliente (compat/sp_drop) /
    // forzar: /dpbvfx lines pdome ~ ~ ~ 18 0 b04cff 60
    private static void pdome(VertexConsumer g, VertexConsumer px, Matrix4f m, Vec3 cp, Vector3f l, Vector3f u, Vec3 c, One o, float t, float time) {
        float q = Mth.clamp(t / Math.max(1, o.life), 0, 1), end = 1 - sm((q - 0.65f) / 0.35f), R = Math.max(1, o.a) * (0.15f + 0.85f * sm(t / 12f));
        int vio = o.color, pink = 0xFF4FC8, hot = Duo.mix(vio, WHITE, 0.5f), org = 0xFF8A2A;
        float fl = 1 - sm(t / 8f);
        bill(g, m, cp, c, l, u).sprite(0, 0, R * 2.6f, 0, 1, vio, 0.28f * end);
        if (fl > 0) bill(g, m, cp, c, l, u).sprite(0, 0, R * 3f, 0, 1, WHITE, 0.9f * fl);
        Vec3 el = new Vec3(l.x(), l.y(), l.z()), eu = new Vec3(u.x(), u.y(), u.z());
        final int SEG = 72;                                    // borde de la cupula de frente a la camara, en zigzag
        Vec3 prev = null;
        int fr = (int) (time * 0.7f);
        for (int i = 0; i <= SEG; i++) {
            float an = i * Mth.TWO_PI / SEG, j = i == SEG ? 0 : (rnd(i + fr * 97, 51) * 2 - 1) * 0.045f;
            Vec3 qv = c.add(el.scale(Mth.cos(an) * R * (1 + j))).add(eu.scale(Mth.sin(an) * R * (1 + j)));
            if (prev != null) line(g, px, m, cp, prev, qv, 0.09f * R / 8, vio, hot, end);
            prev = qv;
        }
        for (int i = 0; i < 6; i++) {                          // meridianos y paralelos tenues
            double an = i * Math.PI / 6 + time * 0.004;
            loop(g, px, m, cp, c, new Vec3(Math.cos(an), 0, Math.sin(an)), new Vec3(0, 1, 0), R, 0.03f, vio, hot, 0.35f * end, 40);
        }
        for (int k = -2; k <= 2; k++) {
            float y = k * 0.3f, r = R * Mth.sqrt(1 - y * y);
            circle(g, px, m, cp, c.add(0, y * R, 0), r, 0.03f, vio, hot, 0.3f * end, 40);
        }
        for (int i = 0; i < 3; i++) {                          // orbitas rosas que la cruzan (arcos que giran)
            double an = time * 0.03 + i * 2.1, tilt = 0.35 + 0.3 * i;
            Vec3 e1 = new Vec3(Math.cos(an), Math.sin(tilt) * 0.3, Math.sin(an)).normalize(), e2 = e1.cross(new Vec3(Math.sin(tilt), Math.cos(tilt), 0)).normalize();
            float rr = R * (1.25f + 0.15f * i);
            Vec3 pv = null;
            for (int k = 0; k <= 40; k++) {
                double b = time * 0.08 * (i % 2 == 0 ? 1 : -1) + k * Math.PI * 1.3 / 40;
                Vec3 qv = c.add(e1.scale(Math.cos(b) * rr)).add(e2.scale(Math.sin(b) * rr));
                if (pv != null) line(g, px, m, cp, pv, qv, 0.12f * (0.3f + 0.7f * Mth.sin(k * Mth.PI / 40)), pink, WHITE, end);
                pv = qv;
            }
        }
        float cr = R * 0.17f;                                  // nucleo: anillo naranja con pinchos de energia
        loop(g, px, m, cp, c, el, eu, cr, 0.16f * R / 8, org, 0xFFE070, end, 40);
        loop(g, px, m, cp, c, el, eu, cr * 1.35f, 0.05f, vio, hot, 0.8f * end, 40);
        for (int i = 0; i < 28; i++) {
            float an = i * Mth.TWO_PI / 28 + time * 0.05f, len = cr * (0.25f + 0.35f * rnd(i + fr * 13, 52));
            Vec3 dv = el.scale(Mth.cos(an)).add(eu.scale(Mth.sin(an)));
            line(g, px, m, cp, c.add(dv.scale(cr * 1.05f)), c.add(dv.scale(cr * 1.05f + len)), 0.03f, vio, WHITE, end);
        }
        bill(g, m, cp, c, l, u).sprite(0, 0, cr * 3f, 0, 1, org, 0.5f * end);
        for (int i = 0; i < 80; i++) {                         // chispas que salen disparadas
            Vec3 dir = sphere(o.seed, i);
            float sp = 0.5f + rnd(o.seed + i, 53), d = (R * 0.2f + t * sp * 0.9f) % (R * 1.6f), tl = Math.min(d, 0.8f + 1.4f * sp);
            line(g, px, m, cp, c.add(dir.scale(d)), c.add(dir.scale(d - tl)), 0.035f, i % 3 == 0 ? pink : vio, WHITE, end);
        }
    }

    // ------------------------------------------------------------------ UGLY IMPACT

    /** DPB mod 1.0.32: cuadrado de lado 2r en el plano (e1, e2). */
    private static void square(VertexConsumer g, VertexConsumer px, Matrix4f m, Vec3 cp, Vec3 c, Vec3 e1, Vec3 e2, float r, float w, int halo, int core, float al) {
        if (r <= 0.05f || al <= 0.004f) return;
        Vec3[] k = {c.add(e1.scale(r)).add(e2.scale(r)), c.add(e1.scale(-r)).add(e2.scale(r)), c.add(e1.scale(-r)).add(e2.scale(-r)), c.add(e1.scale(r)).add(e2.scale(-r))};
        for (int i = 0; i < 4; i++) line(g, px, m, cp, k[i], k[(i + 1) % 4], w, halo, core, al);
    }

    /** DPB mod 1.0.32: ejes horizontales del giro d: {delante, izquierda}. */
    private static Vec3[] axes(Vec3 d) {
        Vec3 f = new Vec3(d.x, 0, d.z);
        f = f.lengthSqr() < 1e-6 ? new Vec3(0, 0, 1) : f.normalize();
        return new Vec3[]{f, new Vec3(f.z, 0, -f.x)};
    }

    // DPB mod 1.0.32: X gigante del choque de UGLY IMPACT: 2 tajos de lineas que se abren desde el centro en 4 ticks (blanco que
    // pasa al color), tajos finos paralelos con retraso, destello en las puntas y chispas que saltan de los cortes; se apaga en el
    // ultimo 40 % de la vida / ejecutor: cliente / forzar: /dpb attack ugly_impact
    private static void xcut(VertexConsumer g, VertexConsumer px, Matrix4f m, Vec3 cp, Vector3f l, Vector3f u, Vec3 c, Vec3 d, One o, float t) {
        Vec3 left = axes(d)[1], up = new Vec3(0, 1, 0);
        float q = Mth.clamp(t / o.life, 0, 1), al = 1 - sm((q - 0.6f) / 0.4f), grow = sm(t / 4f), h = o.a * 0.5f * grow, hot = 1 - sm(t / 10f);
        int col = o.color, mid = Duo.mix(col, WHITE, 0.45f + 0.5f * hot);
        float fl = 1 - sm(t / 6f);
        if (fl > 0) {
            bill(g, m, cp, c, l, u).sprite(0, 0, o.a * 0.9f * (1.3f - 0.5f * fl), 0, 1, col, 0.7f * fl);
            bill(g, m, cp, c, l, u).sprite(0, 0, o.a * 0.4f * fl, 0, 1, WHITE, fl);
        }
        for (int s = -1; s <= 1; s += 2) {
            Vec3 dir = left.scale(s).add(up).normalize(), nrm = left.scale(-s).add(up).normalize();
            float w = 0.3f + 0.25f * hot;
            line(g, px, m, cp, c.subtract(dir.scale(h)), c.add(dir.scale(h)), w, col, mid, al);
            line(g, px, m, cp, c.subtract(dir.scale(h * 0.97)), c.add(dir.scale(h * 0.97)), w * 0.4f, WHITE, WHITE, al * (0.5f + 0.5f * hot));
            for (int k = -1; k <= 1; k += 2) {   // tajos finos paralelos
                float g2 = sm((t - 2) / 5f), h2 = o.a * 0.42f * g2, off = 0.9f + 0.6f * q;
                Vec3 cc = c.add(nrm.scale(k * off));
                line(g, px, m, cp, cc.subtract(dir.scale(h2)), cc.add(dir.scale(h2)), 0.09f, col, Duo.mix(col, WHITE, 0.5f), al * 0.8f * g2);
            }
            for (int e = -1; e <= 1; e += 2) {   // destello en las puntas
                Vec3 tip = c.add(dir.scale(e * h));
                bill(g, m, cp, tip, l, u).sprite(0, 0, 2.2f + 2f * hot, 0, 1, col, 0.6f * al);
                bill(g, m, cp, tip, l, u).sprite(0, 0, 1f + hot, 0, 1, WHITE, 0.8f * al);
            }
            for (int i = 0; i < 14; i++) {   // chispas que saltan del corte
                float r0 = rnd(o.seed + i * 7 + s, 11) * 2 - 1, sp = 0.5f + rnd(o.seed + i + s * 31, 12);
                Vec3 at = c.add(dir.scale(r0 * h)), out = nrm.scale(rnd(o.seed + i, 13) < 0.5f ? -1 : 1);
                float dd = sp * 6 * sm(q * 1.5f), ln = 0.6f + 1.4f * (1 - q);
                line(g, px, m, cp, at.add(out.scale(dd)), at.add(out.scale(Math.max(0, dd - ln))), 0.05f, col, WHITE, al * (1 - q));
            }
        }
    }

    // DPB mod 1.0.32: onda expansiva cuadrada de UGLY IMPACT que simula una explosion: destello, 3 cuadrados en el suelo que se
    // abren hasta a con retraso, muro cuadrado que sube y cae, columna de fuego en el centro, rayos de metralla que acaban en el
    // borde del cuadrado y esquinas que estallan / ejecutor: cliente / forzar: /dpb attack ugly_impact
    private static void sqboom(VertexConsumer g, VertexConsumer px, Matrix4f m, Vec3 cp, Vector3f l, Vector3f u, Vec3 c, Vec3 d, One o, float t) {
        Vec3[] ax = axes(d);
        Vec3 f = ax[0], s = ax[1], up = new Vec3(0, 1, 0), base = c.add(0, 0.15, 0);
        float q = Mth.clamp(t / o.life, 0, 1), a = 1 - sm((q - 0.5f) / 0.5f), R = o.a;
        int col = o.color, hot = Duo.mix(col, WHITE, 0.5f), fire = Duo.mix(col, 0xFFB070, 0.5f);
        float fl = 1 - sm(t / 6f);
        if (fl > 0) {
            bill(g, m, cp, c.add(0, 2, 0), l, u).sprite(0, 0, R * 2.2f * (1.2f - 0.4f * fl), 0, 1, fire, 0.8f * fl);
            bill(g, m, cp, c.add(0, 2, 0), l, u).sprite(0, 0, R * fl, 0, 1, WHITE, fl);
        }
        for (int i = 0; i < 3; i++) {
            float k = Mth.clamp(q * 1.6f - i * 0.15f, 0, 1), r = R * (0.08f + 0.92f * (1 - (1 - k) * (1 - k) * (1 - k)));
            square(g, px, m, cp, base, f, s, r, 0.2f - i * 0.04f, i == 0 ? fire : col, i == 1 ? WHITE : hot, (1 - k) * (1 - k * 0.3f));
        }
        float kw = Mth.clamp(q * 1.6f, 0, 1), rw = R * (0.08f + 0.92f * (1 - (1 - kw) * (1 - kw) * (1 - kw))), hw = 4.5f * Mth.sin(Mth.PI * Math.min(1, q * 1.3f));
        if (hw > 0.05f) {   // muro cuadrado
            Vec3 top = base.add(0, hw, 0);
            square(g, px, m, cp, top, f, s, rw * 0.97f, 0.1f, col, hot, a * 0.8f);
            for (int i = 0; i < 4; i++) {
                float sx = i % 2 == 0 ? 1 : -1, sz = i < 2 ? 1 : -1;
                Vec3 cn = f.scale(sx * rw).add(s.scale(sz * rw));
                line(g, px, m, cp, base.add(cn), top.add(cn.scale(0.97)), 0.12f, col, WHITE, a);
                for (int j = 1; j <= 3; j++) {   // rayas verticales a lo largo de cada lado
                    Vec3 sd = f.scale(sx * rw * (1 - j * 0.5f)).add(s.scale(sz * rw));
                    Vec3 sd2 = f.scale(sx * rw).add(s.scale(sz * rw * (1 - j * 0.5f)));
                    line(g, px, m, cp, base.add(sd), base.add(sd).add(0, hw * 0.7f, 0), 0.07f, col, hot, a * 0.6f);
                    line(g, px, m, cp, base.add(sd2), base.add(sd2).add(0, hw * 0.7f, 0), 0.07f, col, hot, a * 0.6f);
                }
            }
        }
        float hc = 12 * sm(q * 2.2f);   // columna de fuego
        for (int i = 0; i < 4; i++) {
            float an = i * Mth.HALF_PI + 0.785f, rr = 0.6f + 1.4f * q;
            Vec3 o2 = f.scale(Mth.cos(an) * rr).add(s.scale(Mth.sin(an) * rr));
            line(g, px, m, cp, base.add(o2), base.add(o2).add(up.scale(hc)), 0.25f * (1 - q) + 0.05f, fire, WHITE, a);
        }
        for (int i = 0; i < 40; i++) {   // metralla hasta el borde del cuadrado
            float an = (i + rnd(o.seed + i, 14)) / 40f * Mth.TWO_PI, ca = Mth.cos(an), sa = Mth.sin(an), edge = 1f / Math.max(Math.abs(ca), Math.abs(sa));
            float el = rnd(o.seed + i, 15) * 0.6f, k = Mth.clamp(q * (1.3f + 0.5f * rnd(o.seed + i, 16)), 0, 1);
            Vec3 dir = f.scale(ca).add(s.scale(sa)).add(up.scale(el / edge));
            float d0 = R * edge * (1 - (1 - k) * (1 - k)), ln = 1 + 3 * (1 - k);
            line(g, px, m, cp, base.add(dir.scale(d0)), base.add(dir.scale(Math.max(0, d0 - ln))), 0.06f, col, i % 3 == 0 ? WHITE : hot, (1 - k) * 0.9f);
        }
        float kc = Mth.clamp((q - 0.25f) / 0.45f, 0, 1);   // esquinas que estallan al llegar
        if (kc > 0 && kc < 1) for (int i = 0; i < 4; i++) {
            Vec3 cn = base.add(f.scale((i % 2 == 0 ? 1 : -1) * R)).add(s.scale((i < 2 ? 1 : -1) * R)).add(0, 0.6, 0);
            bill(g, m, cp, cn, l, u).sprite(0, 0, 3 + 5 * kc, 0, 1, fire, 0.7f * (1 - kc));
            bill(g, m, cp, cn, l, u).sprite(0, 0, 1.5f + 2 * kc, 0, 1, WHITE, 0.9f * (1 - kc));
        }
    }

        // ------------------------------------------------------------------ DPB mod 1.0.33

    /** Rayo quebrado de a a b (n tramos, desvio j) con la semilla dada. */
    private static void bolt(VertexConsumer g, VertexConsumer px, Matrix4f m, Vec3 cp, Vec3 a, Vec3 b, int seed, int n, float j, float w, int halo, int core, float al) {
        Vec3 dv = b.subtract(a);
        if (dv.lengthSqr() < 1e-4 || al <= 0.004f) return;
        Vec3 f = dv.normalize(), ref = Math.abs(f.y) > 0.9 ? new Vec3(1, 0, 0) : new Vec3(0, 1, 0);
        Vec3 e1 = f.cross(ref).normalize(), e2 = f.cross(e1);
        Vec3 prev = a;
        for (int i = 1; i <= n; i++) {
            float k = i / (float) n, amp = i == n ? 0 : j * Mth.sin(k * Mth.PI);
            Vec3 q = a.add(dv.scale(k)).add(e1.scale((rnd(seed + i, 21) * 2 - 1) * amp)).add(e2.scale((rnd(seed + i, 22) * 2 - 1) * amp));
            line(g, px, m, cp, prev, q, w, halo, core, al);
            prev = q;
        }
    }

    // DPB mod 1.0.33: X de UGLY IMPACT DIBUJADA A PINCEL: dos trazos a mano (el primero de arriba-izquierda a abajo-derecha en 6 ticks,
    // el segundo cruzado empezando en el tick 4), curvos y con temblor de la mano, grosor que aprieta al empezar y acaba en punta,
    // cerdas secas (lineas finas con huecos), punta del pincel brillante mientras dibuja y salpicaduras al levantar el pincel; luego
    // late y se borra a trozos desde las puntas / ejecutor: cliente / forzar: /dpb attack ugly_impact
    private static void inkx(VertexConsumer g, VertexConsumer px, Matrix4f m, Vec3 cp, Vector3f l, Vector3f u, Vec3 c, Vec3 d, One o, float t) {
        Vec3 left = axes(d)[1], up = new Vec3(0, 1, 0);
        float q = Mth.clamp(t / o.life, 0, 1), gone = Mth.clamp((q - 0.55f) / 0.45f, 0, 1), h = o.a * 0.5f, hot = 1 - sm((t - 8) / 10f);
        int ca = o.color, cb = Duo.comp(o.color), ink = Duo.mix(ca, WHITE, 0.25f + 0.5f * hot);
        final int N = 30;
        for (int s = 0; s < 2; s++) {
            float t0 = s == 0 ? 0 : 4, dur = 6, draw = Mth.clamp((t - t0) / dur, 0, 1);
            if (draw <= 0) continue;
            draw = 1 - (1 - draw) * (1 - draw);
            float sx = s == 0 ? 1 : -1, bend = (rnd(o.seed + s, 31) - 0.5f) * o.a * 0.12f;
            Vec3[] pt = new Vec3[N + 1];
            float[] wd = new float[N + 1];
            for (int i = 0; i <= N; i++) {
                float k = i / (float) N, x = sx * h * (1 - 2 * k), y = h * (1 - 2 * k), side = bend * 4 * k * (1 - k);
                float jit = (rnd(o.seed + s * 97 + i, 32) - 0.5f) * 0.35f + Mth.sin(k * 9 + o.seed) * 0.12f;
                Vec3 nrm = left.scale(-sx * 0.7071).add(up.scale(0.7071));
                pt[i] = c.add(left.scale(x)).add(up.scale(y)).add(nrm.scale(side + jit));
                float press = Math.min(1, k * 6f), tip = (float) Math.pow(1 - k, 0.7);
                wd[i] = o.a * 0.035f * (0.35f + 0.65f * press) * (0.25f + 0.75f * tip) * (0.85f + 0.3f * rnd(o.seed + i, 33));
            }
            int shown = Math.max(1, (int) (draw * N));
            for (int i = 0; i < shown; i++) {
                float k = (i + 0.5f) / N, edge = Math.abs(k - 0.5f) * 2;   // se borra desde las puntas
                if (gone > 0 && edge > 1 - gone * 1.1f + rnd(o.seed + i + s * 50, 34) * 0.25f) continue;
                float al = 1 - gone * 0.6f, w = wd[i] * (1 + 0.6f * hot);
                line(g, px, m, cp, pt[i], pt[i + 1], w, ca, ink, al);
                for (int b = 0; b < 3; b++) {   // cerdas secas
                    if (rnd(o.seed + i * 3 + b, 35 + s) < 0.28f) continue;
                    Vec3 off = left.scale(-sx * 0.7071).add(up.scale(0.7071)).scale((b - 1) * w * 2.2f);
                    line(g, px, m, cp, pt[i].add(off), pt[i + 1].add(off), w * 0.22f, cb, Duo.mix(cb, WHITE, 0.4f), al * 0.75f);
                }
            }
            if (draw < 1) {   // punta del pincel
                Vec3 tip = pt[shown];
                bill(g, m, cp, tip, l, u).sprite(0, 0, 3.5f, 0, 1, ca, 0.7f);
                bill(g, m, cp, tip, l, u).sprite(0, 0, 1.4f, 0, 1, WHITE, 0.95f);
            } else {
                float sp = Mth.clamp((t - t0 - dur) / 10f, 0, 1);   // salpicaduras al levantar el pincel
                if (sp < 1) for (int i = 0; i < 9; i++) {
                    Vec3 end = pt[N], dir = left.scale(sx * (rnd(o.seed + i, 36) - 0.3)).add(up.scale(-(rnd(o.seed + i, 37) - 0.2))).normalize();
                    float dd = 0.6f + 3.2f * sm(sp) * rnd(o.seed + i, 38), sz = 0.12f + 0.2f * rnd(o.seed + i, 39);
                    Vec3 a0 = end.add(dir.scale(dd));
                    line(g, px, m, cp, a0, a0.add(dir.scale(sz * 2)), sz, ca, ink, 1 - sp);
                }
            }
        }
        float fl = 1 - sm((t - 9) / 6f);   // destello cuando se cruzan los dos trazos
        if (t >= 9 && fl > 0) {
            bill(g, m, cp, c, l, u).sprite(0, 0, o.a * 0.7f * (1.3f - 0.4f * fl), 0, 1, cb, 0.6f * fl);
            bill(g, m, cp, c, l, u).sprite(0, 0, o.a * 0.3f * fl, 0, 1, WHITE, fl);
        }
    }

    // DPB mod 1.0.33: CARGA de FISSION (toda la vida = la carga): nucleo que crece y tiembla cada vez mas, rayas de energia que caen
    // al centro cada vez mas deprisa, 3 orbitas inclinadas que giran y se cierran, chispas quebradas que saltan del nucleo y, en el
    // ultimo 15 %, parpadeo blanco antes de la explosion / ejecutor: cliente / forzar: /dpb attack ender_fission
    private static void charge(VertexConsumer g, VertexConsumer px, Matrix4f m, Vec3 cp, Vector3f l, Vector3f u, Vec3 cpos, One o, float t, float time) {
        float q = Mth.clamp(t / o.life, 0, 1), s = Math.max(0.3f, o.a), late = Mth.clamp((q - 0.85f) / 0.15f, 0, 1);
        int ca = o.color, cb = Duo.comp(o.color), hot = Duo.mix(ca, WHITE, 0.5f);
        float shake = 0.04f + 0.45f * q * q;
        Vec3 core = cpos.add((rnd((int) time, 41) - 0.5f) * shake, (rnd((int) time, 42) - 0.5f) * shake, (rnd((int) time, 43) - 0.5f) * shake);
        float flick = late > 0 ? 0.6f + 0.4f * Mth.sin(time * 2.6f) : 1, grow = s * (0.8f + 4.5f * sm(q));
        bill(g, m, cp, core, l, u).sprite(0, 0, grow * 3.2f, 0, 1, cb, 0.35f * flick);
        bill(g, m, cp, core, l, u).sprite(0, 0, grow * 1.9f, 0, 1, ca, 0.7f * flick);
        bill(g, m, cp, core, l, u).sprite(0, 0, grow * (0.9f + 0.5f * late), 0, 1, WHITE, Math.min(1, 0.7f + late));
        float speed = 0.02f + 0.06f * q;
        for (int i = 0; i < 34; i++) {   // energia que cae al centro
            Vec3 dir = sphere(o.seed, i);
            float k = (time * speed + rnd(o.seed + i, 44)) % 1f, R = s * 16 * (1 - k), len = s * (1.2f + 3 * (1 - k));
            line(g, px, m, cp, cpos.add(dir.scale(R)), cpos.add(dir.scale(Math.max(grow * 0.5f, R - len))), 0.05f + 0.04f * s, i % 2 == 0 ? ca : cb, i % 4 == 0 ? WHITE : hot, Mth.sin(k * Mth.PI) * (0.4f + 0.6f * q));
        }
        for (int i = 0; i < 3; i++) {   // orbitas
            double an = time * (0.08 + 0.2 * q) * (i % 2 == 0 ? 1 : -1) + i * 2.1;
            Vec3 ax = new Vec3(Math.cos(i * 2.1), 0.6 + 0.4 * i, Math.sin(i * 2.1)).normalize(), ref = new Vec3(0, 1, 0).cross(ax).normalize(), r2 = ax.cross(ref);
            Vec3 e1 = ref.scale(Math.cos(an)).add(r2.scale(Math.sin(an))), e2 = ax.cross(e1);
            float R = grow * (2.2f - 0.9f * late) + s * 1.5f;
            loop(g, px, m, cp, core, e1, e2, R, 0.05f + 0.04f * s, i == 1 ? cb : ca, WHITE, 0.55f + 0.4f * q, 40);
            Vec3 el = core.add(e1.scale(R * Math.cos(time * 0.4))).add(e2.scale(R * Math.sin(time * 0.4)));
            bill(g, m, cp, el, l, u).sprite(0, 0, 1.2f * s, 0, 1, WHITE, 0.9f);
        }
        int nb = 1 + (int) (q * 5);   // chispas quebradas
        for (int i = 0; i < nb; i++) {
            int sd = o.seed + (int) (time / 2) * 13 + i * 7;
            Vec3 dir = sphere(sd, 3);
            bolt(g, px, m, cp, core, core.add(dir.scale(grow * (1.5f + 2.5f * rnd(sd, 45)))), sd, 6, 0.5f * s, 0.05f, cb, WHITE, 0.9f * flick);
        }
        if (late > 0) circle(g, px, m, cp, cpos, grow * (3.5f - 2.5f * late), 0.12f, cb, WHITE, late, 48);
    }

    // DPB mod 1.0.33: CORONA de CORONA SHOTGUN sobre el dragon: aro que gira, 6 puntas de lineas (triangulos) que suben y bajan,
    // arcos electricos de punta a punta en el color complementario y un segundo aro que late / ejecutor: cliente / forzar:
    // /dpb attack corona_shotgun
    // DPB mod 1.0.34: AURA DEL OJO del final de Set of Fools: halo que late, 3 aros inclinados que giran, motas en orbita; b >= 1
    // haces que entran (absorbe), b >= 2 rayos que salen. a = radio. Se refresca con la misma clave (el ojo) / ejecutor: cliente /
    // forzar: /dpbvfx lines eye ~ ~ ~ 1.5 2 9e1cf2 20
    private static void eye(VertexConsumer g, VertexConsumer px, Matrix4f m, Vec3 cp, Vector3f l, Vector3f u, Vec3 c, One o, float fade, float time) {
        float R = Math.max(0.5f, o.a), al = fade * sm(o.age / 6f), beat = 0.5f + 0.5f * Mth.sin(time * (0.12f + 0.08f * o.b));
        int ca = o.color, cb = Duo.comp(o.color), hot = Duo.mix(ca, WHITE, 0.5f);
        bill(g, m, cp, c, l, u).sprite(0, 0, R * (3.2f + 0.8f * beat), 0, 1, ca, 0.35f * al);
        bill(g, m, cp, c, l, u).sprite(0, 0, R * (1.5f + 0.3f * beat), 0, 1, hot, 0.55f * al);
        bill(g, m, cp, c, l, u).sprite(0, 0, R * 0.7f, 0, 1, WHITE, 0.6f * al);
        for (int k = 0; k < 3; k++) {                       // aros inclinados
            float tilt = 0.5f + k * 0.55f, spin = time * (0.03f + 0.015f * k) + k * 2.1f, rr = R * (1.7f + 0.35f * k);
            Vec3 prev = null;
            for (int j = 0; j <= 36; j++) {
                float an = j * Mth.TWO_PI / 36;
                double x = Mth.cos(an) * rr, y = Mth.sin(an) * rr * Mth.sin(tilt), z = Mth.sin(an) * rr * Mth.cos(tilt);
                Vec3 v = c.add(x * Mth.cos(spin) - z * Mth.sin(spin), y, x * Mth.sin(spin) + z * Mth.cos(spin));
                if (prev != null) line(g, px, m, cp, prev, v, 0.05f, k == 1 ? cb : ca, WHITE, al * (0.5f + 0.3f * beat));
                prev = v;
            }
            float ma = spin * 3;                            // una mota recorre cada aro
            double x = Mth.cos(ma) * rr, y = Mth.sin(ma) * rr * Mth.sin(tilt), z = Mth.sin(ma) * rr * Mth.cos(tilt);
            Vec3 mv = c.add(x * Mth.cos(spin) - z * Mth.sin(spin), y, x * Mth.sin(spin) + z * Mth.cos(spin));
            bill(g, m, cp, mv, l, u).sprite(0, 0, 0.7f, 0, 1, k == 1 ? cb : ca, 0.8f * al);
            bill(g, m, cp, mv, l, u).sprite(0, 0, 0.25f, 0, 1, WHITE, al);
        }
        if (o.b >= 1) for (int i = 0; i < 18; i++) {        // absorbe: haces que entran
            float ph = (rnd(o.seed + i, 1) + time * (0.03f + 0.02f * rnd(o.seed + i, 2))) % 1f;
            int cyc = (int) (rnd(o.seed + i, 1) + time * (0.03f + 0.02f * rnd(o.seed + i, 2)));
            float an = rnd(o.seed + i * 7 + cyc, 3) * Mth.TWO_PI, el = (rnd(o.seed + i * 7 + cyc, 4) - 0.5f) * 2.4f, r = R * (5 * (1 - ph) + 0.6f);
            Vec3 d = new Vec3(Mth.cos(an) * Mth.cos(el), Mth.sin(el), Mth.sin(an) * Mth.cos(el));
            line(g, px, m, cp, c.add(d.scale(r)), c.add(d.scale(r + R * (0.6 + ph))), 0.06f, i % 2 == 0 ? ca : cb, WHITE, al * Mth.sin(ph * Mth.PI));
        }
        if (o.b >= 2) {                                     // rayos que salen
            int fr = (int) (time / 2);
            for (int i = 0; i < 4; i++) {
                float an = rnd(o.seed + fr * 13, i) * Mth.TWO_PI, el = (rnd(o.seed + fr * 13, i + 9) - 0.5f) * 2;
                Vec3 d = new Vec3(Mth.cos(an) * Mth.cos(el), Mth.sin(el), Mth.sin(an) * Mth.cos(el));
                bolt(g, px, m, cp, c.add(d.scale(R * 0.6)), c.add(d.scale(R * (2.5 + 1.5 * rnd(o.seed + fr, i + 20)))), o.seed + fr * 17 + i, 6, 0.35f, 0.035f, cb, WHITE, al * 0.8f);
            }
        }
    }

    private static void crown(VertexConsumer g, VertexConsumer px, Matrix4f m, Vec3 cp, Vector3f l, Vector3f u, Vec3 c, One o, float fade, float time) {
        float R = Math.max(1, o.a), al = fade * sm(o.age / 4f), rot = time * 0.07f;
        int ca = o.color, cb = Duo.comp(o.color), hot = Duo.mix(ca, WHITE, 0.45f);
        circle(g, px, m, cp, c, R, 0.14f, ca, hot, al, 48);
        circle(g, px, m, cp, c.add(0, -0.35, 0), R * (0.92f + 0.05f * Mth.sin(time * 0.5f)), 0.07f, cb, WHITE, al * 0.6f, 40);
        Vec3[] tips = new Vec3[6];
        for (int i = 0; i < 6; i++) {
            float an = rot + i * Mth.TWO_PI / 6, w = 0.32f, hgt = 2.3f + 0.4f * Mth.sin(time * 0.3f + i);
            Vec3 b0 = c.add(Mth.cos(an - w) * R, 0, Mth.sin(an - w) * R), b1 = c.add(Mth.cos(an + w) * R, 0, Mth.sin(an + w) * R);
            Vec3 tip = c.add(Mth.cos(an) * R * 1.04, hgt, Mth.sin(an) * R * 1.04);
            tips[i] = tip;
            line(g, px, m, cp, b0, tip, 0.1f, ca, hot, al);
            line(g, px, m, cp, b1, tip, 0.1f, ca, hot, al);
            line(g, px, m, cp, c.add(Mth.cos(an) * R, 0, Mth.sin(an) * R), tip, 0.05f, cb, WHITE, al * 0.7f);
            bill(g, m, cp, tip, l, u).sprite(0, 0, 1.4f, 0, 1, cb, 0.8f * al);
            bill(g, m, cp, tip, l, u).sprite(0, 0, 0.6f, 0, 1, WHITE, al);
        }
        int fr = (int) (time / 2);
        for (int i = 0; i < 6; i++) bolt(g, px, m, cp, tips[i], tips[(i + 1) % 6], o.seed + fr * 17 + i, 6, 0.45f, 0.04f, cb, WHITE, al * 0.8f);
    }

    // DPB mod 1.0.33: IMPACTO ELECTRICO de un tridente de CORONA SHOTGUN: destello, rayos quebrados por el suelo y hacia arriba, 2
    // aros que se abren y chispas en linea / ejecutor: cliente / forzar: /dpb attack corona_shotgun
    private static void zap(VertexConsumer g, VertexConsumer px, Matrix4f m, Vec3 cp, Vector3f l, Vector3f u, Vec3 c, One o, float t) {
        float q = Mth.clamp(t / o.life, 0, 1), a = 1 - sm(q), s = Math.max(0.2f, o.a), fl = 1 - sm(t / 5f);
        int ca = o.color, cb = Duo.comp(o.color);
        if (fl > 0) {
            bill(g, m, cp, c, l, u).sprite(0, 0, 5 * s * (1.2f - 0.3f * fl), 0, 1, ca, 0.7f * fl);
            bill(g, m, cp, c, l, u).sprite(0, 0, 2 * s * fl, 0, 1, WHITE, fl);
        }
        int fr = (int) (t / 2);
        for (int i = 0; i < 7; i++) {
            float an = (i + rnd(o.seed + i, 51)) / 7f * Mth.TWO_PI, r = s * (2 + 3 * sm(q * 1.5f));
            Vec3 end = c.add(Mth.cos(an) * r, (rnd(o.seed + i, 52) - 0.2f) * s * 2, Mth.sin(an) * r);
            bolt(g, px, m, cp, c, end, o.seed + i * 11 + fr * 5, 6, 0.4f * s, 0.05f, i % 2 == 0 ? ca : cb, WHITE, a);
        }
        for (int i = 0; i < 2; i++) {
            float k = Mth.clamp(q * 1.4f - i * 0.2f, 0, 1);
            circle(g, px, m, cp, c.add(0, 0.1, 0), s * (0.5f + 4 * sm(k)), 0.07f, i == 0 ? ca : cb, WHITE, 1 - k, 32);
        }
    }

    // DPB mod 1.0.33: ATOMO del disparo de la Chaos Prison (sustituye al ojo de ender): nucleo de 3 esferas de luz que giran, 3 orbitas
    // elipticas en planos distintos que rotan y un electron por orbita con estela / ejecutor: cliente (se refresca cada tick con la
    // misma clave y se mueve interpolado) / forzar: /dpb attack cp/all_a
    private static void atom(VertexConsumer g, VertexConsumer px, Matrix4f m, Vec3 cp, Vector3f l, Vector3f u, Vec3 c, One o, float fade, float time) {
        float s = Math.max(0.3f, o.a), al = fade;
        int ca = o.color, cb = Duo.comp(o.color);
        for (int i = 0; i < 3; i++) {   // nucleo
            float an = time * 0.5f + i * 2.094f;
            Vec3 nb = c.add(Mth.cos(an) * 0.18 * s, Mth.sin(an * 1.3f) * 0.18 * s, Mth.sin(an) * 0.18 * s);
            bill(g, m, cp, nb, l, u).sprite(0, 0, 0.9f * s, 0, 1, i == 0 ? WHITE : i == 1 ? ca : cb, al);
        }
        bill(g, m, cp, c, l, u).sprite(0, 0, 3.2f * s, 0, 1, ca, 0.35f * al);
        for (int i = 0; i < 3; i++) {
            double an = time * 0.05 + i * Math.PI / 3, tilt = 1.05;
            Vec3 ax = new Vec3(Math.cos(an) * Math.sin(tilt), Math.cos(tilt), Math.sin(an) * Math.sin(tilt)).normalize();
            if (i == 1) ax = new Vec3(ax.z, ax.x, ax.y);
            if (i == 2) ax = new Vec3(ax.y, ax.z, ax.x);
            Vec3 ref = Math.abs(ax.y) > 0.9 ? new Vec3(1, 0, 0) : new Vec3(0, 1, 0);
            Vec3 e1 = ax.cross(ref).normalize().scale(1.5 * s), e2 = ax.cross(e1.normalize()).scale(0.6 * s);
            Vec3 prev = null;
            for (int k = 0; k <= 28; k++) {
                double b = k * Math.PI * 2 / 28;
                Vec3 q = c.add(e1.scale(Math.cos(b))).add(e2.scale(Math.sin(b)));
                if (prev != null) line(g, px, m, cp, prev, q, 0.035f * s, ca, Duo.mix(ca, WHITE, 0.4f), al * 0.85f);
                prev = q;
            }
            double ph = time * 0.45 + i * 2.1;
            Vec3 el = c.add(e1.scale(Math.cos(ph))).add(e2.scale(Math.sin(ph)));
            for (int k = 1; k <= 4; k++) {   // estela del electron
                double p0 = ph - k * 0.22, p1 = ph - (k - 1) * 0.22;
                line(g, px, m, cp, c.add(e1.scale(Math.cos(p0))).add(e2.scale(Math.sin(p0))), c.add(e1.scale(Math.cos(p1))).add(e2.scale(Math.sin(p1))),
                        0.07f * s * (1 - k * 0.2f), cb, WHITE, al * (1 - k * 0.22f));
            }
            bill(g, m, cp, el, l, u).sprite(0, 0, 0.8f * s, 0, 1, cb, al);
            bill(g, m, cp, el, l, u).sprite(0, 0, 0.35f * s, 0, 1, WHITE, al);
        }
    }

    // DPB mod 1.0.33: AVISO de UGLY IMPACT (toda la espera): anillo pegado al relieve (radio a) con marcas que giran, anillo
    // interior que se cierra de a a b, 8 flechas hacia dentro y, en el ultimo 20 %, parpadeo blanco (momento de esquivar) /
    // ejecutor: cliente / forzar: /dpb attack ugly_impact
    private static void uiring(VertexConsumer g, VertexConsumer px, Matrix4f m, Vec3 cp, Vec3 c, One o, float t, float fade, float time) {
        Minecraft mc = Minecraft.getInstance();
        final int SEG = 64;
        if (o.gh == null) {
            o.gh = new double[SEG + 1];
            for (int i = 0; i <= SEG; i++) {
                float an = i * Mth.TWO_PI / SEG;
                o.gh[i] = mc.level.getHeight(Heightmap.Types.MOTION_BLOCKING, Mth.floor(c.x + Mth.cos(an) * o.a), Mth.floor(c.z + Mth.sin(an) * o.a)) + 0.15;
            }
        }
        float q = Mth.clamp(t / Math.max(1, o.life), 0, 1), al = fade * sm(t / 4f);
        boolean dodge = q > 0.8f;
        float blink = dodge ? (Mth.sin(time * 1.6f) > 0 ? 1 : 0.35f) : 1;
        int ca = dodge ? WHITE : o.color, cb = Duo.comp(o.color), hot = Duo.mix(ca, WHITE, 0.4f);
        Vec3 prev = null;
        for (int i = 0; i <= SEG; i++) {
            float an = i * Mth.TWO_PI / SEG;
            Vec3 qv = new Vec3(c.x + Mth.cos(an) * o.a, o.gh[i], c.z + Mth.sin(an) * o.a);
            if (prev != null) line(g, px, m, cp, prev, qv, 0.13f, ca, hot, al * blink);
            if (i % 8 == 0) line(g, px, m, cp, qv, qv.add(0, 1.2 + 0.4 * Mth.sin(time * 0.3f + i), 0), 0.06f, cb, WHITE, al * 0.7f);
            prev = qv;
        }
        double gy = o.gh[0];
        float ri = Mth.lerp(sm(q), o.a, Math.max(0.5f, o.b));
        circle(g, px, m, cp, new Vec3(c.x, gy, c.z), ri, 0.09f, cb, WHITE, al * 0.85f, 48);
        for (int i = 0; i < 8; i++) {
            float an = time * 0.04f + i * Mth.TWO_PI / 8, r0 = ri + 1.2f + ((time * 0.08f + i * 0.125f) % 1f) * (o.a - ri), cs = Mth.cos(an), sn = Mth.sin(an);
            Vec3 tip = new Vec3(c.x + cs * (r0 - 0.9), gy, c.z + sn * (r0 - 0.9)), tail = new Vec3(c.x + cs * r0, gy, c.z + sn * r0);
            Vec3 side = new Vec3(-sn * 0.5, 0, cs * 0.5);
            line(g, px, m, cp, tail.add(side), tip, 0.06f, ca, hot, al * blink);
            line(g, px, m, cp, tail.subtract(side), tip, 0.06f, ca, hot, al * blink);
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
