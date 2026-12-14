package dpb.vfx.client;

import com.mojang.blaze3d.vertex.VertexConsumer;
import dpb.vfx.VfxPayload;
import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.util.Mth;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.level.ClipContext;
import net.minecraft.world.phys.BlockHitResult;
import net.minecraft.world.phys.HitResult;
import net.minecraft.world.phys.Vec3;
import net.minecraft.world.phys.shapes.CollisionContext;
import net.neoforged.neoforge.client.event.ClientTickEvent;
import net.neoforged.neoforge.client.event.RenderLevelStageEvent;
import org.joml.Matrix4f;
import org.joml.Vector3f;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Random;

/**
 * DPB mod 1.0.57: laser TRU.E de la Chaos Prison, hecho desde cero (lines 34 "telaser", desde true_ending:boss/laser/init; ataques
 * a4, a7 y a13). Referencias: capturas/rayo TE.png y rastro rayo TE.png.
 * - Fluido: no espera a los paquetes del servidor; en cada fotograma sale del dragon con su posicion y su giro interpolados (la misma
 *   cuenta que la funcion: ^-3 ^ ^-5 con el giro horizontal y el haz hacia yaw-180 (b 0) o yaw (b 1)) y el choque se calcula en el
 *   cliente. El paquete solo dice que el laser sigue vivo (y sirve de respaldo si no se ve al dragon).
 * - Haz magenta: brillo ancho, cuerpo con vetas que corren hacia fuera (tel_body, 2 capas en sentidos contrarios), nucleo blanco que
 *   parpadea (tel_core) y 2 filamentos en helice que giran; se alarga en 6 ticks; orbe en la boca (tel_orb + destello).
 * - Choque: destello de 8 puntas (tel_star), nubes de humo rosa que crecen y suben (tel_smoke), chispas, trozos que caen y brasas.
 * - Rastro: el punto de choque deja en el suelo una quemadura magenta con linea blanca (tel_burn) que se enfria y se apaga en 4 s.
 * Clave = dragon (ejecutor) + b. Ejecutor: cliente. Forzar: /dpb attack cp/a7.
 */
final class TeLaser {
    private TeLaser() {}

    static final int KIND = 34;
    private static final int TAIL = 6, GROW = 6, BURN = 80, MAX_LEN = 128;
    private static final int PINK = 0xFF3CE0, DEEP = 0xB0109A, HOT = 0xFFB8F4;
    private static final Random RND = new Random();

    private static final class Beam {
        int key, age, life; float b; Vec3 p, d;
        Vec3 a0, e0; boolean hit0;          // ultimo calculo (para el tick)
        Vec3 lastBurn;
    }
    private static final class Puff { Vec3 c, v; float s0, s1, rot, spin; int age, life, col; }
    private static final class Burn { Vec3 c; int age, key; boolean cut; }

    private static final List<Beam> LIST = new ArrayList<>();
    private static final List<Puff> PUFFS = new ArrayList<>();
    private static final List<Burn> BURNS = new ArrayList<>();

    // DPB mod 1.0.57: se apunta al repartidor del cliente / ejecutor: cliente (Intro.init) / forzar: -
    static void init() {
        ClientHub.tick(TeLaser::onTick);
        ClientHub.render(TeLaser::onRender);
    }

    static boolean mine(int kind) { return kind == KIND; }

    // DPB mod 1.0.57: alta o refresco (misma clave y b: alarga la vida) / ejecutor: cliente (AttackLines.add) / forzar: /dpbvfx lines telaser ...
    static void add(VfxPayload pl) {
        Vec3 p = new Vec3(pl.x(), pl.y(), pl.z()), d = new Vec3(pl.x2(), pl.y2(), pl.z2());
        for (Beam o : LIST) if (o.key == pl.ent() && o.b == pl.size2()) {
            o.p = p; o.d = d; o.life = Math.max(o.life, o.age + Math.max(1, pl.life()));
            return;
        }
        if (LIST.size() > 8) return;
        Beam o = new Beam();
        o.key = pl.ent(); o.b = pl.size2(); o.p = p; o.d = d; o.life = Math.max(1, pl.life());
        LIST.add(o);
    }

    // DPB mod 1.0.57: boca y final del haz en este instante (pt = fraccion del tick) / ejecutor: cliente / forzar: -
    private static Vec3[] ends(Beam o, float pt) {
        Minecraft mc = Minecraft.getInstance();
        Entity dr = mc.level.getEntity(o.key);
        if (dr == null || dr.isRemoved()) return new Vec3[]{o.p, o.d, null};
        Vec3 pos = dr.getPosition(pt);
        float yaw = Mth.rotLerp(pt, dr.yRotO, dr.getYRot());
        float pitch = Mth.lerp(pt, dr.xRotO, dr.getXRot());
        double ry = Math.toRadians(yaw);
        Vec3 fw = new Vec3(-Math.sin(ry), 0, Math.cos(ry)), left = new Vec3(Math.cos(ry), 0, Math.sin(ry));
        Vec3 a = pos.add(left.scale(-3)).add(fw.scale(-5));
        Vec3 dir = Vec3.directionFromRotation(pitch, o.b > 0.5f ? yaw : yaw - 180);
        Vec3 far = a.add(dir.scale(MAX_LEN));
        BlockHitResult h = mc.level.clip(new ClipContext(a, far, ClipContext.Block.COLLIDER, ClipContext.Fluid.NONE, CollisionContext.empty()));
        boolean hit = h.getType() == HitResult.Type.BLOCK;
        return new Vec3[]{a, hit ? h.getLocation() : far, hit ? h.getLocation() : null};
    }

    // DPB mod 1.0.57: un tick: humo, chispas, trozos y rastro en el choque; envejece todo / ejecutor: cliente / forzar: los ataques
    private static void onTick(ClientTickEvent.Post e) {
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) { LIST.clear(); PUFFS.clear(); BURNS.clear(); return; }
        if (mc.isPaused()) return;
        for (Iterator<Beam> it = LIST.iterator(); it.hasNext(); ) {
            Beam o = it.next();
            o.age++;
            if (o.age > o.life + TAIL) { it.remove(); o.lastBurn = null; continue; }
            if (o.age > o.life || o.age < GROW) continue;
            Vec3[] v = ends(o, 1f);
            if (v[2] == null) { o.lastBurn = null; continue; }
            Vec3 c = v[2];
            // rastro: un punto cada 0,5 bloques; si salta lejos, corta la linea
            if (o.lastBurn == null || o.lastBurn.distanceToSqr(c) > 0.25) {
                Burn b = new Burn();
                b.c = c.add(0, 0.06, 0); b.key = o.key * 2 + (int) o.b;
                b.cut = o.lastBurn == null || o.lastBurn.distanceToSqr(c) > 64;
                if (BURNS.size() < 900) BURNS.add(b);
                o.lastBurn = c;
            }
            // humo
            for (int i = 0; i < 2; i++) {
                if (PUFFS.size() > 220) break;
                Puff q = new Puff();
                q.c = c.add((RND.nextDouble() - 0.5) * 1.2, 0.3, (RND.nextDouble() - 0.5) * 1.2);
                q.v = new Vec3((RND.nextDouble() - 0.5) * 0.12, 0.05 + RND.nextDouble() * 0.08, (RND.nextDouble() - 0.5) * 0.12);
                q.s0 = 1.4f + RND.nextFloat(); q.s1 = 4.5f + RND.nextFloat() * 2.5f;
                q.rot = RND.nextFloat() * 6.28f; q.spin = (RND.nextFloat() - 0.5f) * 0.08f;
                q.life = 22 + RND.nextInt(16); q.col = RND.nextBoolean() ? PINK : DEEP;
                PUFFS.add(q);
            }
            // chispas y trozos
            for (int i = 0; i < 4; i++) {
                ClientVfx.P q = ClientVfx.add(8, c.x, c.y + 0.2, c.z, RND.nextInt(3) == 0 ? 0xFFFFFF : HOT, 0.07f + RND.nextFloat() * 0.07f, 8 + RND.nextInt(10));
                q.vx = (RND.nextDouble() - 0.5) * 1.1; q.vy = 0.15 + RND.nextDouble() * 0.55; q.vz = (RND.nextDouble() - 0.5) * 1.1;
                q.grav = 0.04f; q.drag = 0.9f; q.round = true;
            }
            if (o.age % 2 == 0) {
                ClientVfx.P q = ClientVfx.add(8, c.x, c.y + 0.3, c.z, DEEP, 0.16f + RND.nextFloat() * 0.1f, 16 + RND.nextInt(10));
                q.vx = (RND.nextDouble() - 0.5) * 0.6; q.vy = 0.35 + RND.nextDouble() * 0.3; q.vz = (RND.nextDouble() - 0.5) * 0.6;
                q.grav = 0.06f; q.drag = 0.96f;
            }
        }
        for (Iterator<Puff> it = PUFFS.iterator(); it.hasNext(); ) {
            Puff q = it.next();
            if (++q.age >= q.life) { it.remove(); continue; }
            q.c = q.c.add(q.v); q.v = q.v.scale(0.93); q.rot += q.spin;
        }
        for (Iterator<Burn> it = BURNS.iterator(); it.hasNext(); ) {
            Burn b = it.next();
            if (++b.age >= BURN) { it.remove(); continue; }
            // brasas que suben del rastro todavia caliente
            if (b.age < BURN / 2 && RND.nextInt(14) == 0) {
                ClientVfx.P q = ClientVfx.add(8, b.c.x + (RND.nextDouble() - 0.5), b.c.y, b.c.z + (RND.nextDouble() - 0.5), RND.nextBoolean() ? PINK : HOT, 0.08f, 18 + RND.nextInt(12));
                q.vy = 0.05 + RND.nextDouble() * 0.06; q.drag = 0.95f; q.round = true;
            }
        }
    }

    // DPB mod 1.0.57: dibuja el rastro, los haces, el choque y el humo / ejecutor: cliente (despues de las particulas) / forzar: los ataques
    private static void onRender(RenderLevelStageEvent e) {
        if ((LIST.isEmpty() && PUFFS.isEmpty() && BURNS.isEmpty()) || e.getStage() != RenderLevelStageEvent.Stage.AFTER_PARTICLES) return;
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) return;
        MultiBufferSource.BufferSource bs = VfxBuffers.get();
        Matrix4f m = e.getPoseStack().last().pose();
        Vec3 cp = e.getCamera().getPosition();
        Vector3f l = e.getCamera().getLeftVector(), u = e.getCamera().getUpVector();
        float pt = e.getPartialTick().getGameTimeDeltaPartialTick(false), time = (mc.level.getGameTime() % 100000L) + pt;
        burns(bs, m, cp, pt);
        for (Beam o : LIST) {
            float t = o.age + pt;
            float fade = o.age >= o.life ? 1 - (o.age - o.life + pt) / TAIL : 1;
            if (fade <= 0) continue;
            Vec3[] v = ends(o, pt);
            beam(bs, m, cp, l, u, v[0], v[1], v[2], fade, t, time);
        }
        if (!PUFFS.isEmpty()) {
            VertexConsumer sm = bs.getBuffer(ClientVfx.spriteType("tel_smoke", false, true));
            for (Puff q : PUFFS) {
                float f = (q.age + pt) / q.life, s = Mth.lerp(1 - (1 - f) * (1 - f), q.s0, q.s1);
                float al = (f < 0.15f ? f / 0.15f : 1 - (f - 0.15f) / 0.85f) * 0.55f;
                board(sm, m, q.c.subtract(cp), l, u, s, q.rot, Duo.mix(q.col, 0x401040, f * 0.6f), al);
            }
        }
        VfxBuffers.flush();
    }

    // DPB mod 1.0.57: el haz (a = boca, b = final, hit = choque o null) / ejecutor: cliente / forzar: /dpb attack cp/a7
    private static void beam(MultiBufferSource bs, Matrix4f m, Vec3 cp, Vector3f l, Vector3f u, Vec3 a, Vec3 b, Vec3 hit, float fade, float t, float time) {
        float grow = Mth.clamp(t / GROW, 0, 1), gs = grow * grow * (3 - 2 * grow);
        Vec3 end = a.lerp(b, gs);
        Vec3 dv = end.subtract(a);
        double len = dv.length();
        if (len < 0.1) return;
        Vec3 dn = dv.scale(1 / len);
        float pulse = 0.5f + 0.5f * Mth.sin(time * 1.6f), flick = 0.85f + 0.15f * Mth.sin(time * 7.3f) * Mth.sin(time * 3.1f);
        float w = (1.9f + 0.25f * pulse) * Mth.clamp(t / 3f, 0, 1);
        VertexConsumer glow = bs.getBuffer(ClientVfx.spriteType("glow", false, true));
        VertexConsumer body = bs.getBuffer(ClientVfx.spriteType("tel_body", false, true));
        VertexConsumer core = bs.getBuffer(ClientVfx.spriteType("tel_core", false, true));
        strip(glow, m, cp, a, end, w * 3.2f, 0, 0, PINK, fade * 0.28f);
        strip(glow, m, cp, a, end, w * 1.6f, 0, 0, HOT, fade * 0.25f);
        strip(body, m, cp, a, end, w * 1.15f, 12f, -time * 0.16f, PINK, fade);
        strip(body, m, cp, a, end, w * 0.8f, 7f, time * 0.09f, HOT, fade * 0.7f);
        strip(core, m, cp, a, end, w * 0.42f * flick, 9f, -time * 0.3f, 0xFFFFFF, fade);
        // 2 filamentos en helice que giran por fuera del haz
        Vec3 s1 = Math.abs(dn.y) > 0.9 ? new Vec3(1, 0, 0) : new Vec3(0, 1, 0);
        Vec3 px = dn.cross(s1).normalize(), py = dn.cross(px).normalize();
        double step = 1.2;
        int n = (int) Math.min(110, len / step);
        for (int k = 0; k < 2; k++) {
            Vec3 prev = null;
            for (int i = 0; i <= n; i++) {
                double s = i * step;
                double ang = s * 0.55 - time * 0.45 + k * Math.PI;
                double r = w * 0.75 * (0.8 + 0.2 * Math.sin(s * 0.3 + time * 0.2));
                Vec3 q = a.add(dn.scale(s)).add(px.scale(Math.cos(ang) * r)).add(py.scale(Math.sin(ang) * r));
                if (prev != null) strip(core, m, cp, prev, q, 0.16f, 0, 0, k == 0 ? 0xFFFFFF : HOT, fade * 0.75f);
                prev = q;
            }
        }
        // boca: orbe que late
        VertexConsumer orb = bs.getBuffer(ClientVfx.spriteType("tel_orb", false, true));
        VertexConsumer star = bs.getBuffer(ClientVfx.spriteType("tel_star", false, true));
        Vec3 ra = a.subtract(cp);
        board(glow, m, ra, l, u, 7f + pulse, 0, PINK, fade * 0.45f);
        board(orb, m, ra, l, u, (3.4f + 0.5f * pulse) * Mth.clamp(t / 4f, 0, 1), time * 0.05f, PINK, fade);
        board(star, m, ra, l, u, 4.5f + 1.5f * pulse, time * 0.12f, 0xFFFFFF, fade * 0.8f);
        if (hit == null || grow < 0.95f) return;
        // choque: destello de 8 puntas que gira y brillo
        Vec3 rc = hit.subtract(cp);
        board(glow, m, rc, l, u, 11f + 3f * pulse, 0, PINK, fade * 0.45f);
        board(star, m, rc, l, u, (7f + 3f * flick) , time * 0.08f, 0xFFFFFF, fade);
        board(star, m, rc, l, u, 5f + 2f * pulse, -time * 0.13f + 0.4f, HOT, fade * 0.8f);
        board(orb, m, rc, l, u, 2.6f + pulse, 0, 0xFFFFFF, fade * 0.6f);
    }

    // DPB mod 1.0.57: rastro quemado en el suelo (cinta plana por los puntos de cada laser) / ejecutor: cliente / forzar: /dpb attack cp/a7
    private static void burns(MultiBufferSource bs, Matrix4f m, Vec3 cp, float pt) {
        if (BURNS.size() < 2) return;
        VertexConsumer bn = bs.getBuffer(ClientVfx.spriteType("tel_burn", false, true));
        VertexConsumer glow = bs.getBuffer(ClientVfx.spriteType("glow", false, true));
        Burn prev = null;
        float uo = 0;
        for (Burn b : BURNS) {
            if (prev != null && prev.key == b.key && !b.cut) {
                float f = Mth.clamp(((prev.age + b.age) * 0.5f + pt) / BURN, 0, 1);
                float al = (1 - f) * (1 - f);
                float w = 2.6f * (1 - 0.45f * f);
                int col = Duo.mix(Duo.mix(0xFFFFFF, PINK, Mth.clamp(f * 4, 0, 1)), DEEP, f);
                flat(bn, m, cp, prev.c, b.c, w, uo, uo + 0.25f, col, al);
                if (f < 0.4f) flat(glow, m, cp, prev.c.add(0, 0.02, 0), b.c.add(0, 0.02, 0), w * 1.8f, 0, 1, PINK, (0.4f - f) * 0.6f);
                uo += 0.25f;
            }
            prev = b;
        }
    }

    private static void flat(VertexConsumer vc, Matrix4f m, Vec3 cp, Vec3 a, Vec3 b, float w, float u0, float u1, int col, float al) {
        Vec3 d = b.subtract(a);
        if (d.lengthSqr() < 1e-4 || al <= 0.002f) return;
        Vec3 n = new Vec3(-d.z, 0, d.x).normalize().scale(w * 0.5);
        Vec3 ra = a.subtract(cp), rb = b.subtract(cp);
        int ia = (int) Math.min(255, al * 255), r = col >> 16 & 255, g = col >> 8 & 255, bl = col & 255;
        vc.addVertex(m, (float) (ra.x - n.x), (float) ra.y, (float) (ra.z - n.z)).setUv(u0, 0).setColor(r, g, bl, ia).setLight(ClientVfx.FULL_LIGHT);
        vc.addVertex(m, (float) (rb.x - n.x), (float) rb.y, (float) (rb.z - n.z)).setUv(u1, 0).setColor(r, g, bl, ia).setLight(ClientVfx.FULL_LIGHT);
        vc.addVertex(m, (float) (rb.x + n.x), (float) rb.y, (float) (rb.z + n.z)).setUv(u1, 1).setColor(r, g, bl, ia).setLight(ClientVfx.FULL_LIGHT);
        vc.addVertex(m, (float) (ra.x + n.x), (float) ra.y, (float) (ra.z + n.z)).setUv(u0, 1).setColor(r, g, bl, ia).setLight(ClientVfx.FULL_LIGHT);
    }

    // cinta de cara a la camara en mosaico (tile 0 = una sola pieza) que corre con scroll
    private static void strip(VertexConsumer vc, Matrix4f m, Vec3 cp, Vec3 a, Vec3 b, float w, float tile, float scroll, int col, float al) {
        Vec3 ra = a.subtract(cp), rb = b.subtract(cp), dv = rb.subtract(ra);
        double len = dv.length();
        if (len < 0.05 || al <= 0.002f || w <= 0.001f) return;
        Vec3 n = dv.cross(ra.add(rb).scale(0.5));
        if (n.lengthSqr() < 1e-8) return;
        n = n.normalize().scale(w * 0.5);
        Vec3 dn = dv.scale(1 / len);
        int ia = (int) Math.min(255, al * 255), r = col >> 16 & 255, g = col >> 8 & 255, bl = col & 255;
        if (tile <= 0) { seg(vc, m, ra, rb, n, 0, 1, r, g, bl, ia); return; }
        float off = (scroll % 1f + 1f) % 1f * tile;
        int n1 = (int) Math.ceil(len / tile) + 1;
        for (int i = -1; i < n1; i++) {
            double s0 = i * tile + off, s1 = s0 + tile, c0 = Math.max(0, s0), c1 = Math.min(len, s1);
            if (c1 <= c0) continue;
            seg(vc, m, ra.add(dn.scale(c0)), ra.add(dn.scale(c1)), n, (float) ((c0 - s0) / tile), (float) ((c1 - s0) / tile), r, g, bl, ia);
        }
    }

    private static void seg(VertexConsumer vc, Matrix4f m, Vec3 p0, Vec3 p1, Vec3 n, float u0, float u1, int r, int g, int b, int a) {
        vc.addVertex(m, (float) (p0.x - n.x), (float) (p0.y - n.y), (float) (p0.z - n.z)).setUv(u0, 0).setColor(r, g, b, a).setLight(ClientVfx.FULL_LIGHT);
        vc.addVertex(m, (float) (p1.x - n.x), (float) (p1.y - n.y), (float) (p1.z - n.z)).setUv(u1, 0).setColor(r, g, b, a).setLight(ClientVfx.FULL_LIGHT);
        vc.addVertex(m, (float) (p1.x + n.x), (float) (p1.y + n.y), (float) (p1.z + n.z)).setUv(u1, 1).setColor(r, g, b, a).setLight(ClientVfx.FULL_LIGHT);
        vc.addVertex(m, (float) (p0.x + n.x), (float) (p0.y + n.y), (float) (p0.z + n.z)).setUv(u0, 1).setColor(r, g, b, a).setLight(ClientVfx.FULL_LIGHT);
    }

    private static void board(VertexConsumer vc, Matrix4f m, Vec3 c, Vector3f l, Vector3f u, float s, float rot, int col, float al) {
        if (al <= 0.002f || s <= 0) return;
        float cs = Mth.cos(rot), sn = Mth.sin(rot), h = s * 0.5f;
        Vec3 x = new Vec3(l.x() * cs + u.x() * sn, l.y() * cs + u.y() * sn, l.z() * cs + u.z() * sn).scale(h);
        Vec3 y = new Vec3(-l.x() * sn + u.x() * cs, -l.y() * sn + u.y() * cs, -l.z() * sn + u.z() * cs).scale(h);
        int ia = (int) Math.min(255, al * 255), r = col >> 16 & 255, g = col >> 8 & 255, b = col & 255;
        vc.addVertex(m, (float) (c.x - x.x - y.x), (float) (c.y - x.y - y.y), (float) (c.z - x.z - y.z)).setUv(0, 1).setColor(r, g, b, ia).setLight(ClientVfx.FULL_LIGHT);
        vc.addVertex(m, (float) (c.x + x.x - y.x), (float) (c.y + x.y - y.y), (float) (c.z + x.z - y.z)).setUv(1, 1).setColor(r, g, b, ia).setLight(ClientVfx.FULL_LIGHT);
        vc.addVertex(m, (float) (c.x + x.x + y.x), (float) (c.y + x.y + y.y), (float) (c.z + x.z + y.z)).setUv(1, 0).setColor(r, g, b, ia).setLight(ClientVfx.FULL_LIGHT);
        vc.addVertex(m, (float) (c.x - x.x + y.x), (float) (c.y - x.y + y.y), (float) (c.z - x.z + y.z)).setUv(0, 0).setColor(r, g, b, ia).setLight(ClientVfx.FULL_LIGHT);
    }
}
