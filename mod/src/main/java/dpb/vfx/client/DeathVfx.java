package dpb.vfx.client;

import com.mojang.blaze3d.vertex.VertexConsumer;
import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.client.renderer.RenderType;
import net.minecraft.util.Mth;
import net.minecraft.world.level.levelgen.Heightmap;
import net.minecraft.world.phys.Vec3;
import org.joml.Matrix4f;
import org.joml.Vector3f;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;

/**
 * DPB mod 1.0.6: efectos del DEATHSTRIKE.
 * <ul>
 *   <li>Lasers: rojo casi rosa intenso (nucleo blanco-rosa, cuerpo rojo-rosa, halo ultravioleta, helice de pixeles) y negro
 *   (nucleo negro opaco con el mismo halo rojo/ultravioleta); chispas rojas y ultravioleta en el impacto.</li>
 *   <li>Marcas de suelo (1.0.17, Route): la ruta exacta de cada laser pegada al relieve; se borra por donde ya paso.</li>
 *   <li>Kanji 死 en el cielo dibujado trazo a trazo con lineas, dentro de dos anillos de runas que giran.</li>
 * </ul>
 */
final class DeathVfx {
    private DeathVfx() {}

    static final int RED = 0xFF1F5A, PINK = 0xFF5C93, CORE = 0xFFD6E4, UV = 0x8A2BFF;
    private static final Random RND = new Random();

    /** 1.0.8: paletas (principal, medio, nucleo, halo): rojo/ultravioleta del DEATHSTRIKE y violeta de las minas (ghasts) */
    private static final int[][] PAL = {{RED, PINK, CORE, UV}, {0xB04CFF, 0xD68CFF, 0xF4E2FF, 0x5A1FB0},
            {0xFF13F8, 0xFF8AFB, 0xFFE6FF, 0x7A18E0}};   // 1.0.17: magenta del laser de barrido

    // DPB mod 1.0.28: el laser de barrido de la Chaos Prison (magenta) ya no es de un solo color: pareja complementaria de Duo que
    // cambia cada 4 s / ejecutor: cliente / forzar: /dpb attack cp/all_a
    private static int[] pal(Line l) {
        if ((l.style & 16) != 0) {
            var mc = Minecraft.getInstance();
            return Duo.pal4(mc.level == null ? 0 : (mc.level.getGameTime() % 100000L) / 80f + (l.hashCode() & 7));
        }
        return PAL[(l.style & 8) != 0 ? 1 : 0];
    }

    /** hit = el laser toca superficie; 1.0.17: vis = 1 sobre la isla y baja poco a poco a 0 al salir de ella */
    private static final class Line { Vec3 a, b, pa, pb, lastMark; int upd; int style, age, life; float w, vis = 1, visO = 1; boolean hit;
        /** 1.0.16: extremo interpolado (solo los laseres ligados a una entidad, que llegan una vez por tick). */
        Vec3 at(boolean end, float pt) {
            Vec3 now = end ? b : a, old = end ? pb : pa;
            return old == null ? now : old.lerp(now, Mth.clamp(age - upd - 1 + pt, 0f, 1f));
        }
    }
    private static final class Debris { Vec3 p, v; int age, life, col; float s; }
    /** DPB mod 1.0.30: marca de impacto en la superficie: quemadura fundida que se enfria (ring = onda plana que se abre). */
    private static final class Scorch { Vec3 p; int age, life, col; float s; boolean ring; }
    private static final List<Scorch> SCORCH = new ArrayList<>();
    private static final List<Debris> DEBRIS = new ArrayList<>();
    private static final class Kanji { Vec3 c; float yaw, size; int age, life; long seed; }
    private static final class P { Vec3 p, v; int age, life, col; float s; }
    private static final Map<String, Line> LINES = new HashMap<>();
    private static final List<Kanji> KANJI = new ArrayList<>();
    private static final List<P> PARTS = new ArrayList<>();

    static boolean empty() { return LINES.isEmpty() && KANJI.isEmpty() && PARTS.isEmpty() && DEBRIS.isEmpty() && ROUTES.isEmpty() && SCORCH.isEmpty(); }
    static void clear() { LINES.clear(); KANJI.clear(); PARTS.clear(); DEBRIS.clear(); ROUTES.clear(); SCORCH.clear(); }

    /** estilo: 0 cinta, 2 laser (+ 4 si es negro, + 8 violeta, + 16 magenta); ent liga el laser a una entidad o ruta (interpolado) */
    static void line(int ent, double x, double y, double z, double x2, double y2, double z2, String style, float w, int life) {
        int st = (style.startsWith("black") ? 4 : style.startsWith("violet") ? 8 : style.startsWith("magenta") ? 16 : 0) + (style.endsWith("laser") ? 2 : 0);
        Vec3 a = new Vec3(x, y, z), b = new Vec3(x2, y2, z2);
        String key = ent != 0 ? "e" + ent : (st & 2) != 0 ? st + "@" + Math.round(x) + "," + Math.round(y) + "," + Math.round(z)
                : st + "@" + Math.round(x * 2) + "," + Math.round(z * 2) + ">" + Math.round(x2 * 2) + "," + Math.round(z2 * 2);
        Line l = LINES.get(key);
        if (l == null) {
            if (LINES.size() >= 96) return;
            l = new Line();
            l.style = st;
            LINES.put(key, l);
        }
        if (ent != 0) { l.pa = l.a; l.pb = l.b; l.upd = l.age; }   // 1.0.16: se dibuja entre el estado anterior y este
        l.a = a; l.b = b; l.w = w; l.life = l.age + Math.max(2, life);
        if ((st & 2) != 0) surface(l);
    }

    static void kanji(double x, double y, double z, float yaw, float size, int life) {
        if (KANJI.size() >= 2) KANJI.remove(0);
        Kanji k = new Kanji();
        k.c = new Vec3(x, y, z); k.yaw = yaw; k.size = Math.max(4, size); k.life = Math.max(20, life); k.seed = RND.nextLong();
        KANJI.add(k);
    }

    // ============================================================================================ 1.0.17: rutas del DEATHSTRIKE

    private static final Map<Integer, Route> ROUTES = new HashMap<>();
    private static final int DRAW = 20;   // ticks que tarda en dibujarse entera

    static void route(dpb.vfx.RoutePayload p) {
        if (p.kind() == 2) { ROUTES.clear(); return; }
        if (p.kind() == 0) { if (p.pts().length > 1) ROUTES.put(p.id(), new Route(p.pts(), p.id() == 1)); return; }
        Route r = ROUTES.get(p.id());
        if (r == null || p.pts().length == 0) return;
        r.old = r.done; r.done = p.progress(); r.upd = r.age;
        int i = Mth.clamp((int) p.progress(), 0, r.src.length - 2);
        Vec3 b = r.src[i].lerp(r.src[i + 1], Mth.clamp(p.progress() - i, 0f, 1f)), a = p.pts()[0];
        line(-1 - p.id(), a.x, a.y, a.z, b.x, b.y + 0.3, b.z, r.black ? "blacklaser" : "redlaser", r.black ? 0.7f : 0.6f, 4);
    }

    /**
     * Marca completa de una ruta: se toma el relieve cada cuarto de bloque y en los escalones la linea sube y baja pegada a la
     * pared, asi nunca queda enterrada ni cortada. {@code at} = bloques recorridos en cada vertice: lo que queda por detras del
     * laser deja de dibujarse (en los cruces no se borra el tramo que falta por recorrer).
     */
    private static final class Route {
        final Vec3[] src; final boolean black; final List<Vec3> v = new ArrayList<>(), side = new ArrayList<>(); final List<Float> at = new ArrayList<>();
        float done = -1, old = -1; int age, upd;

        Route(Vec3[] src, boolean black) {
            this.src = src; this.black = black;
            double y = Double.NaN;
            int n = (src.length - 1) * 4;
            for (int i = 0; i <= n; i++) {
                int k = Math.min(i / 4, src.length - 2);
                float q = i / 4f - k;
                Vec3 p = src[k].lerp(src[k + 1], q), d = src[Math.min(src.length - 1, k + 1)].subtract(src[k]);
                Vec3 s = new Vec3(-d.z, 0, d.x).normalize();
                double h = Math.max(top(p, src[k].y), Math.max(top(p.add(s.scale(0.35)), src[k].y), top(p.subtract(s.scale(0.35)), src[k].y))) + 0.08;
                if (h > y) put(prev(p), s, h, i / 4f);             // sube: la pared queda un cuarto de bloque antes
                else if (h < y) put(p, s, y, i / 4f);              // baja: sigue arriba hasta pasar el borde
                if (h != y || i % 4 == 0) put(p, s, h, i / 4f);
                y = h; last = p;
            }
        }

        private Vec3 last;
        private Vec3 prev(Vec3 p) {
            if (last != null && !v.isEmpty()) put(last, side.get(side.size() - 1), v.get(v.size() - 1).y, at.get(at.size() - 1));
            return last == null ? p : last;
        }

        private void put(Vec3 p, Vec3 s, double y, float a) { v.add(new Vec3(p.x, y, p.z)); side.add(s); at.add(a); }

        private static double top(Vec3 p, double fallback) {
            Minecraft mc = Minecraft.getInstance();
            if (mc.level == null) return fallback;
            int h = mc.level.getHeight(Heightmap.Types.MOTION_BLOCKING, Mth.floor(p.x), Mth.floor(p.z));
            return h > mc.level.getMinBuildHeight() + 4 && Math.abs(h - fallback) < 24 ? h : fallback;
        }

        void draw(VertexConsumer px, VertexConsumer gl, VertexConsumer dk, Matrix4f m, Vec3 cp, float pt, float time, Vector3f left, Vector3f up) {
            float t = age + pt, len = src.length - 1, shown = BattleFx.sm(t / DRAW) * len;
            float from = done < 0 ? -1 : Mth.lerp(Mth.clamp(age - upd - 1 + pt, 0f, 1f), Math.max(0, old), done);
            float pulse = 0.8f + 0.2f * Mth.sin(time * 0.35f), w = black ? 0.75f : 0.6f;
            if (dk != null) { if (black) strip(dk, m, cp, 0, w, 0x050008, 0.95f, from, shown); return; }
            int col = black ? UV : RED;
            strip(gl, m, cp, 0, w * 3.4f, col, (black ? 0.3f : 0.36f) * pulse, from, shown);
            if (black) {
                strip(px, m, cp, w * 0.6, w * 0.18f, UV, 0.9f, from, shown);
                strip(px, m, cp, -w * 0.6, w * 0.18f, UV, 0.9f, from, shown);
            } else {
                strip(px, m, cp, 0, w, RED, 0.95f * pulse, from, shown);
                strip(px, m, cp, 0, w * 0.3f, CORE, 0.7f, from, shown);
            }
            if (shown < len) head(gl, px, m, cp, shown, left, up, 1f);
            else for (int k = 0; k < 4; k++) {   // destellos que corren en el sentido del laser
                float s = (time * 1.6f + k * len / 4) % len;
                if (s > from) head(gl, px, m, cp, s, left, up, 0.45f);
            }
        }

        private void head(VertexConsumer gl, VertexConsumer px, Matrix4f m, Vec3 cp, float s, Vector3f left, Vector3f up, float a) {
            int i = Mth.clamp((int) s, 0, src.length - 2);
            Vec3 p = src[i].lerp(src[i + 1], s - i).add(0, 0.25, 0).subtract(cp);
            BlackHolesBridge.quad(gl, m, p, left, up, 3.2f * (0.5f + a), black ? UV : PINK, 0.9f * a);
            BlackHolesBridge.quad(px, m, p, left, up, 0.4f, CORE, a);
        }

        private void strip(VertexConsumer vc, Matrix4f m, Vec3 cp, double off, float w, int col, float a, float from, float to) {
            for (int i = 0; i + 1 < v.size(); i++) {
                if (at.get(i + 1) <= from || at.get(i) >= to) continue;
                Vec3 s0 = side.get(i), s1 = side.get(i + 1), p0 = v.get(i).add(s0.scale(off)), p1 = v.get(i + 1).add(s1.scale(off));
                double h = w * 0.5;
                quad4(vc, m, cp, p0.subtract(s0.scale(h)), p0.add(s0.scale(h)), p1.add(s1.scale(h)), p1.subtract(s1.scale(h)), col, a);
            }
        }
    }

    /**
     * 1.0.8: el laser llega hasta la superficie de verdad: desde poco antes del final del servidor avanza hasta el primer bloque
     * solido o liquido (hasta 40 bloques mas); antes se cortaba en el aire sobre la fuente (parecia un techo invisible).
     */
    private static void surface(Line l) {
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) return;
        Vec3 d = l.b.subtract(l.a);
        double len = d.length();
        if (len < 1) return;
        Vec3 dn = d.scale(1 / len);
        net.minecraft.core.BlockPos.MutableBlockPos bp = new net.minecraft.core.BlockPos.MutableBlockPos();
        Vec3 p = l.b;
        // si el final quedo dentro de un bloque, se retrocede hasta el aire
        for (int i = 0; i < 24 && solid(mc, bp.set(p.x, p.y, p.z)); i++) p = p.subtract(dn.scale(0.5));
        l.hit = false;
        for (int i = 0; i < 80; i++) {
            Vec3 q = p.add(dn.scale(0.5));
            if (solid(mc, bp.set(q.x, q.y, q.z))) { l.hit = true; break; }
            p = q;
        }
        l.b = p;
    }

    private static boolean solid(Minecraft mc, net.minecraft.core.BlockPos p) {
        var st = mc.level.getBlockState(p);
        return !st.getFluidState().isEmpty() || !st.getCollisionShape(mc.level, p).isEmpty();
    }

    /**
     * DPB mod 1.0.30: impacto del laser contra la superficie (todos los laseres de DeathVfx: DEATHSTRIKE, GHASTMINE, barridos de
     * las torres): deja una quemadura fundida que se enfria por donde pasa, ondas planas cada 5 ticks, trozos del color del bloque
     * tocado y chispas que saltan en abanico / ejecutor: cliente (tick) / forzar: /function dke:force/deathstrike o un ataque con laser
     */
    private static void impactTick(Line lz) {
        Minecraft mc = Minecraft.getInstance();
        int[] pal = pal(lz);
        Vec3 g = lz.b;
        if (SCORCH.size() < 700 && (lz.lastMark == null || lz.lastMark.distanceToSqr(g) > 0.5)) {
            Scorch q = new Scorch();
            q.p = g; q.life = 70 + RND.nextInt(30); q.col = pal[0]; q.s = (1.3f + RND.nextFloat() * 0.7f) * Math.max(0.8f, lz.w * 1.6f);
            SCORCH.add(q);
            lz.lastMark = g;
        }
        if (lz.age % 5 == 0 && SCORCH.size() < 700) {
            Scorch q = new Scorch();
            q.p = g; q.life = 14; q.col = RND.nextBoolean() ? pal[1] : pal[3]; q.s = 3.5f + RND.nextFloat() * 1.5f; q.ring = true;
            SCORCH.add(q);
        }
        if (DEBRIS.size() >= 600) return;
        int block = 0x6E6450;
        if (mc.level != null) {
            net.minecraft.core.BlockPos bp = net.minecraft.core.BlockPos.containing(g.x, g.y - 0.3, g.z);
            var st = mc.level.getBlockState(bp);
            int c = st.getMapColor(mc.level, bp).col;
            if (!st.isAir() && c != 0) block = c;
        }
        for (int i = 0; i < 6; i++) {
            Debris q = new Debris();
            q.p = g.add(0, 0.2, 0);
            double sp = i < 3 ? 0.22 : 0.12;
            q.v = new Vec3(RND.nextGaussian() * sp, 0.3 + RND.nextDouble() * (i < 3 ? 0.35 : 0.6), RND.nextGaussian() * sp);
            q.col = i < 3 ? (RND.nextInt(3) == 0 ? mix(block, 0x000000, 0.4f) : block) : i == 3 ? pal[2] : (RND.nextBoolean() ? pal[0] : pal[3]);
            q.life = 14 + RND.nextInt(14); q.s = (i < 3 ? 0.16f : 0.1f) + RND.nextFloat() * 0.16f;
            DEBRIS.add(q);
        }
    }

    private static int mix(int a, int b, float t) {
        int r = (int) Mth.lerp(t, (a >> 16) & 255, (b >> 16) & 255), gg = (int) Mth.lerp(t, (a >> 8) & 255, (b >> 8) & 255), bb = (int) Mth.lerp(t, a & 255, b & 255);
        return (r << 16) | (gg << 8) | bb;
    }

    /** DPB mod 1.0.30: dibuja las marcas de impacto: brillo fundido (blanco -> color del laser -> brasa) y ondas planas / ejecutor: cliente (draw) */
    private static void scorchDraw(VertexConsumer px, VertexConsumer gl, Matrix4f m, Vec3 cp, float pt) {
        for (Scorch q : SCORCH) {
            float u = Mth.clamp((q.age + pt) / q.life, 0, 1);
            Vec3 c = q.p.add(0, 0.05, 0);
            if (q.ring) { ringFlat(px, m, cp, c, 0.6 + u * q.s, 0.16f * (1 - u) + 0.04f, q.col, (1 - u) * 0.9f); continue; }
            float heat = 1 - u, a = (float) Math.pow(heat, 1.4);
            int col = u < 0.08f ? 0xFFFFFF : u < 0.35f ? mix(0xFFFFFF, q.col, (u - 0.08f) / 0.27f) : mix(q.col, 0x3A0820, (u - 0.35f) / 0.65f);
            flat(gl, m, cp, c, q.s * (1 + 0.25f * u), col, 0.85f * a);
            if (u < 0.3f) flat(gl, m, cp, c.add(0, 0.01, 0), q.s * 0.45f, 0xFFFFFF, (1 - u / 0.3f) * 0.9f);
        }
    }

    /** Cuadro horizontal centrado en c (textura glow: disco suave). */
    private static void flat(VertexConsumer vc, Matrix4f m, Vec3 cp, Vec3 c, float s, int col, float a) {
        double h = s * 0.5;
        quad4(vc, m, cp, c.add(-h, 0, -h), c.add(h, 0, -h), c.add(h, 0, h), c.add(-h, 0, h), col, a);
    }

    static void tick() {
        LINES.values().removeIf(l -> ++l.age > l.life);
        DEBRIS.removeIf(q -> {
            q.p = q.p.add(q.v);
            q.v = new Vec3(q.v.x * 0.94, q.v.y - 0.045, q.v.z * 0.94);
            return ++q.age > q.life;
        });
        ROUTES.values().removeIf(r -> ++r.age > 600);
        SCORCH.removeIf(q -> ++q.age > q.life);
        for (Line lz : LINES.values()) {
            if ((lz.style & 2) == 0) continue;
            lz.visO = lz.vis;
            lz.vis = Mth.clamp(lz.vis + (lz.hit ? 0.25f : -1f / 14), 0f, 1f);
            if (lz.hit) impactTick(lz);
        }
        KANJI.removeIf(k -> ++k.age > k.life);
        PARTS.removeIf(q -> {
            q.p = q.p.add(q.v);
            q.v = q.v.scale(0.9).add(0, 0.012, 0);
            return ++q.age > q.life;
        });
        if (PARTS.size() > 900) return;
        for (Line l : LINES.values()) {
            if ((l.style & 2) == 0 || l.vis < 0.4f) continue;
            int[] pal = pal(l);
            for (int i = l.hit ? 0 : 3; i < 5; i++) {   // chispas rojas / ultravioleta en el impacto y a lo largo del laser
                Vec3 at = i < 3 ? l.b : l.a.lerp(l.b, RND.nextDouble());
                spark(at, new Vec3(RND.nextGaussian() * 0.22, 0.12 + RND.nextDouble() * 0.3, RND.nextGaussian() * 0.22),
                        RND.nextInt(3) == 0 ? pal[3] : (RND.nextBoolean() ? pal[0] : pal[1]), 10 + RND.nextInt(12), 0.12f + RND.nextFloat() * 0.14f);
            }
        }
        for (Kanji k : KANJI) {
            if (k.age < 20) continue;
            Vec3 r = right(k), u = new Vec3(0, 1, 0);
            for (int i = 0; i < 2; i++) {
                double[] s = STROKES[RND.nextInt(STROKES.length)];
                int j = RND.nextInt(s.length / 2) * 2;
                Vec3 p = k.c.add(r.scale((s[j] - 0.5) * k.size)).add(u.scale((s[j + 1] - 0.5) * k.size));
                spark(p, new Vec3(RND.nextGaussian() * 0.04, 0.03 + RND.nextDouble() * 0.06, RND.nextGaussian() * 0.04),
                        RND.nextBoolean() ? RED : UV, 24 + RND.nextInt(20), 0.18f);
            }
        }
    }

    private static void spark(Vec3 p, Vec3 v, int col, int life, float s) {
        P q = new P();
        q.p = p; q.v = v; q.col = col; q.life = life; q.s = s;
        PARTS.add(q);
    }

    // kanji 死 en una caja 0..1 (x a la derecha vista por el jugador, y hacia arriba): polilineas por trazo
    private static final double[][] STROKES = {
            {0.04, 0.92, 0.96, 0.92},                                       // 一
            {0.32, 0.92, 0.22, 0.70, 0.07, 0.48},                           // ノ de 夕
            {0.19, 0.72, 0.46, 0.72, 0.38, 0.44, 0.22, 0.22, 0.05, 0.08},   // 夕 (gancho)
            {0.16, 0.57, 0.31, 0.46},                                       // tilde de 夕
            {0.92, 0.70, 0.75, 0.60, 0.60, 0.50},                           // 匕 (trazo que sube)
            {0.60, 0.86, 0.60, 0.16, 0.66, 0.09, 0.95, 0.09, 0.96, 0.24},   // 匕 (vertical con gancho)
    };

    private static Vec3 right(Kanji k) {
        double y = Math.toRadians(k.yaw);
        return new Vec3(-Math.cos(y), 0, -Math.sin(y));   // la izquierda local (^x) es la derecha de quien mira de frente
    }

    static void draw(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, float pt, Vector3f left, Vector3f up) {
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) return;
        float time = (mc.level.getGameTime() % 100000L) + pt;
        RenderType tPx = ClientVfx.spriteType("px", false, false), tGl = ClientVfx.spriteType("glow", false, true),
                tDark = ClientVfx.spriteType("px", true, false);
        VertexConsumer px = bs.getBuffer(tPx), gl = bs.getBuffer(tGl);
        // 1) pasada aditiva: brillo de todo
        for (Route r : ROUTES.values()) r.draw(px, gl, null, m, cp, pt, time, left, up);
        scorchDraw(px, gl, m, cp, pt);   // DPB mod 1.0.30
        for (Line l : LINES.values()) {
            float f = fade(l.age + pt, l.life);
            boolean black = (l.style & 4) != 0;
            if ((l.style & 2) != 0) f *= Mth.lerp(pt, l.visO, l.vis);
            if (f <= 0.004f) continue;
            Vec3 a = l.at(false, pt), b = l.at(true, pt);
            int[] pal = pal(l);
            int RED = pal[0], PINK = pal[1], CORE = pal[2], UV = pal[3];
            float w = l.w * (0.9f + 0.1f * Mth.sin(time * 1.7f));
            ribbon(gl, m, cp, a, b, w * 6f, UV, f * 0.32f);
            ribbon(gl, m, cp, a, b, w * 3.2f, RED, f * (black ? 0.42f : 0.55f));
            if (!black) {
                ribbon(px, m, cp, a, b, w * 1.15f, RED, f);
                ribbon(px, m, cp, a, b, w * 0.7f, PINK, f);
                ribbon(px, m, cp, a, b, w * 0.3f, CORE, f);
            } else {
                ribbon(px, m, cp, a, b, w * 1.5f, UV, f * 0.55f);
            }
            if (l.hit) {   // 1.0.8: impacto en la superficie: destello que late, anillos pixelados planos que se abren y cruz de luz
                float beat = 0.7f + 0.3f * Mth.sin(time * 1.3f);
                Vec3 g = b.add(0, 0.08, 0);
                for (int k = 0; k < 3; k++) {
                    float ph = ((time * 0.11f + k / 3f) % 1f);
                    ringFlat(px, m, cp, g, 0.6 + ph * 3.2, 0.12f, k == 1 ? UV : RED, f * (1f - ph));
                }
                BlackHolesBridge.quad(gl, m, g.add(0, 0.6, 0).subtract(cp), left, up, w * 12f * beat, CORE, f * 0.55f);
                BlackHolesBridge.quad(px, m, g.add(0, 0.4, 0).subtract(cp), left, up, w * 2.2f * beat, CORE, f);
                pixelHit(px, m, cp, g, time, pal, f);
                planeLine(px, m, cp, g.add(-1.8 * beat, 0, 0), g.add(1.8 * beat, 0, 0), new Vec3(0, 1, 0), 0.14f, PINK, f);
                planeLine(px, m, cp, g.add(0, 0, -1.8 * beat), g.add(0, 0, 1.8 * beat), new Vec3(0, 1, 0), 0.14f, PINK, f);
            }
            if ((l.style & 2) != 0) {
                // helice de pixeles alrededor del laser (sustituye a la espiral de particulas)
                Vec3 d = b.subtract(a);
                double len = d.length();
                if (len > 0.5) {
                    Vec3 dn = d.scale(1 / len), ref = Math.abs(dn.y) > 0.9 ? new Vec3(1, 0, 0) : new Vec3(0, 1, 0);
                    Vec3 e1 = dn.cross(ref).normalize(), e2 = dn.cross(e1).normalize();
                    int steps = (int) Math.min(220, len * 2.2);
                    for (int i = 0; i < steps; i++) {
                        double t = i / (double) steps, ang = t * len * 0.9 - time * 0.6;
                        for (int k = 0; k < 2; k++) {
                            double an = ang + k * Math.PI;
                            Vec3 p = a.add(d.scale(t)).add(e1.scale(Math.cos(an) * w * 1.6)).add(e2.scale(Math.sin(an) * w * 1.6));
                            BlackHolesBridge.quad(px, m, p.subtract(cp), left, up, 0.16f, k == 0 ? PINK : UV, f * 0.85f);
                        }
                    }
                }
                if (l.hit) {
                    BlackHolesBridge.quad(gl, m, b.subtract(cp), left, up, w * 9f, RED, f * 0.5f);
                    BlackHolesBridge.quad(gl, m, b.subtract(cp), left, up, w * 16f, UV, f * 0.25f);
                }
                BlackHolesBridge.quad(gl, m, a.subtract(cp), left, up, w * 7f, PINK, f * 0.5f);
            }
        }
        for (Debris q : DEBRIS) {
            float f = 1f - (q.age + pt) / q.life;
            BlackHolesBridge.quad(px, m, q.p.add(q.v.scale(pt)).subtract(cp), left, up, q.s, q.col, Math.min(1f, f * 1.6f));
        }
        for (P q : PARTS) {
            float f = 1f - (q.age + pt) / q.life;
            Vec3 p = q.p.add(q.v.scale(pt));
            BlackHolesBridge.quad(px, m, p.subtract(cp), left, up, q.s, q.col, f);
            if (q.age % 3 == 0) BlackHolesBridge.quad(gl, m, p.subtract(cp), left, up, q.s * 6, q.col, f * 0.15f);
        }
        for (Kanji k : KANJI) drawKanji(px, gl, m, cp, k, pt, time);
        bs.endBatch(tPx);
        bs.endBatch(tGl);
        // 2) pasada con transparencia: lo negro (nucleo del laser negro y las marcas negras)
        VertexConsumer dk = bs.getBuffer(tDark);
        for (Line l : LINES.values()) {
            if ((l.style & 4) == 0) continue;
            float f = fade(l.age + pt, l.life);
            if ((l.style & 2) != 0) f *= Mth.lerp(pt, l.visO, l.vis);
            Vec3 a = l.at(false, pt), b = l.at(true, pt);
            float w = l.w * (0.9f + 0.1f * Mth.sin(time * 1.7f));
            ribbon(dk, m, cp, a, b, w * 1.1f, 0x000000, f * 0.95f);
            ribbon(dk, m, cp, a, b, w * 0.4f, 0x14001F, f);
        }
        for (Route r : ROUTES.values()) r.draw(null, null, dk, m, cp, pt, time, left, up);
        bs.endBatch(tDark);
    }

    private static float fade(float age, int life) {
        return Mth.clamp(Math.min(age / 3f, (life - age) / 3f + 0.0f), 0f, 1f);
    }

    private static void drawKanji(VertexConsumer px, VertexConsumer gl, Matrix4f m, Vec3 cp, Kanji k, float pt, float time) {
        float age = k.age + pt;
        float out = Mth.clamp((k.life - age) / 16f, 0f, 1f), in = Mth.clamp(age / 10f, 0f, 1f);
        float a = in * out;
        Vec3 r = right(k), u = new Vec3(0, 1, 0), n = r.cross(u);
        double S = k.size;
        // anillos de runas: aparecen girando y con el radio creciendo
        float gt = Math.min(1f, age / 18f);
        double grow = 0.6 + 0.4 * gt * gt * (3 - 2 * gt);
        ring(px, m, cp, k.c, r, u, S * 0.74 * grow, 0.07f * (float) S / 14, UV, a * 0.9f, 120, time * 0.01);
        ring(px, m, cp, k.c, r, u, S * 0.88 * grow, 0.09f * (float) S / 14, RED, a * 0.85f, 140, -time * 0.008);
        ring(gl, m, cp, k.c, r, u, S * 0.81 * grow, 0.9f * (float) S / 14, UV, a * 0.18f, 60, 0);
        Random rr = new Random(k.seed);
        int runes = 20;
        for (int i = 0; i < runes; i++) {
            double ang = i * Math.PI * 2 / runes + time * 0.012;
            Vec3 rc = k.c.add(r.scale(Math.cos(ang) * S * 0.81 * grow)).add(u.scale(Math.sin(ang) * S * 0.81 * grow));
            rune(px, m, cp, rc, r, u, S * 0.055, rr, i % 2 == 0 ? PINK : UV, a * (0.7f + 0.3f * Mth.sin(time * 0.3f + i)));
        }
        // marcas de reloj del anillo interior, contrarias
        for (int i = 0; i < 40; i++) {
            double ang = i * Math.PI * 2 / 40 - time * 0.02;
            double r0 = S * 0.66 * grow, r1 = r0 - S * (i % 5 == 0 ? 0.06 : 0.03);
            Vec3 p0 = k.c.add(r.scale(Math.cos(ang) * r0)).add(u.scale(Math.sin(ang) * r0));
            Vec3 p1 = k.c.add(r.scale(Math.cos(ang) * r1)).add(u.scale(Math.sin(ang) * r1));
            planeLine(px, m, cp, p0, p1, n, 0.05f * (float) S / 14, RED, a * 0.8f);
        }
        // kanji: trazo a trazo en los primeros 30 ticks, luego late
        float draw = Mth.clamp((age - 4) / 30f, 0f, 1f) * STROKES.length;
        float beat = 0.85f + 0.15f * Mth.sin(time * 0.25f);
        float wB = 0.32f * (float) S / 14;
        for (int s = 0; s < STROKES.length; s++) {
            float prog = Mth.clamp(draw - s, 0f, 1f);
            if (prog <= 0) break;
            double[] st = STROKES[s];
            List<Vec3> pts = new ArrayList<>();
            int segs = st.length / 2 - 1;
            double total = 0;
            double[] lens = new double[segs];
            for (int i = 0; i < segs; i++) { lens[i] = Math.hypot(st[i * 2 + 2] - st[i * 2], st[i * 2 + 3] - st[i * 2 + 1]); total += lens[i]; }
            double want = total * prog;
            pts.add(kp(k, r, u, st[0], st[1]));
            for (int i = 0; i < segs && want > 0; i++) {
                double t = Math.min(1, want / lens[i]);
                pts.add(kp(k, r, u, Mth.lerp(t, st[i * 2], st[i * 2 + 2]), Mth.lerp(t, st[i * 2 + 1], st[i * 2 + 3])));
                want -= lens[i];
            }
            for (int i = 0; i + 1 < pts.size(); i++) {
                Vec3 p0 = pts.get(i), p1 = pts.get(i + 1);
                planeLine(gl, m, cp, p0, p1, n, wB * 4.5f, RED, a * 0.35f * beat);
                planeLine(px, m, cp, p0, p1, n, wB, RED, a);
                planeLine(px, m, cp, p0, p1, n, wB * 0.55f, PINK, a);
                planeLine(px, m, cp, p0, p1, n, wB * 0.2f, CORE, a * beat);
            }
            if (prog < 1) BlackHolesBridge.quad(gl, m, pts.get(pts.size() - 1).subtract(cp), new Vector3f((float) r.x, 0, (float) r.z),
                    new Vector3f(0, 1, 0), wB * 10, CORE, a);
        }
        BlackHolesBridge.quad(gl, m, k.c.subtract(cp), new Vector3f((float) r.x, 0, (float) r.z), new Vector3f(0, 1, 0), (float) S * 1.6f, 0x5A0A2A, a * 0.35f);
    }

    private static Vec3 kp(Kanji k, Vec3 r, Vec3 u, double x, double y) {
        return k.c.add(r.scale((x - 0.5) * k.size)).add(u.scale((y - 0.5) * k.size));
    }

    /** Runa al azar (2-4 trazos entre los puntos de una rejilla de 3x3). */
    private static void rune(VertexConsumer vc, Matrix4f m, Vec3 cp, Vec3 c, Vec3 r, Vec3 u, double s, Random rr, int col, float a) {
        Vec3 n = r.cross(u);
        int strokes = 2 + rr.nextInt(3);
        for (int i = 0; i < strokes; i++) {
            int p0 = rr.nextInt(9), p1 = rr.nextInt(9);
            if (p0 == p1) p1 = (p1 + 4) % 9;
            Vec3 a0 = c.add(r.scale((p0 % 3 - 1) * s)).add(u.scale((p0 / 3 - 1) * s * 1.4));
            Vec3 a1 = c.add(r.scale((p1 % 3 - 1) * s)).add(u.scale((p1 / 3 - 1) * s * 1.4));
            planeLine(vc, m, cp, a0, a1, n, (float) s * 0.28f, col, a);
        }
    }

    private static void ring(VertexConsumer vc, Matrix4f m, Vec3 cp, Vec3 c, Vec3 r, Vec3 u, double rad, float w, int col, float a, int seg, double rot) {
        Vec3 n = r.cross(u), prev = null;
        for (int i = 0; i <= seg; i++) {
            double ang = i * Math.PI * 2 / seg + rot;
            Vec3 p = c.add(r.scale(Math.cos(ang) * rad)).add(u.scale(Math.sin(ang) * rad));
            if (prev != null && (i / 6) % 4 != 3) planeLine(vc, m, cp, prev, p, n, w, col, a);
            prev = p;
        }
    }

    // ---------- primitivas ----------
    /** Linea plana dentro del plano de normal n. */
    private static void planeLine(VertexConsumer vc, Matrix4f m, Vec3 cp, Vec3 a, Vec3 b, Vec3 n, float w, int col, float al) {
        Vec3 d = b.subtract(a);
        if (d.lengthSqr() < 1e-8) return;
        Vec3 side = d.cross(n).normalize().scale(w * 0.5);
        quad4(vc, m, cp, a.subtract(side), a.add(side), b.add(side), b.subtract(side), col, al);
    }

    /** Cinta que mira a la camara alrededor de su eje. */
    private static void ribbon(VertexConsumer vc, Matrix4f m, Vec3 cp, Vec3 a, Vec3 b, float w, int col, float al) {
        Vec3 d = b.subtract(a), side = d.cross(a.lerp(b, 0.5).subtract(cp));
        if (side.lengthSqr() < 1e-8) return;
        side = side.normalize().scale(w * 0.5);
        quad4(vc, m, cp, a.subtract(side), a.add(side), b.add(side), b.subtract(side), col, al);
    }

    /** Anillo plano de pixeles (horizontal). */
    private static void ringFlat(VertexConsumer vc, Matrix4f m, Vec3 cp, Vec3 c, double r, float w, int col, float a) {
        int seg = 28;
        for (int i = 0; i < seg; i += 2) {
            double a0 = i * Math.PI * 2 / seg, a1 = (i + 1) * Math.PI * 2 / seg;
            planeLine(vc, m, cp, c.add(Math.cos(a0) * r, 0, Math.sin(a0) * r), c.add(Math.cos(a1) * r, 0, Math.sin(a1) * r), new Vec3(0, 1, 0), w, col, a);
        }
    }

    /**
     * 1.0.17: impacto pixelado: celdas de 0,3 bloques pegadas a la rejilla del mundo que saltan de color 10 veces por segundo, con una
     * onda cuadrada que sale del centro.
     */
    private static void pixelHit(VertexConsumer vc, Matrix4f m, Vec3 cp, Vec3 g, float time, int[] pal, float f) {
        final double c = 0.3;
        int n = 11, step = (int) (time / 2);
        double x0 = Math.floor(g.x / c) * c, z0 = Math.floor(g.z / c) * c;
        float wave = (time * 0.09f % 1f) * n;
        for (int i = -n; i <= n; i++) for (int j = -n; j <= n; j++) {
            float d = Mth.sqrt(i * i + j * j);
            if (d > n) continue;
            float k = 1 - d / n, noise = BattleFx.rnd((int) Math.round(x0 / c) + i + step * 31, (int) Math.round(z0 / c) + j);
            float a = Math.max(noise < k * 0.75f ? 0.35f + 0.65f * k : 0, Math.abs(Math.max(Math.abs(i), Math.abs(j)) - wave) < 0.8f ? k : 0);
            if (a <= 0) continue;
            int col = noise < k * 0.2f ? pal[2] : noise < k * 0.4f ? pal[1] : (i + j + step & 1) == 0 ? pal[0] : pal[3];
            double x = x0 + i * c, z = z0 + j * c, y = g.y + 0.03 + (noise < 0.12f ? k * 0.5 : 0);
            quad4(vc, m, cp, new Vec3(x, y, z), new Vec3(x + c, y, z), new Vec3(x + c, y, z + c), new Vec3(x, y, z + c), col, a * f);
        }
    }

    private static void quad4(VertexConsumer vc, Matrix4f m, Vec3 cp, Vec3 p0, Vec3 p1, Vec3 p2, Vec3 p3, int col, float a) {
        v(vc, m, p0.subtract(cp), 0, 0, col, a);
        v(vc, m, p1.subtract(cp), 1, 0, col, a);
        v(vc, m, p2.subtract(cp), 1, 1, col, a);
        v(vc, m, p3.subtract(cp), 0, 1, col, a);
    }

    private static void v(VertexConsumer vc, Matrix4f m, Vec3 p, float uu, float vv, int c, float a) {
        vc.addVertex(m, (float) p.x, (float) p.y, (float) p.z).setUv(uu, vv)
          .setColor((c >> 16) & 255, (c >> 8) & 255, c & 255, (int) (Mth.clamp(a, 0f, 1f) * 255)).setLight(0xF000F0);
    }

    /** Billboard cuadrado de cara a la camara (mismo formato que los de BlackHoles). */
    private static final class BlackHolesBridge {
        static void quad(VertexConsumer vc, Matrix4f m, Vec3 c, Vector3f l, Vector3f u, float s, int col, float a) {
            float h = s * 0.5f;
            vv(vc, m, c.x - l.x() * h - u.x() * h, c.y - l.y() * h - u.y() * h, c.z - l.z() * h - u.z() * h, 1, 1, col, a);
            vv(vc, m, c.x + l.x() * h - u.x() * h, c.y + l.y() * h - u.y() * h, c.z + l.z() * h - u.z() * h, 0, 1, col, a);
            vv(vc, m, c.x + l.x() * h + u.x() * h, c.y + l.y() * h + u.y() * h, c.z + l.z() * h + u.z() * h, 0, 0, col, a);
            vv(vc, m, c.x - l.x() * h + u.x() * h, c.y - l.y() * h + u.y() * h, c.z - l.z() * h + u.z() * h, 1, 0, col, a);
        }

        private static void vv(VertexConsumer vc, Matrix4f m, double x, double y, double z, float uu, float vq, int c, float a) {
            vc.addVertex(m, (float) x, (float) y, (float) z).setUv(uu, vq)
              .setColor((c >> 16) & 255, (c >> 8) & 255, c & 255, (int) (Mth.clamp(a, 0f, 1f) * 255)).setLight(0xF000F0);
        }
    }
}
