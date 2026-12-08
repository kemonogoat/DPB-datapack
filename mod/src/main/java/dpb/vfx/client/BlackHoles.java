package dpb.vfx.client;

import com.mojang.blaze3d.vertex.VertexConsumer;
import net.minecraft.client.Minecraft;
import net.minecraft.client.player.LocalPlayer;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.client.renderer.RenderType;
import net.minecraft.core.particles.ParticleTypes;
import net.minecraft.util.Mth;
import net.minecraft.world.phys.Vec3;
import org.joml.Matrix4f;
import org.joml.Vector3f;

import java.util.ArrayList;
import java.util.List;
import java.util.Random;

/**
 * DPB mod 1.0.6: AGUJERO NEGRO (sustituye al tornado; servidor: dpb.ai.dragon.BlackHole). Estilo de pixeles como el resto:
 * horizonte negro con anillo de fotones, disco de acrecion morado inclinado que gira (mas rapido cerca del centro) y cae en
 * espiral, dos brazos de espiral, lineas de energia que vienen desde lejos curvandose hacia dentro, particulas de portal de
 * vanilla que llegan desde 30 bloques y la atraccion del jugador local (cada vez mas fuerte cuanto mas cerca).
 * Edad: 1..40 se forma (aviso en el suelo), 41..340 activo, despues se cierra.
 */
final class BlackHoles {
    private BlackHoles() {}

    private static final int WARN = 40;
    private static final double R = 2.6, PULL = 20, LIFT = 3.5;   // 1.0.6: tiro constante en 20 bloques
    private static final Random RND = new Random();

    private static final class Streak { Vec3 p, v; int age, col; }
    private static final class H { double x, y, z; int age, life, quiet; long seed; final List<Streak> st = new ArrayList<>(); }
    private static final List<H> HOLES = new ArrayList<>();

    static boolean empty() { return HOLES.isEmpty(); }
    static void clear() { HOLES.clear(); }

    /** Paquete del servidor: crea o sincroniza (edad) el agujero de esa posicion. */
    static void sync(double x, double y, double z, int life, int age) {
        for (H h : HOLES) if (Math.abs(h.x - x) < 1 && Math.abs(h.z - z) < 1) { h.age = age; h.life = life; h.quiet = 0; return; }
        if (HOLES.size() >= 4) return;
        H h = new H();
        h.x = x; h.y = y; h.z = z; h.age = age; h.life = life; h.seed = RND.nextLong();
        HOLES.add(h);
    }

    /** Escala 0..1: crece en el aviso y se encoge en los ultimos 20 ticks. */
    private static float scale(H h, float pt) {
        float a = h.age + pt;
        float s = a < WARN ? ClientVfxMath.sm(a / WARN) * 0.85f + 0.15f * (a / WARN) : 1f;
        float end = (h.life - a) / 20f;
        return Mth.clamp(Math.min(s, end), 0f, 1f);
    }

    static void tick(Minecraft mc) {
        HOLES.removeIf(h -> ++h.age > h.life + 2 || ++h.quiet > 40);
        LocalPlayer pl = mc.player;
        for (H h : HOLES) {
            float s = scale(h, 0);
            boolean active = h.age > WARN;
            Vec3 c = new Vec3(h.x, h.y, h.z);
            double camD = pl == null ? 0 : pl.position().distanceTo(c);
            // particulas de portal de vanilla que llegan al centro desde lejos (la particula de portal va de x+d a x)
            if (camD < 120) {
                int n = active ? 10 : 3;
                for (int i = 0; i < n; i++) {
                    double r = 8 + RND.nextDouble() * 26, a = RND.nextDouble() * Math.PI * 2, yy = (RND.nextDouble() - 0.5) * r * 0.6;
                    mc.level.addAlwaysVisibleParticle(ParticleTypes.PORTAL, true, h.x, h.y, h.z, Math.cos(a) * r, yy, Math.sin(a) * r);
                }
                if (active && RND.nextInt(3) == 0) {   // aliento de dragon girando en el disco
                    double a = RND.nextDouble() * Math.PI * 2, r = R * (1.5 + RND.nextDouble() * 3);
                    double px = h.x + Math.cos(a) * r, pz = h.z + Math.sin(a) * r;
                    mc.level.addAlwaysVisibleParticle(ParticleTypes.DRAGON_BREATH, true, px, h.y, pz, -Math.sin(a) * 0.12 - Math.cos(a) * 0.04, 0, Math.cos(a) * 0.12 - Math.sin(a) * 0.04);
                }
                if (active && RND.nextInt(2) == 0) {   // polvo/escombros del suelo que suben hacia el agujero
                    double a = RND.nextDouble() * Math.PI * 2, r = 4 + RND.nextDouble() * 10;
                    mc.level.addAlwaysVisibleParticle(ParticleTypes.REVERSE_PORTAL, true, h.x + Math.cos(a) * r, h.y - LIFT + 0.2, h.z + Math.sin(a) * r,
                            -Math.cos(a) * 0.08, 0.12, -Math.sin(a) * 0.08);
                }
            }
            // lineas de energia que vienen de lejos y se curvan hacia dentro
            if (s > 0.05f && h.st.size() < 90) for (int i = 0; i < (active ? 3 : 1); i++) {
                Streak k = new Streak();
                double r = 16 + RND.nextDouble() * 24, a = RND.nextDouble() * Math.PI * 2, yy = (RND.nextDouble() - 0.5) * r * 0.5;
                k.p = c.add(Math.cos(a) * r, yy, Math.sin(a) * r);
                Vec3 tg = new Vec3(-Math.sin(a), 0, Math.cos(a));
                k.v = tg.scale(0.25).add(c.subtract(k.p).normalize().scale(0.15));
                int[] cols = {0xFF4FD8, 0xB04CFF, 0xFFB7F2, 0xFFFFFF, 0xC68CFF};
                k.col = cols[RND.nextInt(cols.length)];
                h.st.add(k);
            }
            h.st.removeIf(k -> {
                Vec3 d = c.subtract(k.p);
                double dist = d.length();
                if (dist < R * 0.8 * Math.max(0.3, s) || ++k.age > 160) return true;
                Vec3 dn = d.scale(1 / dist);
                double acc = Math.min(0.5, 0.035 + 2.5 / (dist * dist));
                Vec3 sw = new Vec3(-dn.z, 0, dn.x).scale(0.025);
                k.v = k.v.scale(0.96).add(dn.scale(acc)).add(sw);
                if (k.v.length() > 1.6) k.v = k.v.normalize().scale(1.6);
                k.p = k.p.add(k.v);
                return false;
            });
            // atraccion del jugador local: cada vez mas fuerte al acercarse (el servidor lo traga en el horizonte)
            // 1.0.6: tambien en creativo (antes no se notaba al probar); en el borde (20) un tiro leve que se escapa corriendo,
            // a ~6 bloques iguala al sprint y mas cerca ya no se puede salir
            if (active && s > 0.5f && pl != null && !pl.isSpectator()) {
                Vec3 d = c.subtract(pl.position().add(0, pl.getBbHeight() * 0.5, 0));
                double dist = d.length();
                if (dist < PULL && dist > 0.3) {
                    double f = 1 - dist / PULL;
                    double acc = 0.025 + 0.2 * f * f;
                    Vec3 dn = d.scale(1 / dist);
                    Vec3 add = dn.scale(acc);
                    if (dist < 10) add = add.add(0, 0.05 * (1 - dist / 10), 0);   // menos gravedad cerca: te levanta
                    pl.setDeltaMovement(pl.getDeltaMovement().add(add));
                    if (dist < 12 && h.age % 8 == 0) ClientVfx.shake((float) (0.15 + 0.35 * (1 - dist / 12)), 10);
                }
            }
        }
    }

    // ---------- dibujo ----------
    static void draw(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, float pt, Vector3f left, Vector3f up) {
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) return;
        RenderType tPx = ClientVfx.spriteType("px", false, false), tGl = ClientVfx.spriteType("glow", false, true),
                tDisc = ClientVfx.spriteType("disc_px", true, false), tRing = ClientVfx.spriteType("ring_px", false, false);
        float time = (mc.level.getGameTime() % 100000L) + pt;
        for (H h : HOLES) {
            float s = scale(h, pt);
            if (s <= 0.01f) continue;
            Vec3 c = new Vec3(h.x, h.y, h.z);
            Vec3 toCam = cp.subtract(c);
            double rr = R * s;
            // plano del disco: inclinado 24 grados y con precesion lenta
            double tilt = Math.toRadians(24), pre = time * 0.004 + (h.seed & 255) / 40.0;
            Vec3 n = new Vec3(Math.sin(tilt) * Math.cos(pre), Math.cos(tilt), Math.sin(tilt) * Math.sin(pre));
            Vec3 e1 = n.cross(new Vec3(0, 0, 1)).normalize(), e2 = n.cross(e1).normalize();

            // aviso en el suelo durante la formacion: anillo de pixeles que se cierra
            if (h.age < WARN + 10) {
                VertexConsumer px = bs.getBuffer(tPx);
                float wa = h.age < WARN ? 1f : Math.max(0f, 1 - (h.age + pt - WARN) / 10f);
                double gr = 14 - 6 * Math.min(1, (h.age + pt) / WARN), gy = h.y - LIFT + 0.08;
                int seg = 96;
                for (int i = 0; i < seg; i++) {
                    if ((i / 4) % 2 == 1) continue;
                    double a = i * Math.PI * 2 / seg + time * 0.03;
                    double x = h.x + Math.cos(a) * gr - cp.x, z = h.z + Math.sin(a) * gr - cp.z;
                    flat(px, m, x, gy - cp.y, z, 0.16, 0xC68CFF, wa * (0.6f + 0.4f * Mth.sin(time * 0.4f)));
                }
            }

            // 1) halo grande detras (lente gravitacional)
            VertexConsumer gl = bs.getBuffer(tGl);
            float pulse = 0.85f + 0.15f * Mth.sin(time * 0.15f);
            quad(gl, m, c.subtract(cp), left, up, (float) (rr * 9) * pulse, 0x5A1A9A, 0.35f * s);
            quad(gl, m, c.subtract(cp), left, up, (float) (rr * 4.5), 0xB04CFF, 0.4f * s);

            // 2) mitad trasera del disco + brazos + lineas
            diskPass(bs, m, cp, h, c, e1, e2, n, toCam, rr, s, time, pt, left, up, true);
            bs.endBatch(tPx);
            bs.endBatch(tGl);

            // 3) horizonte: disco negro (alpha) con borde casi negro
            VertexConsumer dc = bs.getBuffer(tDisc);
            quad(dc, m, c.subtract(cp), left, up, (float) (rr * 2.25), 0x12001E, 0.55f * s);
            quad(dc, m, c.subtract(cp), left, up, (float) (rr * 2.0), 0x000000, Math.min(1f, s * 1.4f));
            bs.endBatch(tDisc);

            // 4) anillo de fotones y mitad delantera
            VertexConsumer rg = bs.getBuffer(tRing);
            quad(rg, m, c.subtract(cp), left, up, (float) (rr * 2.35), 0xFFB7F2, 0.9f * s);
            quad(rg, m, c.subtract(cp), left, up, (float) (rr * 2.7) * pulse, 0xB04CFF, 0.45f * s);
            diskPass(bs, m, cp, h, c, e1, e2, n, toCam, rr, s, time, pt, left, up, false);
        }
    }

    private static final int[] GRAD = {0xFFF4FF, 0xFF9CF0, 0xFF4FD8, 0xB04CFF, 0x6A1FB8, 0x3A0F70};

    private static int grad(double t) {
        t = Mth.clamp(t, 0, 0.999) * (GRAD.length - 1);
        int i = (int) t;
        return mix(GRAD[i], GRAD[i + 1], (float) (t - i));
    }

    /** Puntos del disco, brazos de espiral y lineas; back = solo los que quedan detras del centro (vistos desde la camara). */
    private static void diskPass(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, H h, Vec3 c, Vec3 e1, Vec3 e2, Vec3 n, Vec3 toCam,
                                 double rr, float s, float time, float pt, Vector3f left, Vector3f up, boolean back) {
        VertexConsumer px = bs.getBuffer(ClientVfx.spriteType("px", false, false));
        VertexConsumer gl = bs.getBuffer(ClientVfx.spriteType("glow", false, true));
        Random r = new Random(h.seed);
        // disco: 560 pixeles que giran (velocidad de Kepler) y caen despacio en espiral; al llegar dentro vuelven a salir por fuera
        for (int i = 0; i < 560; i++) {
            double u0 = r.nextDouble(), ph = r.nextDouble() * Math.PI * 2, hj = (r.nextDouble() - 0.5);
            float sz = 0.1f + r.nextFloat() * 0.16f;
            double u = (u0 - time * 0.0025 * (0.6 + 0.8 * r.nextDouble())) % 1.0;
            if (u < 0) u += 1;
            double rad = rr * (1.25 + 4.8 * Math.pow(u, 1.5));
            double ang = ph + time * 0.55 * Math.pow(rr / rad, 1.5) * 1.6;
            Vec3 p = c.add(e1.scale(Math.cos(ang) * rad)).add(e2.scale(Math.sin(ang) * rad)).add(n.scale(hj * 0.25 * rad / rr));
            if ((p.subtract(c).dot(toCam) < 0) != back) continue;
            float a = s * (float) (1 - 0.55 * u) * Mth.clamp((float) (u / 0.05), 0f, 1f) * Mth.clamp((float) ((1 - u) / 0.08), 0f, 1f);
            int col = grad(u);
            quad(px, m, p.subtract(cp), left, up, sz * (float) (1.25 - u * 0.5), col, a);
            if (i % 5 == 0) quad(gl, m, p.subtract(cp), left, up, sz * 7, col, 0.16f * a);
        }
        // dos brazos de espiral de rombos que giran
        for (int k = 0; k < 2; k++) for (int j = 0; j < 46; j++) {
            double sj = j / 46.0, rad = rr * (1.3 + 5.2 * sj);
            double ang = k * Math.PI + 2.4 * Math.log(rad / rr) - time * 0.09;
            Vec3 p = c.add(e1.scale(Math.cos(ang) * rad)).add(e2.scale(Math.sin(ang) * rad));
            if ((p.subtract(c).dot(toCam) < 0) != back) continue;
            float a = s * (float) (1 - sj) * 0.95f;
            diamond(px, m, p.subtract(cp), left, up, 0.26f * (float) (1.2 - sj * 0.6), j % 3 == 0 ? 0xFFFFFF : 0xFF72D8, a);
            if (j % 3 == 0) quad(gl, m, p.subtract(cp), left, up, 1.4f, 0xFF4FD8, 0.2f * a);
        }
        // lineas de energia (desde lejos hacia dentro)
        for (Streak k : h.st) {
            Vec3 hd = k.p.add(k.v.scale(pt)), tl = hd.subtract(k.v.scale(3.2));
            if ((hd.subtract(c).dot(toCam) < 0) != back) continue;
            float a = s * Math.min(1f, k.age / 8f) * 0.9f;
            line(px, m, cp, tl, hd, 0.07f, k.col, a);
            line(gl, m, cp, tl, hd, 0.45f, k.col, a * 0.3f);
        }
    }

    // ---------- primitivas ----------
    private static void line(VertexConsumer vc, Matrix4f m, Vec3 cp, Vec3 a, Vec3 b, float w, int col, float al) {
        Vec3 d = b.subtract(a), side = d.cross(a.subtract(cp));
        if (side.lengthSqr() < 1e-8) return;
        side = side.normalize().scale(w * 0.5);
        Vec3 a0 = a.subtract(cp), b0 = b.subtract(cp);
        vtx(vc, m, a0.x - side.x, a0.y - side.y, a0.z - side.z, 0.5f, 0.5f, col, al * 0.3f);
        vtx(vc, m, a0.x + side.x, a0.y + side.y, a0.z + side.z, 0.5f, 0.5f, col, al * 0.3f);
        vtx(vc, m, b0.x + side.x, b0.y + side.y, b0.z + side.z, 0.5f, 0.5f, col, al);
        vtx(vc, m, b0.x - side.x, b0.y - side.y, b0.z - side.z, 0.5f, 0.5f, col, al);
    }

    private static void quad(VertexConsumer vc, Matrix4f m, Vec3 c, Vector3f l, Vector3f u, float s, int col, float a) {
        float h = s * 0.5f;
        vtx(vc, m, c.x - l.x() * h - u.x() * h, c.y - l.y() * h - u.y() * h, c.z - l.z() * h - u.z() * h, 1, 1, col, a);
        vtx(vc, m, c.x + l.x() * h - u.x() * h, c.y + l.y() * h - u.y() * h, c.z + l.z() * h - u.z() * h, 0, 1, col, a);
        vtx(vc, m, c.x + l.x() * h + u.x() * h, c.y + l.y() * h + u.y() * h, c.z + l.z() * h + u.z() * h, 0, 0, col, a);
        vtx(vc, m, c.x - l.x() * h + u.x() * h, c.y - l.y() * h + u.y() * h, c.z - l.z() * h + u.z() * h, 1, 0, col, a);
    }

    /** Pixel girado 45 grados (rombo) de cara a la camara. */
    private static void diamond(VertexConsumer vc, Matrix4f m, Vec3 c, Vector3f l, Vector3f u, float s, int col, float a) {
        float h = s * 0.7f;
        vtx(vc, m, c.x - l.x() * h, c.y - l.y() * h, c.z - l.z() * h, 0, 0, col, a);
        vtx(vc, m, c.x - u.x() * h, c.y - u.y() * h, c.z - u.z() * h, 1, 0, col, a);
        vtx(vc, m, c.x + l.x() * h, c.y + l.y() * h, c.z + l.z() * h, 1, 1, col, a);
        vtx(vc, m, c.x + u.x() * h, c.y + u.y() * h, c.z + u.z() * h, 0, 1, col, a);
    }

    private static void flat(VertexConsumer vc, Matrix4f m, double x, double y, double z, double h, int col, float a) {
        vtx(vc, m, x - h, y, z - h, 0, 0, col, a);
        vtx(vc, m, x - h, y, z + h, 0, 1, col, a);
        vtx(vc, m, x + h, y, z + h, 1, 1, col, a);
        vtx(vc, m, x + h, y, z - h, 1, 0, col, a);
    }

    private static void vtx(VertexConsumer vc, Matrix4f m, double x, double y, double z, float uu, float vv, int c, float a) {
        vc.addVertex(m, (float) x, (float) y, (float) z).setUv(uu, vv)
          .setColor((c >> 16) & 255, (c >> 8) & 255, c & 255, (int) (Mth.clamp(a, 0f, 1f) * 255)).setLight(0xF000F0);
    }

    private static int mix(int a, int b, float t) {
        int r = (int) Mth.lerp(t, (a >> 16) & 255, (b >> 16) & 255), g = (int) Mth.lerp(t, (a >> 8) & 255, (b >> 8) & 255), bb = (int) Mth.lerp(t, a & 255, b & 255);
        return (r << 16) | (g << 8) | bb;
    }

    private static final class ClientVfxMath {
        static float sm(float x) { x = Mth.clamp(x, 0f, 1f); return x * x * (3 - 2 * x); }
    }
}
