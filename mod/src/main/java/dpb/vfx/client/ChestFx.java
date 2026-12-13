package dpb.vfx.client;

import com.mojang.blaze3d.vertex.VertexConsumer;
import dpb.island.ChestAttacks;
import dpb.vfx.Fx;
import dpb.vfx.VfxPayload;
import net.minecraft.client.Camera;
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

    private static final class One { int kind, color, age, life, seed; Vec3 a, b, pa; float size, gm = 1; java.util.ArrayDeque<Vec3> hist; }   // DPB mod 1.0.47: gm = gravedad de la lluvia (x G_RAIN)
    private static final List<One> LIST = new ArrayList<>();
    private static final Map<Integer, One> LASERS = new HashMap<>();
    /** DPB mod 1.0.45: tornado (TORNADO HOLD) y hacha (BUMERANXE), uno por clave; se renuevan cada tick. */
    private static final Map<Integer, One> SPINS = new HashMap<>();
    private static net.minecraft.world.item.ItemStack[] stacks;
    private static final net.minecraft.world.item.ItemStack AXE_ITEM = new net.minecraft.world.item.ItemStack(net.minecraft.world.item.Items.IRON_AXE);
    static { AXE_ITEM.set(net.minecraft.core.component.DataComponents.ENCHANTMENT_GLINT_OVERRIDE, true); }   // DPB mod 1.0.47: el hacha brilla
    /** DPB mod 1.0.47: rastro de energia del CHEST BEAM en el suelo: {x, y, z, edad}. */
    private static final java.util.ArrayDeque<double[]> SCORCH = new java.util.ArrayDeque<>();
    private static final int SCORCH_LIFE = 140;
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
        if (f.kind == Fx.TORNADO || f.kind == Fx.AXE) {    // DPB mod 1.0.45
            One o = SPINS.get(p.ent());
            if (o != null && o.kind == f.kind) { o.pa = o.a; o.a = f.a; o.b = f.b; o.color = f.color; o.life = o.age + f.life; return; }
            f.pa = f.a; f.hist = new java.util.ArrayDeque<>();
            SPINS.put(p.ent(), f);
            return;
        }
        if (f.kind == Fx.ITEM) { f.gm = p.size() > 0 ? p.size() : 1; f.size = f.life; f.life = special(f) ? grabAt(f) + GRAB : f.life + 8; }   // DPB mod 1.0.45
        if (f.kind == Fx.SUPPORT) f.life += BURST;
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
        if (mc.level == null) { LIST.clear(); LASERS.clear(); SPINS.clear(); SCORCH.clear(); return; }
        if (mc.isPaused()) return;
        scorchTick(mc);   // DPB mod 1.0.47
        LIST.removeIf(f -> ++f.age >= f.life);
        // DPB mod 1.0.45: tornado y hacha (se apagan en 10 ticks sin renovarse); motas del tornado y de la zona de cura
        SPINS.values().removeIf(f -> ++f.age >= f.life + 10);
        for (One f : SPINS.values()) {
            if (f.age > f.life) continue;
            if (f.kind == Fx.AXE) { f.hist.addFirst(f.a); while (f.hist.size() > 9) f.hist.removeLast(); }
            if (f.kind == Fx.TORNADO) for (int i = 0; i < 4; i++) {   // DPB mod 1.0.47: chispas azules y violetas que suben girando
                double k = Math.random(), an = Math.random() * Math.PI * 2, rr = f.size * (0.08 + 0.3 * Math.pow(k, 1.4)), h = k * f.size;
                var q = ClientVfx.add(3, f.a.x + Math.cos(an) * rr, f.a.y + h, f.a.z + Math.sin(an) * rr, TOR[i % TOR.length], 0.08f + (float) Math.random() * 0.1f, 14 + (int) (Math.random() * 12));
                q.vx = -Math.sin(an) * 0.35; q.vz = Math.cos(an) * 0.35; q.vy = 0.18 + Math.random() * 0.15; q.drag = 0.92f;
            }
        }
        for (One f : LIST) if (f.kind == Fx.SUPPORT && f.age < f.life - BURST && f.age % 2 == 0) {
            double an = Math.random() * Math.PI * 2, rr = Math.sqrt(Math.random()) * f.size;
            var q = ClientVfx.add(3, f.a.x + Math.cos(an) * rr, f.a.y + 0.1, f.a.z + Math.sin(an) * rr, Math.random() < 0.3 ? 0xFFFFFF : f.color, 0.12f, 22);
            q.vy = 0.06 + Math.random() * 0.05; q.drag = 0.97f;
        }
        LASERS.values().removeIf(f -> ++f.age >= f.life + 8);   // 8 ticks para apagarse
    }

    private static void onRender(RenderLevelStageEvent e) {
        if (LIST.isEmpty() && LASERS.isEmpty() && SPINS.isEmpty() && SCORCH.isEmpty() || e.getStage() != RenderLevelStageEvent.Stage.AFTER_PARTICLES) return;
        if (Minecraft.getInstance().level == null) return;
        MultiBufferSource.BufferSource bs = VfxBuffers.get();
        Matrix4f m = e.getPoseStack().last().pose();
        Vec3 cp = e.getCamera().getPosition();
        Vector3f l = e.getCamera().getLeftVector(), u = e.getCamera().getUpVector();
        float pt = e.getPartialTick().getGameTimeDeltaPartialTick(false);
        VertexConsumer g = bs.getBuffer(ClientVfx.spriteType("glow", false, true));
        if (!SCORCH.isEmpty()) scorchDraw(g, m, cp, pt);   // DPB mod 1.0.47
        for (One f : LIST) {
            float t = f.age + pt;
            switch (f.kind) {
                case Fx.SUMMON -> summon(g, m, l, u, f, f.a.subtract(cp), cp, t);
                case Fx.BOSSBOOM -> boom(g, m, l, u, f, f.a.subtract(cp), t);
                case BIRTH -> birthDraw(g, m, l, u, f, f.a.subtract(cp), t);
                case Fx.SWORD -> sword(bs, g, m, l, u, f, cp, t);
                case Fx.ITEM -> item(bs, g, m, l, u, f, cp, t);          // DPB mod 1.0.45
                case Fx.SUPPORT -> support(g, m, l, u, f, cp, t);
                default -> { }
            }
        }
        for (One f : SPINS.values()) {                     // DPB mod 1.0.45
            float t = f.age + pt;
            if (f.kind == Fx.TORNADO) tornado(g, m, f, cp, t, pt);
            else axe(bs, g, m, l, u, f, cp, t, pt);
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

    // ------------------------------------------------------------------ DPB mod 1.0.45: ataques nuevos del cofre

    private static final int GRAB = 34, BURST = 24;   // DPB mod 1.0.47: el cofre los recupera mas despacio (antes 16)

    private static boolean special(One f) { return f.color >= ChestAttacks.RAIN_ITEMS.length - ChestAttacks.SPECIAL; }
    private static int grabAt(One f) { return Math.max(10, Math.min(40, (int) (f.size * 0.55f))); }   // DPB mod 1.0.47: caen mas antes de que los atrape

    private static net.minecraft.world.item.ItemStack stack(int i) {
        if (stacks == null) {
            stacks = new net.minecraft.world.item.ItemStack[ChestAttacks.RAIN_ITEMS.length];
            for (int k = 0; k < stacks.length; k++) stacks[k] = new net.minecraft.world.item.ItemStack(ChestAttacks.RAIN_ITEMS[k]);
        }
        return stacks[Mth.clamp(i, 0, stacks.length - 1)];
    }

    private static Vec3 itemAt(One f, float t) {
        float T = f.size;
        double G = ChestAttacks.G_RAIN * f.gm;            // DPB mod 1.0.47: gravedad propia de la lluvia
        Vec3 v = f.b.subtract(f.a).scale(1.0 / T).add(0, 0.5 * G * T, 0);
        return f.a.add(v.scale(t)).add(0, -0.5 * G * t * t, 0);
    }

    // DPB mod 1.0.45: objeto del RANDOM RAIN: objeto del juego que cae dando vueltas con una estela corta; al llegar al suelo
    // salta un poco de polvo y se hunde. Totem y manzanas: a media caida el cofre los atrapa con una linea verde y los vuelve a
    // tragar / ejecutor: cliente / forzar: /dpbhook chest rain
    private static void item(MultiBufferSource bs, VertexConsumer g, Matrix4f m, Vector3f l, Vector3f u, One f, Vec3 cp, float t) {
        boolean sp = special(f);
        Vec3 o;
        float sz = 0.75f, al = 1;
        if (sp && t > grabAt(f)) {
            float q = sm(Math.min(1, (t - grabAt(f)) / GRAB));
            Vec3 c = ChestFairy.where();
            if (c == null) c = f.a;
            Vec3 held = itemAt(f, grabAt(f));
            o = held.lerp(c, q * q);
            sz *= 1 - 0.7f * q * q;
            Vec3 a0 = c.subtract(cp), b0 = o.subtract(cp);
            for (int k = 0; k < 6; k++) {                  // linea que lo atrapa (un poco ondulada)
                Vec3 p0 = a0.lerp(b0, k / 6.0).add(0, 0.25 * Mth.sin(t * 0.8f + k), 0), p1 = a0.lerp(b0, (k + 1) / 6.0).add(0, 0.25 * Mth.sin(t * 0.8f + k + 1), 0);
                Intro.ribbon(g, m, p0, p1, 0.35f, 0x4CFF7A, 0.6f * (1 - q * 0.5f));
                Intro.ribbon(g, m, p0, p1, 0.1f, 0xFFFFFF, 0.9f);
            }
            new Intro.Plane(g, m, b0, l, u).sprite(0, 0, 1.6f, 0, 1, 0xFFE070, 0.7f);
        } else {
            float ft = Math.min(t, f.size);
            o = itemAt(f, ft);
            if (t > f.size) {                              // en el suelo: polvo y se hunde
                float q = (t - f.size) / 8f;
                al = 1 - q;
                o = o.add(0, -0.4 * q, 0);
                Vec3 b = f.b.subtract(cp);
                if (q < 0.6f) Intro.annulus(g, m, (float) b.x, (float) b.y + 0.05f, (float) b.z, 0.2f + 0.9f * q, 0.25f, 14, 0xD8C8B0, 0.5f * (1 - q));
            } else for (int k = 1; k <= 3; k++) {
                Vec3 a0 = itemAt(f, Math.max(0, ft - k + 1)), a1 = itemAt(f, Math.max(0, ft - k));
                Intro.ribbon(g, m, a1.subtract(cp), a0.subtract(cp), 0.3f * (1 - k / 4f), sp ? 0xFFE070 : 0xC8B8FF, 0.3f * (1 - k / 4f));
            }
        }
        if (al <= 0.02f) return;
        org.joml.Quaternionf rot = new org.joml.Quaternionf().rotateY(t * 0.21f + f.seed).rotateX(t * 0.33f + f.seed * 0.7f);
        ItemSprite.draw(bs, m, o.subtract(cp), rot, sz * al, stack(f.color));
    }

    /** DPB mod 1.0.47: colores del tornado (azul electrico, violeta, lila y blanco rosado). */
    private static final int[] TOR = {0x3C48FF, 0x8A5CFF, 0xC79CFF, 0xF4E0FF, 0x5C8CFF};

    // DPB mod 1.0.47: TORNADO HOLD rehecho (referencia: "tornado recursos", el tercero): embudo de energia azul y violeta con
    // muchas vetas brillantes en espiral inclinadas, nucleo blanco rosado que baja hasta la base, rayos que saltan del borde,
    // disco brillante con ondas en el suelo y corriente hasta el jugador atrapado (b); un 50 % mas grande (alto = size) /
    // ejecutor: cliente / forzar: /dpbhook chest tornado
    private static void tornado(VertexConsumer g, Matrix4f m, One f, Vec3 cp, float t, float pt) {
        float fade = f.age <= f.life ? Math.min(1, t / 6f) : Math.max(0, 1 - (f.age - f.life + pt) / 10f);
        if (fade <= 0) return;
        Vec3 c = f.pa.lerp(f.a, pt).subtract(cp);
        float H = f.size;
        // vetas en espiral: anillos inclinados apilados que giran rapido abajo y mas lento arriba
        int layers = 22;
        for (int i = 0; i < layers; i++) {
            float k = i / (float) (layers - 1), y = k * H, rad = rad(H, k) * (1 + 0.08f * Mth.sin(t * 0.35f + i * 1.3f));
            double cx = c.x + sway(H, k, t, 0), cz = c.z + sway(H, k, t, 1);
            float tiltA = 0.18f + 0.1f * Mth.sin(i * 2.1f), tiltD = i * 1.7f + t * 0.05f;
            for (int s2 = 0; s2 < 3; s2++) {
                float a0 = -t * (0.62f - 0.28f * k) + s2 * Mth.TWO_PI / 3 + i * 0.9f, arc = 1.6f + 1.2f * rnd(i * 7 + s2, 5);
                int col = TOR[(i + s2) % 3], n = 9;
                Vec3 prev = null;
                for (int j = 0; j <= n; j++) {
                    float an = a0 + arc * j / n, w = j / (float) n;
                    double tl = Mth.sin(an - tiltD) * rad * tiltA;
                    Vec3 pnt = new Vec3(cx + Mth.cos(an) * rad, c.y + y + tl + j * 0.05f, cz + Mth.sin(an) * rad);
                    if (prev != null) {
                        float env = Mth.sin(w * Mth.PI) * fade * (0.55f + 0.45f * k);
                        Intro.ribbon(g, m, prev, pnt, 0.55f + 0.5f * k, col, 0.32f * env);
                        Intro.ribbon(g, m, prev, pnt, 0.12f + 0.1f * k, s2 == 0 ? 0xFFFFFF : 0xE8D8FF, 0.75f * env);
                    }
                    prev = pnt;
                }
            }
        }
        // nucleo: columna blanca rosada que se estrecha hacia la base, con brillos que suben
        Vec3 prev = null;
        for (int i = 0; i <= 12; i++) {
            float k = i / 12f;
            Vec3 q = new Vec3(c.x + sway(H, k, t, 0), c.y + k * H * 0.85, c.z + sway(H, k, t, 1));
            if (prev != null) {
                float w = 0.25f + 1.6f * k;
                Intro.ribbon(g, m, prev, q, w * 2.4f, 0x8A5CFF, 0.25f * fade);
                Intro.ribbon(g, m, prev, q, w, 0xF4E0FF, 0.55f * fade * (0.8f + 0.2f * Mth.sin(t * 0.9f + i)));
            }
            prev = q;
        }
        Camera cam = Minecraft.getInstance().gameRenderer.getMainCamera();
        Vector3f l = cam.getLeftVector(), u = cam.getUpVector();
        new Intro.Plane(g, m, c.add(sway(H, 0.6f, t, 0), H * 0.55, sway(H, 0.6f, t, 1)), l, u).sprite(0, 0, H * 0.9f, 0, 1, 0xB47CFF, 0.35f * fade);
        for (int i = 0; i < 8; i++) {
            float q = (t * 0.03f + i / 8f) % 1f;
            Vec3 p = c.add(sway(H, q, t, 0), q * H * 0.85, sway(H, q, t, 1));
            new Intro.Plane(g, m, p, l, u).sprite(0, 0, 1.4f, 0, 1, 0xFFFFFF, 0.6f * fade * Mth.sin(q * Mth.PI));
        }
        // rayos: cada 3 ticks 2 rayos quebrados que saltan del borde hacia fuera
        int fr = (int) (t / 3);
        for (int b = 0; b < 2; b++) {
            int id = f.seed + fr * 53 + b * 11;
            if (rnd(id, 1) < 0.35f) continue;
            float k = 0.35f + 0.6f * rnd(id, 2), an = rnd(id, 3) * Mth.TWO_PI, rad = rad(H, k), al = fade * (1 - (t % 3) / 3f);
            Vec3 p0 = new Vec3(c.x + Mth.cos(an) * rad, c.y + k * H, c.z + Mth.sin(an) * rad), p1 = p0;
            for (int j = 1; j <= 6; j++) {
                float r2 = rad + j * (0.45f + 0.3f * rnd(id, 10 + j));
                Vec3 p2 = new Vec3(c.x + Mth.cos(an + (rnd(id, 20 + j) - 0.5f) * 0.5f) * r2, p0.y + (rnd(id, 30 + j) - 0.6f) * 1.2f * j * 0.4f, c.z + Mth.sin(an + (rnd(id, 20 + j) - 0.5f) * 0.5f) * r2);
                Intro.ribbon(g, m, p1, p2, 0.4f, 0x6C7CFF, 0.6f * al);
                Intro.ribbon(g, m, p1, p2, 0.1f, 0xFFFFFF, al);
                p1 = p2;
            }
        }
        // disco brillante en el suelo con ondas que se abren
        float R = H * 0.22f;
        Intro.annulus(g, m, (float) c.x, (float) c.y + 0.08f, (float) c.z, R * 0.5f, R, 32, 0x3C48FF, 0.45f * fade);
        Intro.annulus(g, m, (float) c.x, (float) c.y + 0.09f, (float) c.z, R * 0.15f, R * 0.35f, 24, 0xF4E0FF, 0.7f * fade);
        for (int k = 0; k < 3; k++) {
            float q = (t * 0.04f + k / 3f) % 1f;
            Intro.annulus(g, m, (float) c.x, (float) c.y + 0.1f, (float) c.z, R * (0.6f + 1.6f * q), 0.25f * (1 - q) + 0.05f, 40, k == 1 ? 0x8A5CFF : 0x5C8CFF, 0.7f * fade * (1 - q));
        }
        if (f.b.distanceToSqr(f.a) > 0.5) {                // corriente hasta el atrapado
            Vec3 b = f.b.subtract(cp).add(0, 0.9, 0);
            for (int j = 0; j < 10; j++) {
                float q0 = j / 10f, q1 = (j + 1) / 10f;
                Vec3 p0 = c.lerp(b, q0).add(0.5 * Mth.cos(t * 0.9f + j), 0, 0.5 * Mth.sin(t * 0.9f + j)), p1 = c.lerp(b, q1).add(0.5 * Mth.cos(t * 0.9f + j + 1), 0, 0.5 * Mth.sin(t * 0.9f + j + 1));
                Intro.ribbon(g, m, p0, p1, 0.6f, 0x8A5CFF, 0.35f * fade);
                Intro.ribbon(g, m, p0, p1, 0.15f, 0xFFFFFF, 0.6f * fade);
            }
        }
    }

    /** DPB mod 1.0.47: radio del embudo a la altura k (0 base, 1 arriba). */
    private static float rad(float H, float k) { return H * (0.06f + 0.34f * (float) Math.pow(k, 1.35)); }

    /** DPB mod 1.0.47: vaiven del eje del tornado (eje 0 = x, 1 = z). */
    private static double sway(float H, float k, float t, int ax) {
        return H * 0.05f * k * (ax == 0 ? Mth.sin(t * 0.12f + k * 3) : Mth.cos(t * 0.1f + k * 2.5f));
    }

    // DPB mod 1.0.45: BUMERANXE: hacha de hierro del juego que gira de canto en su vuelo con estela plateada y morada; con el
    // jugador enganchado (color 1) una cadena de luz la une al cofre / ejecutor: cliente / forzar: /dpbhook chest axe
    private static void axe(MultiBufferSource bs, VertexConsumer g, Matrix4f m, Vector3f l, Vector3f u, One f, Vec3 cp, float t, float pt) {
        if (f.age > f.life) return;
        Vec3 o = f.pa.lerp(f.a, pt), rel = o.subtract(cp), mv = f.a.subtract(f.pa);
        Vec3 prev = rel;
        int k = 0;
        for (Vec3 h : f.hist) {
            if (k++ == 0) continue;
            Vec3 hr = h.subtract(cp);
            float q = 1 - k / 10f;
            Intro.ribbon(g, m, hr, prev, 0.9f * q, 0xB8C8E0, 0.35f * q);
            Intro.ribbon(g, m, hr, prev, 0.3f * q, 0xB04CFF, 0.5f * q);
            prev = hr;
        }
        if (f.color == 1) {
            Vec3 c = f.b.subtract(cp);
            for (int j = 0; j < 10; j++) {
                Vec3 p0 = rel.lerp(c, j / 10.0).add(0, 0.2 * Mth.sin(t * 1.1f + j), 0), p1 = rel.lerp(c, (j + 1) / 10.0).add(0, 0.2 * Mth.sin(t * 1.1f + j + 1), 0);
                Intro.ribbon(g, m, p0, p1, 0.45f, 0xB04CFF, 0.55f);
                Intro.ribbon(g, m, p0, p1, 0.12f, 0xFFFFFF, 0.9f);
                if (j % 2 == 0) new Intro.Plane(g, m, p0, l, u).sprite(0, 0, 0.6f, 0, 1, 0xE0B0FF, 0.7f);
            }
        }
        // DPB mod 1.0.47: el hacha brilla: halo que late, nucleo blanco y destellos que la rodean (y brillo de encantamiento)
        Intro.Plane hp = new Intro.Plane(g, m, rel, l, u);
        float beat = 0.85f + 0.15f * Mth.sin(t * 0.8f);
        hp.sprite(0, 0, 4.2f * beat, 0, 1, 0xB04CFF, 0.55f);
        hp.sprite(0, 0, 2.2f * beat, 0, 1, 0xE0B0FF, 0.6f);
        hp.sprite(0, 0, 1.0f, 0, 1, 0xFFFFFF, 0.5f);
        for (int i = 0; i < 4; i++) {
            float an = t * 0.5f + i * Mth.HALF_PI, r = 1.1f;
            star4(new Intro.Plane(g, m, rel.add(Mth.cos(an) * r * l.x() + Mth.sin(an) * r * u.x(), Mth.cos(an) * r * l.y() + Mth.sin(an) * r * u.y(), Mth.cos(an) * r * l.z() + Mth.sin(an) * r * u.z()), l, u), 0.35f, 0.9f);
        }
        float yaw = mv.horizontalDistanceSqr() > 1e-4 ? (float) Math.atan2(-mv.z, mv.x) : t * 0.05f;
        org.joml.Quaternionf rot = new org.joml.Quaternionf().rotateY(yaw).rotateZ(-t * (f.color == 1 ? 0.25f : 0.9f));
        ItemSprite.draw(bs, m, rel, rot, 1.7f, AXE_ITEM);
    }

    private static void star4(Intro.Plane p, float r, float a) {
        p.sprite(0, 0, r * 1.6f, 0, 1, 0xC79CFF, 0.5f * a);
        p.line(-r, 0, r, 0, r * 0.2f, 0xFFFFFF, a);
        p.line(0, -r, 0, r, r * 0.2f, 0xFFFFFF, a);
    }

    // DPB mod 1.0.47: RASTRO DEL CHEST BEAM: donde el haz toca el suelo queda una franja de energia verde (SCORCH_LIFE ticks)
    // que palpita, con chispazos y motas que suben / ejecutor: cliente (onTick) / forzar: /dpbhook chest laser
    private static void scorchTick(Minecraft mc) {
        for (double[] q : SCORCH) q[3]++;
        while (!SCORCH.isEmpty() && SCORCH.peekLast()[3] >= SCORCH_LIFE) SCORCH.removeLast();
        for (One f : LASERS.values()) {
            if (f.age > f.life) continue;
            net.minecraft.core.BlockPos bp = net.minecraft.core.BlockPos.containing(f.b.x, f.b.y - 0.3, f.b.z);
            if (mc.level.getBlockState(bp).isAir()) continue;
            double[] last = SCORCH.peekFirst();
            if (last != null && last[3] < 2 && Mth.square(last[0] - f.b.x) + Mth.square(last[2] - f.b.z) < 0.36) continue;
            SCORCH.addFirst(new double[]{f.b.x, bp.getY() + 1.02, f.b.z, 0});
            if (SCORCH.size() > 500) SCORCH.removeLast();
        }
        int i = 0;
        for (double[] q : SCORCH) {
            if (i++ % 6 != 0 || Math.random() > 0.35) continue;
            var p = ClientVfx.add(3, q[0] + (Math.random() - 0.5) * 1.2, q[1] + 0.1, q[2] + (Math.random() - 0.5) * 1.2, Math.random() < 0.3 ? 0xFFFFFF : 0x4CFF2C, 0.08f + (float) Math.random() * 0.08f, 18 + (int) (Math.random() * 14));
            p.vy = 0.05 + Math.random() * 0.06; p.drag = 0.96f;
        }
    }

    private static void scorchDraw(VertexConsumer g, Matrix4f m, Vec3 cp, float pt) {
        double[] prev = null;
        int i = 0;
        for (double[] q : SCORCH) {
            i++;
            if (prev != null && Mth.square(prev[0] - q[0]) + Mth.square(prev[2] - q[2]) < 9 && Math.abs(prev[1] - q[1]) < 2.5) {
                float age = (float) (q[3] + pt), k = age / SCORCH_LIFE, al = (1 - sm((k - 0.45f) / 0.55f)) * Math.min(1, age / 2f);
                float beat = 0.75f + 0.25f * Mth.sin(age * 0.5f - i * 0.4f);
                Vec3 a = new Vec3(prev[0] - cp.x, prev[1] - cp.y, prev[2] - cp.z), b = new Vec3(q[0] - cp.x, q[1] - cp.y, q[2] - cp.z);
                float w = 1.9f * (1 - 0.35f * k);
                flatStrip(g, m, a, b, w * 1.8f, 0x2CB01C, 0.35f * al);
                flatStrip(g, m, a, b, w, 0x4CFF2C, 0.6f * al * beat);
                flatStrip(g, m, a.add(0, 0.01, 0), b.add(0, 0.01, 0), w * 0.3f, 0xE8FFD8, 0.85f * al * beat);
                if ((i + (int) (age / 3)) % 7 == 0) {          // chispazo que salta de la franja
                    int id = i * 31 + (int) (age / 3);
                    Vec3 s0 = b, s1 = b.add((rnd(id, 1) - 0.5) * 2.2, 0.3 + rnd(id, 2) * 0.9, (rnd(id, 3) - 0.5) * 2.2);
                    Intro.ribbon(g, m, s0, s1, 0.18f, 0x9CFF6C, 0.8f * al);
                }
            }
            prev = q;
        }
    }

    /** DPB mod 1.0.47: cinta plana sobre el suelo de a a b (bordes suaves con la textura glow). */
    private static void flatStrip(VertexConsumer g, Matrix4f m, Vec3 a, Vec3 b, float w, int c, float al) {
        if (al <= 0.01f) return;
        Vec3 d = b.subtract(a);
        Vec3 sd = new Vec3(-d.z, 0, d.x);
        if (sd.lengthSqr() < 1e-6) return;
        sd = sd.normalize().scale(w * 0.5);
        Vec3 ex = d.normalize().scale(w * 0.25);                   // se solapa un poco con el tramo siguiente
        Vec3 a0 = a.subtract(ex), b0 = b.add(ex);
        int r = c >> 16 & 255, gg = c >> 8 & 255, bb = c & 255, aa = (int) (Mth.clamp(al, 0, 1) * 255);
        g.addVertex(m, (float) (a0.x - sd.x), (float) a0.y, (float) (a0.z - sd.z)).setUv(0, 0.5f).setColor(r, gg, bb, aa).setLight(ClientVfx.FULL_LIGHT);
        g.addVertex(m, (float) (a0.x + sd.x), (float) a0.y, (float) (a0.z + sd.z)).setUv(1, 0.5f).setColor(r, gg, bb, aa).setLight(ClientVfx.FULL_LIGHT);
        g.addVertex(m, (float) (b0.x + sd.x), (float) b0.y, (float) (b0.z + sd.z)).setUv(1, 0.5f).setColor(r, gg, bb, aa).setLight(ClientVfx.FULL_LIGHT);
        g.addVertex(m, (float) (b0.x - sd.x), (float) b0.y, (float) (b0.z - sd.z)).setUv(0, 0.5f).setColor(r, gg, bb, aa).setLight(ClientVfx.FULL_LIGHT);
    }

    private static final int LIME = 0x9CFF2C, LIME_D = 0x2E8A10, LIME_W = 0xEFFFD0;

    // DPB mod 1.0.48: LITTLE SUPPORT con el aura verde lima de "especial recursos" (abajo a la izquierda del centro): circulo de
    // runas en el suelo que gira (orb_runes, dos capas en sentidos contrarios), borde doble, anillos de energia que suben en
    // espiral alrededor de la zona y motas; se va llenando en 5 s y al curar los anillos salen disparados hacia arriba con un
    // destello / ejecutor: cliente (onRender) / forzar: /dpbhook chest support
    private static void support(VertexConsumer g, Matrix4f m, Vector3f l, Vector3f u, One f, Vec3 cp, float t) {
        float T = f.life - BURST, r = f.size, in = Math.min(1, t / 8f);
        Vec3 c = f.a.subtract(cp);
        float x = (float) c.x, y = (float) c.y + 0.07f, z = (float) c.z;
        boolean heal = t >= T;
        float q = heal ? 1 : t / T, hq = heal ? (t - T) / BURST : 0, out = 1 - sm(hq), pulse = 0.85f + 0.15f * Mth.sin(t * 0.5f);
        float al = in * out;
        // suelo: runas que giran, brillo de fondo y borde doble
        VertexConsumer ru = VfxBuffers.get().getBuffer(ClientVfx.spriteType("orb_runes", false, true));
        flatDisc(ru, m, x, y + 0.01f, z, r * 1.05f, t * 0.02f, LIME, 0.9f * al * pulse);
        flatDisc(ru, m, x, y + 0.02f, z, r * 0.62f, -t * 0.035f, LIME_W, 0.6f * al);
        flatDisc(g, m, x, y, z, r * 1.25f, 0, LIME_D, 0.45f * al);
        Intro.annulus(g, m, x, y + 0.03f, z, r, 0.25f, 64, LIME, 0.9f * al * pulse);
        Intro.annulus(g, m, x, y + 0.03f, z, r * 0.92f, 0.08f, 64, LIME_W, 0.8f * al);
        Intro.annulus(g, m, x, y + 0.03f, z, r * q * 0.9f, 0.14f, 48, LIME_W, 0.6f * al * (heal ? 0 : 1));   // carga
        // anillos en espiral que suben (3 helices) y bandas horizontales
        float H = 2.6f + 1.2f * q + 8 * sm(hq);
        for (int k = 0; k < 3; k++) {
            float rr = r * (0.82f - 0.12f * k), ph = k * Mth.TWO_PI / 3 + t * (0.09f + 0.02f * k);
            Vec3 prev = null;
            int n = 54;
            for (int j2 = 0; j2 <= n; j2++) {
                float s2 = j2 / (float) n, an = ph + s2 * Mth.TWO_PI * 1.6f, hh = s2 * H;
                Vec3 pnt = new Vec3(x + Mth.cos(an) * rr * (1 - 0.15f * s2), y + 0.2f + hh, z + Mth.sin(an) * rr * (1 - 0.15f * s2));
                if (prev != null) {
                    float env = Mth.sin(s2 * Mth.PI) * al * q;
                    Intro.ribbon(g, m, prev, pnt, 0.55f, LIME, 0.35f * env);
                    Intro.ribbon(g, m, prev, pnt, 0.14f, LIME_W, 0.85f * env);
                }
                prev = pnt;
            }
        }
        for (int k = 0; k < 2; k++) {
            float hq2 = (t * 0.02f + k * 0.5f) % 1f, ringA = Mth.sin(hq2 * Mth.PI) * al * q;
            Intro.annulus(g, m, x, y + 0.3f + hq2 * H, z, r * (0.95f - 0.2f * hq2), 0.12f, 48, LIME, 0.7f * ringA);
        }
        // motas que suben
        for (int i2 = 0; i2 < 18; i2++) {
            float qq = (rnd(f.seed, i2) + t * (0.01f + 0.01f * rnd(f.seed, 40 + i2))) % 1f, an = rnd(f.seed, 80 + i2) * Mth.TWO_PI, rr = r * (0.2f + 0.75f * rnd(f.seed, 120 + i2));
            Vec3 pnt = new Vec3(x + Mth.cos(an) * rr, y + qq * H, z + Mth.sin(an) * rr);
            new Intro.Plane(g, m, pnt, l, u).sprite(0, 0, 0.3f, 0, 1, i2 % 3 == 0 ? LIME_W : LIME, 0.9f * Mth.sin(qq * Mth.PI) * al);
        }
        if (heal) {                                        // destello al curar
            float fl = 1 - sm(hq * 1.5f);
            new Intro.Plane(g, m, new Vec3(x, y + 1.5f, z), l, u).sprite(0, 0, r * 2.6f * (0.6f + 0.4f * hq), 0, 1, LIME, 0.5f * fl);
            Intro.annulus(g, m, x, y + 0.05f, z, r * (1 + 0.6f * sm(hq)), 0.5f * fl + 0.05f, 56, LIME_W, 0.8f * fl);
        }
    }

    /** DPB mod 1.0.48: cuadro plano en el suelo (centro x,y,z, medio lado hr, giro rot) con la textura del buffer. */
    private static void flatDisc(VertexConsumer vc, Matrix4f m, float x, float y, float z, float hr, float rot, int c, float a) {
        if (a <= 0.01f) return;
        int r = c >> 16 & 255, gg = c >> 8 & 255, b = c & 255, al = (int) (Mth.clamp(a, 0, 1) * 255);
        float cs = Mth.cos(rot) * hr, sn = Mth.sin(rot) * hr;
        vc.addVertex(m, x - cs + sn, y, z - sn - cs).setUv(0, 0).setColor(r, gg, b, al).setLight(ClientVfx.FULL_LIGHT);
        vc.addVertex(m, x + cs + sn, y, z + sn - cs).setUv(1, 0).setColor(r, gg, b, al).setLight(ClientVfx.FULL_LIGHT);
        vc.addVertex(m, x + cs - sn, y, z + sn + cs).setUv(1, 1).setColor(r, gg, b, al).setLight(ClientVfx.FULL_LIGHT);
        vc.addVertex(m, x - cs - sn, y, z - sn + cs).setUv(0, 1).setColor(r, gg, b, al).setLight(ClientVfx.FULL_LIGHT);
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
