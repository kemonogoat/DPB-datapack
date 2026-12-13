package dpb.vfx.client;

import com.mojang.blaze3d.vertex.VertexConsumer;
import dpb.vfx.VfxPayload;
import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.client.renderer.RenderType;
import net.minecraft.util.Mth;
import net.minecraft.world.level.levelgen.Heightmap;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.client.event.ClientTickEvent;
import net.neoforged.neoforge.client.event.RenderLevelStageEvent;
import org.joml.Matrix4f;
import org.joml.Vector3f;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Random;

/**
 * DPB mod 1.0.36: lo visual de BILINEAR / TRILINEAR BOUNCING (servidor: dpb.ai.dragon.Bouncing; VfxPayload.BOUNCING, count =
 * evento: 0 empieza (size = 0 bi, 1 tri; life = tick final), 1 rebote, 2 choque, 3 golpe a un jugador, 4 parado, 5 fin).
 * Sustituye a las 1.763 funciones de particulas: matriz de lineas que suben por los planos (bi) o por las paredes y cruzan el techo
 * (tri), paredes moradas translucidas del cubo, rejilla del suelo que se extiende en el aviso, pulsos rosas que recorren los planos,
 * brillos en los cruces de la rejilla cada 10 ticks y chispas de rebotes, choques, golpes y final. Los marcos de luz y la estela de
 * las bolas siguen siendo FRAME y COMET.
 * Ejecutor: cliente. Forzar: /dpb attack bilinear_bouncing | trilinear_bouncing.
 */
public final class BouncingFx {
    private BouncingFx() {}

    private static final Random RND = new Random();
    private static final int ERUPT = 20;

    /** Un plano de matriz: origen (abajo, en el centro del ancho), eje del ancho U, eje de subida V, ancho, alto, desfase, periodo y desde que tick se ve. */
    private record Sheet(Vec3 o, Vec3 u, Vec3 v, double w, double h, int phase, int per, int from) {}

    private static final class Spark { double x, y, z, vx, vy, vz; int age, life, color; float size; }

    private static boolean run, tri;
    private static int t, endT, fade;
    private static double cx, cy, cz;
    private static final List<Sheet> SHEETS = new ArrayList<>();
    private static final List<Spark> SPARKS = new ArrayList<>();
    private static final Map<Long, Integer> HEIGHT = new HashMap<>();

    static void init() {
        ClientHub.tick(BouncingFx::onTick);
        ClientHub.render(BouncingFx::onRender);
    }

    // DPB mod 1.0.36: paquete del servidor (count = evento) / ejecutor: cliente / forzar: /dpb attack bilinear_bouncing
    static void handle(VfxPayload p) {
        switch (p.count()) {
            case 0 -> start(p.x(), p.y(), p.z(), p.size() > 0, p.life());
            case 1 -> burst(p.x(), p.y(), p.z(), 14, 0.25, 0.7f, p.color());
            case 2 -> burst(p.x(), p.y(), p.z(), 34, 0.4, 0.9f, p.color());
            case 3 -> burst(p.x(), p.y(), p.z(), 26, 0.3, 0.8f, p.color());
            case 4 -> { if (run) { run = false; fade = 10; } }
            case 5 -> {
                if (run) { run = false; fade = 10; }
                double sx = tri ? 30 : 8, sy = tri ? 25 : 20;
                for (int i = 0; i < 90; i++)
                    spark(p.x() + (RND.nextDouble() * 2 - 1) * sx, p.y() + 22 + (RND.nextDouble() * 2 - 1) * sy, p.z() + (RND.nextDouble() * 2 - 1) * sx,
                            0.3, i % 3 == 0 ? p.color() : 0xFFFFFF, 0.6f);
            }
            default -> {}
        }
    }

    private static void start(double x, double y, double z, boolean cube, int end) {
        run = true; tri = cube; t = 0; endT = end; fade = 0;
        cx = x; cy = y; cz = z;
        SHEETS.clear(); HEIGHT.clear();
        Vec3 c = new Vec3(x, y - 15, z), X = new Vec3(1, 0, 0), Z = new Vec3(0, 0, 1), Y = new Vec3(0, 1, 0);
        if (!tri) {
            SHEETS.add(new Sheet(c, X, Y, 200, 57.5, 0, 72, ERUPT));
            SHEETS.add(new Sheet(c, Z, Y, 200, 57.5, 23, 72, ERUPT));
        } else {
            SHEETS.add(new Sheet(c.add(0, 0, 40), X, Y, 80, 55, 0, 90, 20));
            SHEETS.add(new Sheet(c.add(-40, 0, 0), Z, Y, 80, 55, 25, 90, 22));
            SHEETS.add(new Sheet(c.add(0, 0, -40), X, Y, 80, 55, 50, 90, 24));
            SHEETS.add(new Sheet(c.add(40, 0, 0), Z, Y, 80, 55, 75, 90, 26));
            SHEETS.add(new Sheet(new Vec3(x, y + 40, z + 40), X, new Vec3(0, 0, -1), 80, 80, 13, 90, 30));
        }
    }

    private static void burst(double x, double y, double z, int n, double sp, float size, int col) {
        for (int i = 0; i < n; i++) spark(x, y, z, sp, i % 2 == 0 ? 0xFFFFFF : col, size);
    }

    private static void spark(double x, double y, double z, double sp, int col, float size) {
        if (SPARKS.size() > 1500) return;
        Spark s = new Spark();
        s.x = x; s.y = y; s.z = z;
        s.vx = (RND.nextDouble() * 2 - 1) * sp; s.vy = (RND.nextDouble() * 2 - 1) * sp; s.vz = (RND.nextDouble() * 2 - 1) * sp;
        s.life = 10 + RND.nextInt(12); s.color = col; s.size = size * (0.6f + RND.nextFloat() * 0.6f);
        SPARKS.add(s);
    }

    private static void onTick(ClientTickEvent.Post e) {
        if (Minecraft.getInstance().level == null) { run = false; fade = 0; SPARKS.clear(); return; }
        if (run) { t++; if (t > endT + 40) run = false; }
        else if (fade > 0) fade--;
        for (Iterator<Spark> it = SPARKS.iterator(); it.hasNext(); ) {
            Spark s = it.next();
            s.x += s.vx; s.y += s.vy; s.z += s.vz;
            s.vx *= 0.88; s.vy *= 0.88; s.vz *= 0.88;
            if (++s.age >= s.life) it.remove();
        }
    }

    // DPB mod 1.0.36: dibuja matriz, paredes, rejilla, pulsos, cruces y chispas / ejecutor: cliente (ClientHub) /
    // forzar: /dpb attack bilinear_bouncing | trilinear_bouncing
    private static void onRender(RenderLevelStageEvent e) {
        if (e.getStage() != RenderLevelStageEvent.Stage.AFTER_PARTICLES) return;
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null || (!run && fade == 0 && SPARKS.isEmpty())) return;
        float pt = e.getPartialTick().getGameTimeDeltaPartialTick(false);
        float tt = t + (run ? pt : 0);
        float k = run ? 1 : fade / 10f;
        MultiBufferSource.BufferSource bs = VfxBuffers.get();
        Matrix4f m = e.getPoseStack().last().pose();
        Vec3 cp = e.getCamera().getPosition();
        Vector3f l = e.getCamera().getLeftVector(), u = e.getCamera().getUpVector();

        // paredes y techo del cubo (mezcla normal)
        if (tri && (run || fade > 0) && tt >= ERUPT) {
            RenderType rt = ClientVfx.spriteType("px", true, false);
            VertexConsumer vc = bs.getBuffer(rt);
            for (Sheet s : SHEETS) {
                if (tt < s.from) continue;
                float a = Math.min(1, (tt - s.from) / 6f) * k;
                Vec3 v = s.v.scale(s.h), half = s.u.scale(s.w / 2);
                Vec3 o = s.o.subtract(cp);
                quad(vc, m, o.subtract(half), o.add(half), o.add(half).add(v), o.subtract(half).add(v), 0xCC81EE, (int) (110 * a));
            }
            bs.endBatch(rt);
        }

        RenderType add = ClientVfx.spriteType("px", false, false);
        VertexConsumer vc = bs.getBuffer(add);
        if (run || fade > 0) {
            if (tt >= ERUPT) matrix(vc, m, cp, tt, k);
            grid(vc, m, cp, tt, k);
        }
        bs.endBatch(add);

        RenderType gt = ClientVfx.spriteType("glow", false, true);
        VertexConsumer g = bs.getBuffer(gt);
        if (run || fade > 0) {
            if (tt >= ERUPT) heads(g, m, l, u, cp, tt, k);
            if (tt >= ERUPT) pulses(g, m, l, u, cp, tt, k);
        }
        for (Spark s : SPARKS) {
            float a = 1 - (s.age + pt) / s.life;
            Vec3 c = new Vec3(s.x + s.vx * pt - cp.x, s.y + s.vy * pt - cp.y, s.z + s.vz * pt - cp.z);
            bill(g, m, l, u, c, s.size, s.color, (int) (230 * a));
        }
        bs.endBatch(gt);
        VfxBuffers.flush();
    }

    private static int colHash(int i, int sheet) {
        int h = i * 73856093 ^ sheet * 19349663;
        h ^= h >>> 13; h *= 0x5bd1e995; h ^= h >>> 15;
        return h & 0x7fffffff;
    }

    /** Colas de la matriz: 16 columnas por cada 20 bloques, 2 cabezas por columna que suben y vuelven a empezar. */
    private static void matrix(VertexConsumer vc, Matrix4f m, Vec3 cp, float tt, float k) {
        for (int si = 0; si < SHEETS.size(); si++) {
            Sheet s = SHEETS.get(si);
            if (tt < s.from) continue;
            float a0 = Math.min(1, (tt - s.from) / 8f) * k;
            int cols = (int) (s.w / 1.25);
            Vec3 nrm = s.u.cross(s.v);
            for (int c = 0; c < cols; c++) {
                int h = colHash(c, si);
                double off = -s.w / 2 + (c + 0.5) * 1.25 + ((h & 255) / 255.0 - 0.5) * 0.4;
                Vec3 base = s.o.add(s.u.scale(off));
                if (base.distanceToSqr(cp) > 110 * 110) continue;
                int tail = tri ? 0xFFE14D : ((h >> 8) % 4 == 0 ? 0xFFA96A : 0x00E5FF);
                float ph = (h >> 10) % s.per;
                for (int hd = 0; hd < 2; hd++) {
                    double y = ((tt + s.phase + ph + hd * s.per / 2f) % s.per) / s.per * s.h;
                    double len = Math.min(7, y);
                    if (len < 0.3) continue;
                    Vec3 top = base.add(s.v.scale(y)).subtract(cp), bot = base.add(s.v.scale(y - len)).subtract(cp);
                    Vec3 w = s.u.scale(0.11);
                    Vec3 lift = nrm.scale(0.02);
                    vtx(vc, m, bot.subtract(w).add(lift), tail, 0);
                    vtx(vc, m, bot.add(w).add(lift), tail, 0);
                    vtx(vc, m, top.add(w).add(lift), tail, (int) (200 * a0));
                    vtx(vc, m, top.subtract(w).add(lift), tail, (int) (200 * a0));
                }
            }
        }
    }

    /** Cabezas brillantes de la matriz. */
    private static void heads(VertexConsumer g, Matrix4f m, Vector3f l, Vector3f u, Vec3 cp, float tt, float k) {
        for (int si = 0; si < SHEETS.size(); si++) {
            Sheet s = SHEETS.get(si);
            if (tt < s.from) continue;
            float a0 = Math.min(1, (tt - s.from) / 8f) * k;
            int cols = (int) (s.w / 1.25);
            for (int c = 0; c < cols; c++) {
                int h = colHash(c, si);
                double off = -s.w / 2 + (c + 0.5) * 1.25 + ((h & 255) / 255.0 - 0.5) * 0.4;
                Vec3 base = s.o.add(s.u.scale(off));
                if (base.distanceToSqr(cp) > 110 * 110) continue;
                int head = tri ? 0x8B9FFF : ((h >> 8) % 4 == 0 ? 0xFFA96A : 0x9FF6FF);
                float ph = (h >> 10) % s.per;
                for (int hd = 0; hd < 2; hd++) {
                    double y = ((tt + s.phase + ph + hd * s.per / 2f) % s.per) / s.per * s.h;
                    bill(g, m, l, u, base.add(s.v.scale(y)).subtract(cp), 0.7f, head, (int) (220 * a0));
                }
            }
        }
    }

    /** Rejilla del suelo: en el aviso las lineas se extienden desde el centro hasta el borde y luego se apagan. */
    private static void grid(VertexConsumer vc, Matrix4f m, Vec3 cp, float tt, float k) {
        float rad = tri ? 40 : 90;
        float a = tt < ERUPT ? 1 : Math.max(0, 1 - (tt - ERUPT) / 20f);
        if (a <= 0) return;
        float d = Math.min(rad, (tt + 1) * rad / ERUPT);
        int alpha = (int) (170 * a * k);
        int lo = tri ? -30 : -90;
        for (int o = lo; o <= -lo; o += 20) {
            for (int axis = 0; axis < 2; axis++)
                for (float s = -d; s < d; s += 2) {
                    float s2 = Math.min(d, s + 2);
                    double x0 = axis == 0 ? cx + o : cx + s, z0 = axis == 0 ? cz + s : cz + o;
                    double x1 = axis == 0 ? cx + o : cx + s2, z1 = axis == 0 ? cz + s2 : cz + o;
                    double y0 = floor(x0, z0) + 0.15, y1 = floor(x1, z1) + 0.15;
                    double wx = axis == 0 ? 0.18 : 0, wz = axis == 0 ? 0 : 0.18;
                    Vec3 p0 = new Vec3(x0, y0, z0).subtract(cp), p1 = new Vec3(x1, y1, z1).subtract(cp), w = new Vec3(wx, 0, wz);
                    quad(vc, m, p0.subtract(w), p0.add(w), p1.add(w), p1.subtract(w), 0x2EFF9B, alpha);
                }
        }
    }

    /** Pulsos rosas que recorren los planos (van y vuelven a 3 bloques/tick) y brillos en los cruces de la rejilla cada 10 ticks. */
    private static void pulses(VertexConsumer g, Matrix4f m, Vector3f l, Vector3f u, Vec3 cp, float tt, float k) {
        float rad = tri ? 40 : 90;
        float d = Math.abs(((tt * 3) % (2 * rad)) - rad);
        float y = (float) (cy + ((tt % 24) - 12));
        int lo = tri ? -30 : -90, hi = -lo;
        for (int o = lo; o <= hi; o += 20) {
            Vec3 a = new Vec3(cx + o, y, cz + d).subtract(cp), b = new Vec3(cx - d, y, cz + o).subtract(cp);
            bill(g, m, l, u, a, 2.2f, 0xFF77B8, (int) (200 * k));
            bill(g, m, l, u, a, 0.8f, 0xFFFFFF, (int) (230 * k));
            bill(g, m, l, u, b, 2.2f, 0xFF77B8, (int) (200 * k));
            bill(g, m, l, u, b, 0.8f, 0xFFFFFF, (int) (230 * k));
        }
        float age = tt % 10;
        if (age > 8) return;
        int alpha = (int) (220 * (1 - age / 8f) * k);
        for (int gx = lo; gx <= hi; gx += 20)
            for (int gz = lo; gz <= hi; gz += 20) {
                double x = cx + gx, z = cz + gz;
                if ((x - cp.x) * (x - cp.x) + (z - cp.z) * (z - cp.z) > 56 * 56) continue;
                Vec3 c = new Vec3(x, floor(x, z) + 0.5, z).subtract(cp);
                bill(g, m, l, u, c, 2.4f, 0x2EFF9B, alpha);
                bill(g, m, l, u, c.add(0, 0.4, 0), 0.9f, 0xFFFFFF, alpha);
            }
    }

    private static int floor(double x, double z) {
        int ix = Mth.floor(x), iz = Mth.floor(z);
        long key = ((long) ix << 32) ^ (iz & 0xffffffffL);
        return HEIGHT.computeIfAbsent(key, kk -> {
            var lv = Minecraft.getInstance().level;
            return lv == null ? (int) cy : lv.getHeight(Heightmap.Types.MOTION_BLOCKING, ix, iz);
        });
    }

    private static void quad(VertexConsumer vc, Matrix4f m, Vec3 a, Vec3 b, Vec3 c, Vec3 d, int col, int alpha) {
        vtx(vc, m, a, col, alpha); vtx(vc, m, b, col, alpha); vtx(vc, m, c, col, alpha); vtx(vc, m, d, col, alpha);
    }

    private static void vtx(VertexConsumer vc, Matrix4f m, Vec3 p, int c, int a) {
        vc.addVertex(m, (float) p.x, (float) p.y, (float) p.z).setUv(0.5f, 0.5f).setColor(c >> 16 & 255, c >> 8 & 255, c & 255, Mth.clamp(a, 0, 255)).setLight(ClientVfx.FULL_LIGHT);
    }

    private static void bill(VertexConsumer g, Matrix4f m, Vector3f l, Vector3f u, Vec3 c, float s, int col, int a) {
        if (a <= 0) return;
        float h = s / 2;
        float lx = l.x * h, ly = l.y * h, lz = l.z * h, ux = u.x * h, uy = u.y * h, uz = u.z * h;
        int r = col >> 16 & 255, gg = col >> 8 & 255, b = col & 255, aa = Mth.clamp(a, 0, 255);
        g.addVertex(m, (float) (c.x + lx - ux), (float) (c.y + ly - uy), (float) (c.z + lz - uz)).setUv(0, 1).setColor(r, gg, b, aa).setLight(ClientVfx.FULL_LIGHT);
        g.addVertex(m, (float) (c.x - lx - ux), (float) (c.y - ly - uy), (float) (c.z - lz - uz)).setUv(1, 1).setColor(r, gg, b, aa).setLight(ClientVfx.FULL_LIGHT);
        g.addVertex(m, (float) (c.x - lx + ux), (float) (c.y - ly + uy), (float) (c.z - lz + uz)).setUv(1, 0).setColor(r, gg, b, aa).setLight(ClientVfx.FULL_LIGHT);
        g.addVertex(m, (float) (c.x + lx + ux), (float) (c.y + ly + uy), (float) (c.z + lz + uz)).setUv(0, 0).setColor(r, gg, b, aa).setLight(ClientVfx.FULL_LIGHT);
    }
}
