package dpb.vfx.client;

import com.mojang.blaze3d.vertex.VertexConsumer;
import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.util.Mth;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.phys.Vec3;
import org.joml.Matrix4f;
import org.joml.Vector3f;

import java.util.ArrayList;
import java.util.List;
import java.util.Random;

/**
 * DPB mod 1.0.5: proyectiles pixelados de los blazes de Crystal Raid (estilo de la referencia del usuario, colores por blaze):
 * cabeza de cuadrados emisivos por capas con halo, cola de pixeles/chispas y explosion propia al impactar.
 * Estilos: 0 FIRE BLAST (naranja), 1 BLUE SWIFT (azul, alargado), 2 SPLIT WAVE (media luna azul), 3 PINK SPARKS (rosa,
 * destellos de 4 puntas), 4 EMBER SHOT (brasa pequena). Todo con el render propio (VfxBuffers): se ve con shaders (Iris).
 */
final class PixelShots {
    private PixelShots() {}

    static final int FIRE = 0, BLUE = 1, SPLIT = 2, PINK = 3, EMBER = 4;
    /** paletas: del centro (claro) al borde (oscuro) */
    private static final int[][] PAL = {
            {0xFFFFFF, 0xFFF27A, 0xFFB02A, 0xFF5A14, 0xA02008},
            {0xFFFFFF, 0xCFF6FF, 0x5FD0FF, 0x2A7BFF, 0x1838B0},
            {0xFFFFFF, 0xBFEFFF, 0x4FB8FF, 0x2060E8, 0x10308A},
            {0xFFFFFF, 0xFFC2F4, 0xFF5AD8, 0xD020B0, 0x6A1070},
            {0xFFFFFF, 0xFFD25A, 0xFF7A1A, 0xC03A08, 0x601806}};
    private static final Random RND = new Random();

    private static final class Shot { int ent, style, age, life; float size; Vec3 pos, prev, dir = new Vec3(0, 0, 1); boolean attached; }
    private static final List<Shot> SHOTS = new ArrayList<>();

    static boolean empty() { return SHOTS.isEmpty(); }
    static void clear() { SHOTS.clear(); }

    /** Pegado a una entidad (ent != 0) o un fotograma suelto en (x, y, z) mirando a (dx, dy, dz). */
    static void shot(int ent, double x, double y, double z, double dx, double dy, double dz, int style, float size, int life) {
        Shot s = null;
        if (ent != 0) for (Shot o : SHOTS) if (o.ent == ent) { s = o; break; }
        if (s == null) { if (SHOTS.size() >= 96) return; s = new Shot(); SHOTS.add(s); }
        Minecraft mc = Minecraft.getInstance();
        s.ent = ent; s.attached = ent != 0 && mc.level != null && mc.level.getEntity(ent) != null; s.style = Mth.clamp(style, 0, 4); s.size = Math.max(0.1f, size);
        s.life = s.age + Math.max(2, life);
        Vec3 np = new Vec3(x, y, z);
        if (!s.attached) {
            Vec3 d = new Vec3(dx, dy, dz);
            if (d.lengthSqr() > 1e-6) s.dir = d.normalize();
            else if (s.pos != null && np.distanceToSqr(s.pos) > 1e-4) s.dir = np.subtract(s.pos).normalize();
        }
        s.prev = s.pos == null ? np : s.pos;
        s.pos = np;
    }

    /** Explosion/impacto del estilo en (x, y, z). */
    static void hit(double x, double y, double z, int style, float s) {
        int[] p = PAL[Mth.clamp(style, 0, 4)];
        switch (style) {
            case FIRE -> {
                ClientVfx.add(13, x, y, z, p[1], s * 3f, 6);
                ClientVfx.add(0, x, y, z, p[2], s * 4f, 9);
                for (int i = 0; i < 28; i++) {
                    Vec3 d = rdir(); double sp = (0.08 + RND.nextDouble() * 0.17) * s;
                    ClientVfx.P q = ClientVfx.add(8, x, y, z, p[RND.nextInt(5)], s * (0.3f + RND.nextFloat() * 0.4f), 10 + RND.nextInt(10));
                    q.vx = d.x * sp; q.vy = d.y * sp + 0.02; q.vz = d.z * sp; q.drag = 0.86f;
                }
                for (int i = 0; i < 6; i++) {
                    Vec3 d = rdir();
                    ClientVfx.P q = ClientVfx.add(2, x + d.x * s * 0.6, y + d.y * s * 0.4, z + d.z * s * 0.6, 0x3A1A0C, s * 1.3f, 24 + RND.nextInt(12));
                    q.vy = 0.02; q.drag = 0.92f; q.rot = RND.nextFloat() * 6.28f; q.spin = (RND.nextFloat() - 0.5f) * 0.05f;
                }
                embers(x, y, z, s, 10, p);
            }
            case BLUE -> {
                ClientVfx.add(13, x, y, z, 0xFFFFFF, s * 2.5f, 6);
                ClientVfx.add(0, x, y, z, p[2], s * 3f, 8);
                for (int i = 0; i < 14; i++) {   // estrella de rayos rotos
                    Vec3 d = rdir(); double ln = s * (1.5 + RND.nextDouble() * 1.5);
                    ClientVfx.P q = ClientVfx.add(6, x, y, z, p[1 + RND.nextInt(2)], 0.12f * s + 0.04f, 7 + RND.nextInt(3));
                    q.ex = d.x * ln; q.ey = d.y * ln; q.ez = d.z * ln; q.drag = 1f;
                }
                for (int i = 0; i < 18; i++) {   // fragmentos
                    Vec3 d = rdir(); double sp = (0.15 + RND.nextDouble() * 0.25) * s;
                    ClientVfx.P q = ClientVfx.add(8, x, y, z, p[RND.nextInt(4)], s * (0.2f + RND.nextFloat() * 0.3f), 8 + RND.nextInt(8));
                    q.vx = d.x * sp; q.vy = d.y * sp; q.vz = d.z * sp; q.drag = 0.8f;
                }
            }
            case SPLIT -> {
                for (int k = 0; k < 3; k++) {   // ondas que se abren
                    ClientVfx.P q = ClientVfx.add(18, x, y, z, p[1 + k], s * (2.4f + k * 0.8f), 14 + k * 3);
                    q.delay = k * 3;
                }
                ClientVfx.add(0, x, y, z, p[2], s * 2.6f, 8);
                for (int i = 0; i < 20; i++) {   // remolino de pixeles
                    double a = RND.nextDouble() * Math.PI * 2, r = s * (0.4 + RND.nextDouble() * 0.8);
                    ClientVfx.P q = ClientVfx.add(8, x + Math.cos(a) * r, y + (RND.nextDouble() - 0.5) * s, z + Math.sin(a) * r, p[RND.nextInt(4)], s * (0.18f + RND.nextFloat() * 0.25f), 10 + RND.nextInt(8));
                    double sp = 0.12 * s;
                    q.vx = -Math.sin(a) * sp + Math.cos(a) * 0.04; q.vz = Math.cos(a) * sp + Math.sin(a) * 0.04; q.vy = 0.01; q.drag = 0.9f;
                }
            }
            case PINK -> {
                ClientVfx.add(13, x, y, z, p[2], s * 2f, 6);
                for (int i = 0; i < 16; i++) {   // destellos de 4 puntas que aparecen y titilan
                    Vec3 d = rdir(); double r = s * (0.3 + RND.nextDouble() * 1.6);
                    ClientVfx.P q = ClientVfx.add(19, x + d.x * r, y + d.y * r, z + d.z * r, p[RND.nextInt(3)], s * (0.5f + RND.nextFloat() * 0.7f), 10 + RND.nextInt(8));
                    q.delay = RND.nextInt(8); q.rot = RND.nextFloat() * 6.28f;
                }
                for (int i = 0; i < 10; i++) {
                    Vec3 d = rdir(); double sp = 0.08 * s;
                    ClientVfx.P q = ClientVfx.add(8, x, y, z, p[1 + RND.nextInt(3)], s * 0.18f, 10 + RND.nextInt(8));
                    q.vx = d.x * sp; q.vy = d.y * sp; q.vz = d.z * sp; q.drag = 0.88f;
                }
            }
            default -> {   // EMBER
                ClientVfx.P st = ClientVfx.add(19, x, y, z, p[2], s * 1.8f, 8);
                st.rot = 0.4f;
                ClientVfx.add(0, x, y, z, p[2], s * 2f, 6);
                for (int i = 0; i < 12; i++) {
                    Vec3 d = rdir(); double sp = (0.06 + RND.nextDouble() * 0.12) * s;
                    ClientVfx.P q = ClientVfx.add(8, x, y, z, p[RND.nextInt(4)], s * (0.15f + RND.nextFloat() * 0.2f), 8 + RND.nextInt(8));
                    q.vx = d.x * sp; q.vy = d.y * sp; q.vz = d.z * sp; q.drag = 0.86f;
                }
                embers(x, y, z, s, 5, p);
            }
        }
    }

    private static void embers(double x, double y, double z, float s, int n, int[] p) {
        for (int i = 0; i < n; i++) {
            ClientVfx.P q = ClientVfx.add(10, x, y, z, p[2 + RND.nextInt(2)], 0.08f + RND.nextFloat() * 0.06f, 18 + RND.nextInt(14));
            q.vx = (RND.nextDouble() - 0.5) * 0.3 * s; q.vz = (RND.nextDouble() - 0.5) * 0.3 * s; q.vy = 0.12 + RND.nextDouble() * 0.2; q.grav = 0.03f;
        }
    }

    private static Vec3 rdir() {
        Vec3 d = new Vec3(RND.nextGaussian(), RND.nextGaussian(), RND.nextGaussian());
        return d.lengthSqr() < 1e-6 ? new Vec3(0, 1, 0) : d.normalize();
    }

    /** Cada tick: sigue a su entidad, calcula la direccion y suelta la cola. */
    static void tick(Minecraft mc) {
        SHOTS.removeIf(s -> {
            s.age++;
            if (s.attached) {
                Entity en = mc.level.getEntity(s.ent);
                if (en == null) return s.age > 3;
                Vec3 np = en.position().add(0, en.getBbHeight() * 0.5, 0);
                if (s.pos != null && np.distanceToSqr(s.pos) > 1e-4) s.dir = np.subtract(s.pos).normalize();
                s.prev = s.pos == null ? np : s.pos;
                s.pos = np;
            }
            if (s.age > s.life || s.pos == null) return true;
            tail(s);
            return false;
        });
    }

    private static void tail(Shot s) {
        int[] p = PAL[s.style];
        Vec3 d = s.dir, b = s.pos.subtract(d.scale(s.size * 0.5));
        float z = s.size;
        switch (s.style) {
            case FIRE -> {
                for (int i = 0; i < 3; i++) {
                    Vec3 o = rdir().scale(z * 0.3);
                    ClientVfx.P q = ClientVfx.add(8, b.x + o.x, b.y + o.y, b.z + o.z, p[1 + RND.nextInt(4)], z * (0.25f + RND.nextFloat() * 0.25f), 8 + RND.nextInt(6));
                    q.vx = -d.x * 0.06 + RND.nextGaussian() * 0.02; q.vy = -d.y * 0.06 + 0.015; q.vz = -d.z * 0.06 + RND.nextGaussian() * 0.02; q.drag = 0.85f;
                }
                if (RND.nextInt(3) == 0) {
                    ClientVfx.P q = ClientVfx.add(10, b.x, b.y, b.z, p[2 + RND.nextInt(2)], 0.07f, 14 + RND.nextInt(8));
                    q.vx = RND.nextGaussian() * 0.05; q.vz = RND.nextGaussian() * 0.05; q.vy = 0.05; q.grav = 0.02f;
                }
            }
            case BLUE, SPLIT -> {
                for (int i = 0; i < (s.style == SPLIT ? 3 : 2); i++) {
                    Vec3 o = side(d).scale((RND.nextDouble() - 0.5) * z * (s.style == SPLIT ? 1.6 : 0.6));
                    ClientVfx.P q = ClientVfx.add(11, b.x + o.x, b.y + o.y, b.z + o.z, p[1 + RND.nextInt(3)], 0.07f + z * 0.05f, 6 + RND.nextInt(5));
                    q.vx = -d.x * 0.3; q.vy = -d.y * 0.3; q.vz = -d.z * 0.3; q.drag = 0.8f;
                }
                ClientVfx.P q = ClientVfx.add(8, b.x, b.y, b.z, p[2 + RND.nextInt(2)], z * 0.2f, 6 + RND.nextInt(4));
                q.vx = -d.x * 0.08 + RND.nextGaussian() * 0.02; q.vy = -d.y * 0.08 + RND.nextGaussian() * 0.02; q.vz = -d.z * 0.08 + RND.nextGaussian() * 0.02;
            }
            case PINK -> {
                if (RND.nextInt(2) == 0) {
                    Vec3 o = rdir().scale(z * 0.6);
                    ClientVfx.P q = ClientVfx.add(19, b.x + o.x - d.x * z, b.y + o.y - d.y * z, b.z + o.z - d.z * z, p[RND.nextInt(3)], z * (0.35f + RND.nextFloat() * 0.35f), 10 + RND.nextInt(6));
                    q.rot = RND.nextFloat() * 6.28f;
                }
                for (int i = 0; i < 2; i++) {
                    Vec3 o = rdir().scale(z * 0.25);
                    ClientVfx.P q = ClientVfx.add(8, b.x + o.x, b.y + o.y, b.z + o.z, p[1 + RND.nextInt(3)], z * 0.16f, 8 + RND.nextInt(6));
                    q.vx = -d.x * 0.05; q.vy = -d.y * 0.05; q.vz = -d.z * 0.05; q.drag = 0.9f;
                }
            }
            default -> {
                ClientVfx.P q = ClientVfx.add(8, b.x, b.y, b.z, p[1 + RND.nextInt(3)], z * (0.2f + RND.nextFloat() * 0.2f), 6 + RND.nextInt(4));
                q.vx = -d.x * 0.05 + RND.nextGaussian() * 0.015; q.vy = -d.y * 0.05 + 0.01; q.vz = -d.z * 0.05 + RND.nextGaussian() * 0.015; q.drag = 0.85f;
            }
        }
    }

    /** Vector lateral (perpendicular a d, horizontal si se puede). */
    private static Vec3 side(Vec3 d) {
        Vec3 r = d.cross(new Vec3(0, 1, 0));
        return r.lengthSqr() < 1e-4 ? new Vec3(1, 0, 0) : r.normalize();
    }

    /** Cabezas: capas de cuadrados emisivos (px) con halo suave (glow). */
    static void draw(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, float pt, Vector3f left, Vector3f up) {
        if (SHOTS.isEmpty()) return;
        VertexConsumer gl = bs.getBuffer(ClientVfx.spriteType("glow", false, true));
        for (Shot s : SHOTS) {
            Vec3 c = pos(s, pt).subtract(cp);
            int[] p = PAL[s.style];
            quad(gl, m, c, left, up, s.size * (s.style == EMBER ? 2.6f : 2.4f), p[2], 0.45f);
        }
        VertexConsumer px = bs.getBuffer(ClientVfx.spriteType("px", false, false));
        for (Shot s : SHOTS) {
            Vec3 c = pos(s, pt).subtract(cp);
            int[] p = PAL[s.style];
            float z = s.size, fl = 0.92f + 0.08f * Mth.sin((s.age + pt) * 1.3f);
            Vec3 d = s.dir;
            switch (s.style) {
                case BLUE -> {   // cometa alargado: bolas cada vez menores hacia atras
                    for (int k = 4; k >= 1; k--) quad(px, m, c.subtract(d.scale(z * 0.32 * k)), left, up, z * (1f - k * 0.17f), p[Math.min(4, k)], 0.9f - k * 0.12f);
                    layers(px, m, c, left, up, z * fl, p);
                }
                case SPLIT -> {   // media luna que empuja hacia delante
                    Vec3 r = side(d);
                    for (int i = -7; i <= 7; i++) {
                        double a = i / 7.0 * Math.toRadians(75);
                        Vec3 o = r.scale(Math.sin(a) * z * 1.3).subtract(d.scale((1 - Math.cos(a)) * z * 1.0));
                        int k = Math.abs(i) < 3 ? 1 : Math.abs(i) < 6 ? 2 : 3;
                        quad(px, m, c.add(o), left, up, z * (0.42f - Math.abs(i) * 0.02f), p[k], 0.95f);
                    }
                    quad(px, m, c, left, up, z * 0.5f * fl, p[0], 1f);
                }
                case PINK -> {   // nucleo magenta alargado con punta blanca
                    for (int k = 3; k >= 1; k--) quad(px, m, c.subtract(d.scale(z * 0.4 * k)), left, up, z * (0.8f - k * 0.15f), p[1 + Math.min(3, k)], 0.8f);
                    layers(px, m, c, left, up, z * fl, p);
                }
                default -> layers(px, m, c, left, up, z * fl, p);
            }
        }
        // destellos de 4 puntas giratorios alrededor de las bolas rosas
        VertexConsumer st = bs.getBuffer(ClientVfx.spriteType("spark4", false, false));
        for (Shot s : SHOTS) {
            if (s.style != PINK) continue;
            Vec3 c = pos(s, pt).subtract(cp);
            float t = s.age + pt;
            for (int k = 0; k < 3; k++) {
                double a = t * 0.35 + k * Math.PI * 2 / 3;
                Vec3 o = new Vec3(left.x() * Math.cos(a) + up.x() * Math.sin(a), left.y() * Math.cos(a) + up.y() * Math.sin(a), left.z() * Math.cos(a) + up.z() * Math.sin(a)).scale(s.size * 0.9);
                quad(st, m, c.add(o), left, up, s.size * (0.5f + 0.2f * Mth.sin(t * 0.9f + k)), PAL[PINK][1], 0.9f);
            }
        }
    }

    private static Vec3 pos(Shot s, float pt) { return s.prev == null ? s.pos : s.prev.lerp(s.pos, pt); }

    private static void layers(VertexConsumer vc, Matrix4f m, Vec3 c, Vector3f l, Vector3f u, float z, int[] p) {
        quad(vc, m, c, l, u, z, p[3], 0.95f);
        quad(vc, m, c, l, u, z * 0.78f, p[2], 1f);
        quad(vc, m, c, l, u, z * 0.56f, p[1], 1f);
        quad(vc, m, c, l, u, z * 0.32f, p[0], 1f);
    }

    private static void quad(VertexConsumer vc, Matrix4f m, Vec3 c, Vector3f l, Vector3f u, float s, int col, float a) {
        float h = s * 0.5f;
        int r = (col >> 16) & 255, g = (col >> 8) & 255, b = col & 255, al = (int) (Mth.clamp(a, 0f, 1f) * 255);
        vtx(vc, m, c.x - l.x() * h - u.x() * h, c.y - l.y() * h - u.y() * h, c.z - l.z() * h - u.z() * h, 1, 1, r, g, b, al);
        vtx(vc, m, c.x + l.x() * h - u.x() * h, c.y + l.y() * h - u.y() * h, c.z + l.z() * h - u.z() * h, 0, 1, r, g, b, al);
        vtx(vc, m, c.x + l.x() * h + u.x() * h, c.y + l.y() * h + u.y() * h, c.z + l.z() * h + u.z() * h, 0, 0, r, g, b, al);
        vtx(vc, m, c.x - l.x() * h + u.x() * h, c.y - l.y() * h + u.y() * h, c.z - l.z() * h + u.z() * h, 1, 0, r, g, b, al);
    }

    private static void vtx(VertexConsumer vc, Matrix4f m, double x, double y, double z, float uu, float vv, int r, int g, int b, int a) {
        vc.addVertex(m, (float) x, (float) y, (float) z).setUv(uu, vv).setColor(r, g, b, a).setLight(0xF000F0);
    }
}
