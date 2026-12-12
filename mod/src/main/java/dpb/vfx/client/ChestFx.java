package dpb.vfx.client;

import com.mojang.blaze3d.vertex.VertexConsumer;
import dpb.island.ChestAttacks;
import dpb.vfx.Fx;
import dpb.vfx.VfxPayload;
import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.util.Mth;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.client.event.ClientTickEvent;
import net.neoforged.neoforge.client.event.RenderLevelStageEvent;
import net.neoforged.neoforge.common.NeoForge;
import org.joml.Matrix4f;
import org.joml.Vector3f;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * DPB mod 1.0.20: efectos del cofre de ender de la raid (VfxPayload.BATTLEFX con count = Fx.SUMMON..Fx.CLASER; BattleFx se los pasa):
 *  - SUMMON: invocacion lenta del warden/wither: esfera que crece con brillos rectangulares que entran hacia el centro, bloom en
 *    el medio y un hilo de luz desde el cofre (raid/bs_sum).
 *  - BOSSBOOM: explosion del color del jefe al aparecer.
 *  - SWORD: espada de luz lanzada en parabola (misma gravedad que dpb.island.ChestAttacks); se queda clavada Fx.STUCK ticks.
 *  - CLASER: laser del cofre (uno por cofre, se renueva cada tick) con impacto en el suelo.
 * Forzar: /function dke:raid/bs_sum (con $rbs dke.raid 1 o 2) y /dpbhook chest swords|laser
 */
final class ChestFx {
    private ChestFx() {}

    private static final class One { int kind, color, age, life, seed; Vec3 a, b; float size; }
    private static final List<One> LIST = new ArrayList<>();
    private static final Map<Integer, One> LASERS = new HashMap<>();
    private static int seeds;

    static void init() {
        ClientHub.tick(ChestFx::onTick);
        ClientHub.render(ChestFx::onRender);
    }

    private static float sm(float x) { return Intro.sm(x); }
    private static float rnd(int a, int b) { return (Intro.hash(a, b) >>> 8 & 0xFFFF) / 65535f; }

    static void add(VfxPayload p) {
        One f = new One();
        f.kind = p.count(); f.color = p.color(); f.size = p.size(); f.seed = ++seeds * 173;
        f.a = new Vec3(p.x(), p.y(), p.z()); f.b = new Vec3(p.x2(), p.y2(), p.z2());
        f.life = Math.max(1, p.life());
        if (f.kind == Fx.CLASER) {
            One o = LASERS.get(p.ent());
            if (o != null) { o.a = f.a; o.b = f.b; o.life = o.age + f.life; return; }
            LASERS.put(p.ent(), f);
            return;
        }
        if (f.kind == Fx.SWORD) f.life += Fx.STUCK;        // life = vuelo; luego clavada
        if (f.kind == Fx.SWORD) f.size = p.life();
        if (LIST.size() < 200) LIST.add(f);
    }

    /** DPB mod 1.0.34: tipo local (sin paquete) de la explosion de aparicion del cofre. */
    private static final int BIRTH = 1000;

    // DPB mod 1.0.34: explosion pequena al aparecer el cofre: destello, anillos, chispas redondas y trozos de cristal que se
    // esparcen y caen / ejecutor: cliente (ChestFairy.handle con un cofre nuevo) / forzar: empezar la raid (/dpb skip wave)
    static void birth(Vec3 at) {
        One f = new One();
        f.kind = BIRTH; f.color = 0x2CE0A8; f.size = 1.2f; f.seed = ++seeds * 173; f.a = at; f.b = at; f.life = 50;
        if (LIST.size() < 200) LIST.add(f);
        for (int i = 0; i < 26; i++) {
            double an = Math.random() * Math.PI * 2, el = (Math.random() - 0.3) * 1.6, v = 0.25 + Math.random() * 0.35;
            var q = ClientVfx.add(3, at.x, at.y, at.z, i % 3 == 0 ? 0xFFFFFF : i % 3 == 1 ? 0x2CE0A8 : 0xC14CFF, 0.12f + (float) Math.random() * 0.1f, 14 + (int) (Math.random() * 12));
            q.vx = Math.cos(an) * Math.cos(el) * v; q.vy = Math.sin(el) * v; q.vz = Math.sin(an) * Math.cos(el) * v; q.drag = 0.88f;
        }
    }

    private static void onTick(ClientTickEvent.Post e) {
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) { LIST.clear(); LASERS.clear(); return; }
        if (mc.isPaused()) return;
        LIST.removeIf(f -> ++f.age >= f.life);
        LASERS.values().removeIf(f -> ++f.age >= f.life + 8);   // 8 ticks para apagarse
    }

    private static void onRender(RenderLevelStageEvent e) {
        if (LIST.isEmpty() && LASERS.isEmpty() || e.getStage() != RenderLevelStageEvent.Stage.AFTER_PARTICLES) return;
        if (Minecraft.getInstance().level == null) return;
        MultiBufferSource.BufferSource bs = VfxBuffers.get();
        Matrix4f m = e.getPoseStack().last().pose();
        Vec3 cp = e.getCamera().getPosition();
        Vector3f l = e.getCamera().getLeftVector(), u = e.getCamera().getUpVector();
        float pt = e.getPartialTick().getGameTimeDeltaPartialTick(false);
        VertexConsumer g = bs.getBuffer(ClientVfx.spriteType("glow", false, true));
        for (One f : LIST) {
            float t = f.age + pt;
            switch (f.kind) {
                case Fx.SUMMON -> summon(g, m, l, u, f, f.a.subtract(cp), cp, t);
                case Fx.BOSSBOOM -> boom(g, m, l, u, f, f.a.subtract(cp), t);
                case BIRTH -> birthDraw(g, m, l, u, f, f.a.subtract(cp), t);
                case Fx.SWORD -> sword(bs, g, m, l, u, f, cp, t);
                default -> { }
            }
        }
        for (One f : LASERS.values()) laser(g, m, l, u, f, cp, f.age + pt);
        if (!LASERS.isEmpty()) {   // DPB mod 1.0.34: rayo negro dentro del CHEST BEAM (mezcla normal, encima de la luz)
            bs.endBatch(ClientVfx.spriteType("glow", false, true));
            VertexConsumer k = bs.getBuffer(ClientVfx.spriteType("glow", true, true));
            for (One f : LASERS.values()) laserCore(k, m, f, cp, f.age + pt);
        }
        VfxBuffers.flush();
    }

    // ------------------------------------------------------------------ invocacion

    private static void summon(VertexConsumer g, Matrix4f m, Vector3f l, Vector3f u, One f, Vec3 c, Vec3 cp, float t) {
        float k = Mth.clamp(t / f.life, 0, 1), in = sm(t / 12f), out = 1 - sm((t - f.life + 4) / 4f), a = in * out, S = f.size;
        float R = S * (0.35f + 0.65f * sm(k));
        // bloom del centro: crece y late cada vez mas deprisa
        Intro.Plane p = new Intro.Plane(g, m, c, l, u);
        float beat = 1 + 0.15f * Mth.sin(t * (0.25f + 0.6f * k));
        p.sprite(0, 0, R * 4.5f * beat, 0, 1, f.color, 0.45f * a);
        p.sprite(0, 0, R * 2.2f * beat, 0, 1, IntroFx.mix(f.color, 0xFFFFFF, 0.5f), 0.55f * a);
        p.sprite(0, 0, R * (0.6f + 0.9f * k) * beat, 0, 1, 0xFFFFFF, (0.5f + 0.5f * k) * a);
        // esfera: 3 circulos maximos que giran
        for (int r = 0; r < 3; r++) {
            float tilt = r * Mth.PI / 3 + t * 0.03f, spin = t * (0.05f + 0.03f * r);
            Vec3 ax1 = new Vec3(Math.cos(tilt), 0, Math.sin(tilt)), ax2 = new Vec3(-Math.sin(tilt) * Math.sin(spin), Math.cos(spin), Math.cos(tilt) * Math.sin(spin));
            Vec3 prev = null;
            for (int i = 0; i <= 40; i++) {
                double an = i * Math.PI * 2 / 40;
                Vec3 q = c.add(ax1.scale(Math.cos(an) * R)).add(ax2.scale(Math.sin(an) * R));
                if (prev != null) {
                    Intro.ribbon(g, m, prev, q, 0.35f, f.color, 0.5f * a);
                    Intro.ribbon(g, m, prev, q, 0.08f, 0xFFFFFF, 0.7f * a);
                }
                prev = q;
            }
        }
        // brillos rectangulares que entran hacia el centro (cada vez mas)
        int n = (int) (30 + 70 * k);
        for (int i = 0; i < n; i++) {
            int id = f.seed + i;
            float dur = (30 - 16 * k) * (0.7f + 0.6f * rnd(id, 1)), q = (t / dur + rnd(id, 2)) % 1f;
            float far = S * (2.6f + 2.4f * rnd(id, 3)), d = far * (1 - q * q) + R * 0.2f, len = 0.5f + 1.3f * q;
            float an = rnd(id, 4) * Mth.TWO_PI, el = (rnd(id, 5) - 0.5f) * 3f, ce = Mth.cos(el);
            Vec3 dir = new Vec3(Mth.cos(an) * ce, Mth.sin(el), Mth.sin(an) * ce);
            Vec3 h = c.add(dir.scale(d)), tl = c.add(dir.scale(d + len));
            float al = a * Math.min(1, q * 4) * Math.min(1, (1 - q) * 6);
            int col = i % 3 == 0 ? 0xFFFFFF : i % 3 == 1 ? f.color : IntroFx.mix(f.color, 0xFFFFFF, 0.5f);
            Intro.ribbon(g, m, tl, h, 0.42f, col, 0.75f * al);   // rectangulo: cinta corta y ancha
            Intro.ribbon(g, m, tl, h, 0.12f, 0xFFFFFF, al);
        }
        // hilo de luz desde el cofre
        Vec3 ch = ChestFairy.where();
        if (ch != null) {
            Vec3 o = ch.subtract(cp), d = c.subtract(o);
            Vec3 side = d.cross(new Vec3(0, 1, 0));
            side = side.lengthSqr() < 1e-4 ? new Vec3(1, 0, 0) : side.normalize();
            Vec3 prev = o;
            for (int i = 1; i <= 24; i++) {
                float s = i / 24f, w = Mth.sin(s * Mth.PI) * (0.6f + 0.3f * Mth.sin(t * 0.3f));
                Vec3 q = o.add(d.scale(s)).add(side.scale(Mth.sin(s * 9 - t * 0.5f) * w)).add(0, Mth.cos(s * 7 - t * 0.4f) * w * 0.6, 0);
                Intro.ribbon(g, m, prev, q, 0.5f, f.color, 0.45f * a);
                Intro.ribbon(g, m, prev, q, 0.12f, 0xFFFFFF, 0.8f * a);
                prev = q;
            }
            for (int i = 0; i < 6; i++) {                  // cuentas de luz que bajan por el hilo
                float s = (t * 0.04f + i / 6f) % 1f;
                new Intro.Plane(g, m, o.add(d.scale(s)), l, u).sprite(0, 0, 0.8f, 0, 1, 0xFFFFFF, 0.8f * a);
            }
        }
    }

    // ------------------------------------------------------------------ explosion del jefe

    private static void boom(VertexConsumer g, Matrix4f m, Vector3f l, Vector3f u, One f, Vec3 c, float t) {
        float S = f.size, fl = 1 - sm(t / 14f), out = 1 - sm((t - f.life * 0.6f) / (f.life * 0.4f));
        Intro.Plane p = new Intro.Plane(g, m, c, l, u);
        p.sprite(0, 0, S * 9 * (1.2f - 0.5f * fl), 0, 1, f.color, fl);
        p.sprite(0, 0, S * 4.5f * fl, 0, 1, 0xFFFFFF, fl);
        for (int k = 0; k < 3; k++) {
            float q = (t - k * 3) / 26f;
            if (q <= 0 || q >= 1) continue;
            float r = S * (0.5f + 5f * sm(q));
            Intro.annulus(g, m, (float) c.x, (float) c.y - S * 0.6f + k * 0.4f, (float) c.z, r, S * 0.6f * (1 - q), 56, k == 1 ? 0xFFFFFF : f.color, 0.9f * (1 - q));
        }
        for (int i = 0; i < 16; i++) {                     // rayos
            float an = rnd(f.seed + i, 1) * Mth.TWO_PI, el = (rnd(f.seed + i, 2) - 0.3f) * 2f, len = S * (3 + 4 * rnd(f.seed + i, 3)) * sm(t / 6f);
            Vec3 d = new Vec3(Mth.cos(an) * Mth.cos(el), Mth.sin(el), Mth.sin(an) * Mth.cos(el));
            Intro.ribbon(g, m, c.add(d.scale(S * 0.3)), c.add(d.scale(S * 0.3 + len)), S * 0.5f * fl, f.color, 0.8f * fl);
            Intro.ribbon(g, m, c.add(d.scale(S * 0.3)), c.add(d.scale(S * 0.3 + len)), S * 0.15f * fl, 0xFFFFFF, fl);
        }
        for (int i = 0; i < 60; i++) {                     // brasas de su color
            int id = f.seed + i * 5;
            float lf = f.life * (0.5f + 0.5f * rnd(id, 4));
            if (t >= lf) continue;
            float an = rnd(id, 5) * Mth.TWO_PI, v = S * (0.06f + 0.14f * rnd(id, 6)), vy = S * (0.05f + 0.15f * rnd(id, 7)), q = t / lf;
            Vec3 e = c.add(Mth.cos(an) * v * t, vy * t - 0.03 * t * t, Mth.sin(an) * v * t);
            new Intro.Plane(g, m, e, l, u).sprite(0, 0, 0.5f * (1 - 0.6f * q), 0, 1, i % 3 == 0 ? 0xFFFFFF : f.color, out * (1 - q));
        }
    }

    // DPB mod 1.0.34: dibujo de la aparicion del cofre (birth): destello, 2 anillos y 22 trozos de cristal (rombos que giran y caen
    // con gravedad, cara de color y filo blanco) / ejecutor: cliente / forzar: empezar la raid
    private static void birthDraw(VertexConsumer g, Matrix4f m, Vector3f l, Vector3f u, One f, Vec3 c, float t) {
        float fl = 1 - sm(t / 10f), out = 1 - sm((t - f.life * 0.6f) / (f.life * 0.4f));
        Intro.Plane p = new Intro.Plane(g, m, c, l, u);
        p.sprite(0, 0, 7 * (1.2f - 0.5f * fl), 0, 1, f.color, 0.8f * fl);
        p.sprite(0, 0, 3.5f * fl, 0, 1, 0xFFFFFF, fl);
        for (int k = 0; k < 2; k++) {
            float q = (t - k * 3) / 18f;
            if (q <= 0 || q >= 1) continue;
            Intro.annulus(g, m, (float) c.x, (float) c.y + k * 0.3f, (float) c.z, 0.6f + 4.5f * sm(q), 0.5f * (1 - q), 48, k == 1 ? 0xC14CFF : 0xFFFFFF, 0.85f * (1 - q));
        }
        int[] cols = {0x2CE0A8, 0xC14CFF, 0xC8FFEC};
        for (int i = 0; i < 22; i++) {
            int id = f.seed + i * 7;
            float an = rnd(id, 1) * Mth.TWO_PI, v = 0.12f + 0.2f * rnd(id, 2), vy = 0.12f + 0.22f * rnd(id, 3), sz = 0.12f + 0.2f * rnd(id, 4);
            Vec3 e = c.add(Mth.cos(an) * v * t, vy * t - 0.02 * t * t, Mth.sin(an) * v * t);
            float sp = t * (0.25f + 0.35f * rnd(id, 5)), a = out;
            Vector3f ax = new Vector3f(Mth.cos(sp), Mth.sin(sp * 0.7f), Mth.sin(sp)).normalize().mul(sz);
            Vector3f ay = new Vector3f(-Mth.sin(sp * 1.3f), Mth.cos(sp), 0.4f).normalize().mul(sz * 1.8f);
            int col = cols[i % 3];
            shard(g, m, e, ax, ay, col, 0.85f * a);
            shard(g, m, e, new Vector3f(ax).mul(0.45f), new Vector3f(ay).mul(0.45f), 0xFFFFFF, a);
        }
    }

    /** DPB mod 1.0.34: rombo plano (trozo de cristal) en e con semiejes ax/ay / ejecutor: birthDraw. */
    private static void shard(VertexConsumer g, Matrix4f m, Vec3 e, Vector3f ax, Vector3f ay, int c, float a) {
        int r = c >> 16 & 255, gg = c >> 8 & 255, b = c & 255, al = (int) (Mth.clamp(a, 0, 1) * 255);
        float x = (float) e.x, y = (float) e.y, z = (float) e.z;
        g.addVertex(m, x + ay.x, y + ay.y, z + ay.z).setUv(0.5f, 0.5f).setColor(r, gg, b, al).setLight(ClientVfx.FULL_LIGHT);
        g.addVertex(m, x + ax.x, y + ax.y, z + ax.z).setUv(0.5f, 0.5f).setColor(r, gg, b, al).setLight(ClientVfx.FULL_LIGHT);
        g.addVertex(m, x - ay.x, y - ay.y, z - ay.z).setUv(0.5f, 0.5f).setColor(r, gg, b, al).setLight(ClientVfx.FULL_LIGHT);
        g.addVertex(m, x - ax.x, y - ax.y, z - ax.z).setUv(0.5f, 0.5f).setColor(r, gg, b, al).setLight(ClientVfx.FULL_LIGHT);
    }

    // ------------------------------------------------------------------ espadas

    private static Vec3 vel(One f) {
        float T = f.size;
        return f.b.subtract(f.a).scale(1.0 / T).add(0, 0.5 * ChestAttacks.G * T, 0);
    }

    private static Vec3 at(One f, Vec3 v, float t) {
        return f.a.add(v.scale(t)).add(0, -0.5 * ChestAttacks.G * t * t, 0);
    }

    /** DPB mod 1.0.21: SPIKE: espada de oro del juego (sprite 2D de 1 pixel de grosor, ItemSprite) con la punta por delante en
     *  su parabola, estela dorada; al caer se queda clavada (punta dentro) y brilla en el suelo. Forzar: /dpbhook chest spikes */
    private static void sword(MultiBufferSource bs, VertexConsumer g, Matrix4f m, Vector3f l, Vector3f u, One f, Vec3 cp, float t) {
        float T = f.size, S = 2.4f;
        Vec3 v = vel(f);
        boolean stuck = t >= T;
        float ft = Math.min(t, T);
        Vec3 dir = v.add(0, -ChestAttacks.G * ft, 0).normalize();
        if (stuck) dir = dir.add(0, -0.6, 0).normalize();   // se clava mas de pie
        Vec3 tip = stuck ? f.b.add(dir.scale(0.6)) : at(f, v, ft);
        float out = stuck ? 1 - sm((t - T - Fx.STUCK + 15) / 15f) : Math.min(1, t / 3f);
        if (!stuck) for (int k = 1; k <= 6; k++) {         // estela
            Vec3 a0 = at(f, v, Math.max(0, ft - k + 1)), a1 = at(f, v, Math.max(0, ft - k));
            float al = (1 - k / 7f) * out;
            Intro.ribbon(g, m, a1.subtract(cp), a0.subtract(cp), 0.7f * al, 0xFFD23C, 0.45f * al);
        }
        Vec3 o = tip.subtract(cp), mid = o.subtract(dir.scale(S * 0.62f));
        float pulse = 0.8f + 0.2f * Mth.sin(t * 0.7f + f.seed);
        new Intro.Plane(g, m, mid, l, u).sprite(0, 0, 3.4f * pulse, 0, 1, 0xFFC830, 0.3f * out);
        if (out > 0.05f) ItemSprite.draw(bs, m, mid, ItemSprite.along(dir, mid.scale(-1)), S * (0.4f + 0.6f * out), ItemSprite.SWORD);
        if (stuck) {                                       // impacto al clavarse y brillo en el suelo
            float q = (t - T) / 16f;
            Vec3 b = f.b.subtract(cp);
            if (q < 1) {
                Intro.annulus(g, m, (float) b.x, (float) b.y + 0.08f, (float) b.z, 0.3f + 2.4f * sm(q), 0.6f * (1 - q), 32, 0xFFD23C, 0.9f * (1 - q));
                new Intro.Plane(g, m, b.add(0, 0.4, 0), l, u).sprite(0, 0, 4 * (1 - q), 0, 1, 0xFFFFFF, 1 - q);
            }
            Intro.annulus(g, m, (float) b.x, (float) b.y + 0.06f, (float) b.z, 0.7f, 0.5f, 20, 0xFFC830, 0.35f * out * pulse);
        }
    }

    // ------------------------------------------------------------------ laser

    private static final int[] DOTS = {0xFF7A2C, 0x3C6CFF, 0xB04CFF, 0xFF4C8A, 0x2CF0FF};

    /** DPB mod 1.0.21: CHEST BEAM: haz verde muy grueso (como la captura de referencia): halo verde y morado, dos hebras
     *  brillantes con el centro mas oscuro, llamas a los lados, rayos morados, motas de colores que corren por el haz,
     *  destellos blancos de 4 puntas y estallido en la boca del cofre. Forzar: /dpbhook chest laser */
    private static void laser(VertexConsumer g, Matrix4f m, Vector3f l, Vector3f u, One f, Vec3 cp, float t) {
        float a = Math.min(1, t / 3f) * (1 - sm((t - f.life) / 8f));
        if (a <= 0) return;
        Vec3 o = f.a.subtract(cp), b = f.b.subtract(cp), d = b.subtract(o);
        double len = d.length();
        if (len < 0.1) return;
        Vec3 dn = d.scale(1 / len), side = dn.cross(o.add(b).scale(-0.5));
        side = side.lengthSqr() < 1e-6 ? new Vec3(0, 1, 0).cross(dn) : side.normalize();
        float w = f.size, beat = 0.9f + 0.1f * Mth.sin(t * 1.3f);
        int G = f.color, LIME = IntroFx.mix(G, 0xFFFFFF, 0.45f), PUR = 0x7A2CFF;
        Intro.ribbon(g, m, o, b, w * 9 * beat, PUR, 0.18f * a);          // halo morado
        Intro.ribbon(g, m, o, b, w * 7 * beat, G, 0.3f * a);             // halo verde
        Intro.ribbon(g, m, o, b, w * 4.2f, G, 0.55f * a);
        for (int sd = -1; sd <= 1; sd += 2) {                            // dos hebras: el centro queda mas oscuro
            Vec3 off = side.scale(sd * w * 1.1);
            Intro.ribbon(g, m, o.add(off), b.add(off), w * 1.4f, LIME, 0.85f * a);
            Intro.ribbon(g, m, o.add(off), b.add(off), w * 0.4f, 0xFFFFFF, 0.7f * a);
        }
        int segs = (int) Mth.clamp(len / 2, 4, 80);
        laserFlow(g, m, o, d, side, dn, len, w, segs, t, a, G, LIME);  // 1.0.22: mas animacion
        for (int sd = -1; sd <= 1; sd += 2) for (int i = 0; i < segs; i++) {   // llamas a los lados
            float s0 = (float) i / segs, s1 = (float) (i + 1) / segs;
            float fl0 = flick(f.seed + sd, i, t), fl1 = flick(f.seed + sd, i + 1, t);
            Vec3 p0 = o.add(d.scale(s0)).add(side.scale(sd * w * (2.4 + 1.8 * fl0))), p1 = o.add(d.scale(s1)).add(side.scale(sd * w * (2.4 + 1.8 * fl1)));
            Intro.ribbon(g, m, p0, p1, w * (0.9f + 1.2f * fl0), G, 0.35f * a * fl0);
        }
        int frame = (int) (t / 2);                                       // rayos morados (cambian cada 2 ticks)
        for (int k = 0; k < 3; k++) {
            int id = f.seed + frame * 31 + k * 7;
            float s0 = rnd(id, 1) * 0.8f, sl = 0.1f + 0.15f * rnd(id, 2), sd = rnd(id, 3) < 0.5f ? -1 : 1;
            Vec3 prev = null;
            for (int j = 0; j <= 6; j++) {
                float s = s0 + sl * j / 6f, off = w * (1.6f + 1.6f * Mth.sin(j / 6f * Mth.PI)) + (rnd(id, 10 + j) - 0.5f) * w * 1.5f;
                Vec3 q = o.add(d.scale(s)).add(side.scale(sd * off));
                if (prev != null) {
                    Intro.ribbon(g, m, prev, q, w * 0.6f, 0xC03CFF, 0.6f * a);
                    Intro.ribbon(g, m, prev, q, w * 0.15f, 0xF0C8FF, 0.9f * a);
                }
                prev = q;
            }
        }
        int nd = (int) Mth.clamp(len * 1.5, 10, 160);                    // motas de colores que corren por el haz
        for (int i = 0; i < nd; i++) {
            int id = f.seed + i * 13;
            float q = (rnd(id, 1) + t * (0.01f + 0.02f * rnd(id, 2))) % 1f, off = (rnd(id, 3) - 0.5f) * w * 5;
            Vec3 pos = o.add(d.scale(q)).add(side.scale(off));
            new Intro.Plane(g, m, pos, l, u).sprite(0, 0, 0.25f + 0.2f * rnd(id, 4), 0, 1, DOTS[i % DOTS.length], 0.9f * a);
        }
        int ns = (int) Mth.clamp(len / 4, 3, 30);                        // destellos blancos de 4 puntas
        for (int i = 0; i < ns; i++) {
            int id = f.seed + i * 17 + (int) (t / 6) * 101;
            float q = rnd(id, 1), tw = Mth.sin((t % 6) / 6f * Mth.PI);
            Vec3 pos = o.add(d.scale(q)).add(side.scale((rnd(id, 2) - 0.5f) * w * 4));
            Intro.Plane sp = new Intro.Plane(g, m, pos, l, u);
            float r = (0.4f + 0.5f * rnd(id, 3)) * tw;
            sp.line(-r, 0, r, 0, r * 0.18f, 0xFFFFFF, a);
            sp.line(0, -r, 0, r, r * 0.18f, 0xFFFFFF, a);
            sp.sprite(0, 0, r * 0.9f, 0, 1, 0xFFFFFF, 0.6f * a);
        }
        Intro.Plane po = new Intro.Plane(g, m, o, l, u);                 // estallido en la boca del cofre
        po.sprite(0, 0, 7f * beat, 0, 1, G, 0.6f * a);
        po.sprite(0, 0, 3f, 0, 1, 0xFFFFFF, a);
        for (int k = 0; k < 8; k++) {
            float an = k * Mth.PI / 4 + t * 0.05f, rr = (k % 2 == 0 ? 4.5f : 2.5f) * beat;
            po.line(0, 0, Mth.cos(an) * rr, Mth.sin(an) * rr, 0.25f, k % 2 == 0 ? 0xFFFFFF : 0xFF7AD8, a);
        }
        Intro.Plane pb = new Intro.Plane(g, m, b, l, u);                 // impacto
        pb.sprite(0, 0, 6f * beat, 0, 1, G, 0.7f * a);
        pb.sprite(0, 0, 2.5f, 0, 1, 0xFFFFFF, a);
        Intro.annulus(g, m, (float) b.x, (float) b.y + 0.1f, (float) b.z, 1.5f + (t * 0.3f) % 3f, 0.5f, 24, G, 0.7f * a);
    }

    /** DPB mod 1.0.22: animacion del CHEST BEAM: nucleo que ondula hacia el suelo, pulsos de energia que bajan del cofre al
     *  impacto, dos espirales verde/blanca que giran alrededor del haz y anillos que viajan por el. Ejecutor: cliente (laser).
     *  Forzar: /dpbhook chest laser */
    // DPB mod 1.0.34: nucleo negro del CHEST BEAM: cinta negra que palpita y vetas morado oscuro que corren por dentro / ejecutor:
    // cliente (onRender, con mezcla normal) / forzar: /dpbhook chest laser
    private static void laserCore(VertexConsumer k, Matrix4f m, One f, Vec3 cp, float t) {
        float a = Math.min(1, t / 3f) * (1 - sm((t - f.life) / 8f));
        if (a <= 0) return;
        Vec3 o = f.a.subtract(cp), b = f.b.subtract(cp), d = b.subtract(o);
        double len = d.length();
        if (len < 0.1) return;
        float w = f.size, beat = 0.85f + 0.15f * Mth.sin(t * 0.9f);
        Intro.ribbon(k, m, o, b, w * 1.9f * beat, 0x14001E, 0.55f * a);
        Intro.ribbon(k, m, o, b, w * 1.1f * beat, 0x000000, 0.95f * a);
        int segs = (int) Mth.clamp(len / 2, 4, 80);
        for (int i = 0; i < segs; i++) {
            float s0 = (float) i / segs, s1 = (float) (i + 1) / segs;
            float wv = 0.5f + 0.5f * Mth.sin((float) (s0 * len) * 0.9f - t * 1.1f);
            Intro.ribbon(k, m, o.add(d.scale(s0)), o.add(d.scale(s1)), w * 0.5f * wv, 0x3A0060, 0.7f * wv * a);
        }
    }

    private static void laserFlow(VertexConsumer g, Matrix4f m, Vec3 o, Vec3 d, Vec3 side, Vec3 dn, double len, float w, int segs,
                                  float t, float a, int G, int LIME) {
        Vec3 n2 = dn.cross(side).normalize();
        for (int i = 0; i < segs; i++) {                                 // nucleo que ondula (ondas que corren hacia abajo)
            float s0 = (float) i / segs, s1 = (float) (i + 1) / segs;
            float wv = 0.5f + 0.5f * Mth.sin((float) (s0 * len) * 0.7f - t * 0.9f);
            Intro.ribbon(g, m, o.add(d.scale(s0)), o.add(d.scale(s1)), w * (1.2f + 2.2f * wv), LIME, (0.25f + 0.35f * wv) * a);
        }
        for (int k = 0; k < 5; k++) {                                    // pulsos que bajan
            float q = (t * 0.035f + k / 5f) % 1f, ql = Math.min(1, q + 0.05f);
            float env = Mth.sin(q * Mth.PI);
            Intro.ribbon(g, m, o.add(d.scale(q)), o.add(d.scale(ql)), w * 6.5f, G, 0.45f * env * a);
            Intro.ribbon(g, m, o.add(d.scale(q)), o.add(d.scale(ql)), w * 2.5f, 0xFFFFFF, 0.7f * env * a);
        }
        int hs = (int) Mth.clamp(len * 1.5, 12, 160);                    // dos espirales que giran
        for (int arm = 0; arm < 2; arm++) {
            Vec3 prev = null;
            for (int j = 0; j <= hs; j++) {
                float s = (float) j / hs;
                double an = s * len * 0.45 - t * 0.35 + arm * Math.PI, rr = w * 3.2;
                Vec3 q = o.add(d.scale(s)).add(side.scale(Math.cos(an) * rr)).add(n2.scale(Math.sin(an) * rr));
                if (prev != null) Intro.ribbon(g, m, prev, q, w * 0.45f, arm == 0 ? 0xFFFFFF : LIME, 0.6f * a);
                prev = q;
            }
        }
        for (int k = 0; k < 4; k++) {                                    // anillos que viajan por el haz
            float q = (t * 0.025f + k / 4f) % 1f, env = Mth.sin(q * Mth.PI), rr = w * (3.5f + 1.5f * env);
            Vec3 c = o.add(d.scale(q)), prev = null;
            for (int j = 0; j <= 16; j++) {
                double an = j * Math.PI * 2 / 16;
                Vec3 p = c.add(side.scale(Math.cos(an) * rr)).add(n2.scale(Math.sin(an) * rr));
                if (prev != null) Intro.ribbon(g, m, prev, p, w * 0.35f, LIME, 0.55f * env * a);
                prev = p;
            }
        }
    }

    private static float flick(int seed, int i, float t) {
        float k = t * 0.35f + i * 0.7f;
        int f0 = Mth.floor(k);
        return Mth.lerp(k - f0, rnd(seed * 7 + i, f0), rnd(seed * 7 + i, f0 + 1));
    }
}
