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

    private static final class One { int kind, color, age, life, seed; Vec3 a, b, pa; float size; java.util.ArrayDeque<Vec3> hist; }
    private static final List<One> LIST = new ArrayList<>();
    private static final Map<Integer, One> LASERS = new HashMap<>();
    /** DPB mod 1.0.45: tornado (TORNADO HOLD) y hacha (BUMERANXE), uno por clave; se renuevan cada tick. */
    private static final Map<Integer, One> SPINS = new HashMap<>();
    private static net.minecraft.world.item.ItemStack[] stacks;
    private static final net.minecraft.world.item.ItemStack AXE_ITEM = new net.minecraft.world.item.ItemStack(net.minecraft.world.item.Items.IRON_AXE);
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
        if (f.kind == Fx.ITEM) { f.size = f.life; f.life = special(f) ? grabAt(f) + GRAB : f.life + 8; }   // DPB mod 1.0.45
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
        if (mc.level == null) { LIST.clear(); LASERS.clear(); SPINS.clear(); return; }
        if (mc.isPaused()) return;
        LIST.removeIf(f -> ++f.age >= f.life);
        // DPB mod 1.0.45: tornado y hacha (se apagan en 10 ticks sin renovarse); motas del tornado y de la zona de cura
        SPINS.values().removeIf(f -> ++f.age >= f.life + 10);
        for (One f : SPINS.values()) {
            if (f.age > f.life) continue;
            if (f.kind == Fx.AXE) { f.hist.addFirst(f.a); while (f.hist.size() > 9) f.hist.removeLast(); }
            if (f.kind == Fx.TORNADO) for (int i = 0; i < 3; i++) {
                double an = Math.random() * Math.PI * 2, rr = 0.6 + Math.random() * 1.6, h = Math.random() * 2;
                var q = ClientVfx.add(3, f.a.x + Math.cos(an) * rr, f.a.y + h, f.a.z + Math.sin(an) * rr, i == 0 ? 0xB8A89A : 0xE8F6FF, 0.1f + (float) Math.random() * 0.1f, 16 + (int) (Math.random() * 10));
                q.vx = -Math.sin(an) * 0.3; q.vz = Math.cos(an) * 0.3; q.vy = 0.15 + Math.random() * 0.15; q.drag = 0.93f;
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
        if (LIST.isEmpty() && LASERS.isEmpty() && SPINS.isEmpty() || e.getStage() != RenderLevelStageEvent.Stage.AFTER_PARTICLES) return;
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

    private static final int GRAB = 16, BURST = 24;

    private static boolean special(One f) { return f.color >= ChestAttacks.RAIN_ITEMS.length - ChestAttacks.SPECIAL; }
    private static int grabAt(One f) { return Math.max(6, Math.min(14, (int) (f.size * 0.5f))); }

    private static net.minecraft.world.item.ItemStack stack(int i) {
        if (stacks == null) {
            stacks = new net.minecraft.world.item.ItemStack[ChestAttacks.RAIN_ITEMS.length];
            for (int k = 0; k < stacks.length; k++) stacks[k] = new net.minecraft.world.item.ItemStack(ChestAttacks.RAIN_ITEMS[k]);
        }
        return stacks[Mth.clamp(i, 0, stacks.length - 1)];
    }

    private static Vec3 itemAt(One f, float t) {
        float T = f.size;
        Vec3 v = f.b.subtract(f.a).scale(1.0 / T).add(0, 0.5 * ChestAttacks.G * T, 0);
        return f.a.add(v.scale(t)).add(0, -0.5 * ChestAttacks.G * t * t, 0);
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

    // DPB mod 1.0.45: TORNADO HOLD: embudo de viento que gira (vetas en arco que suben y se abren hacia arriba), anillo de polvo
    // en la base y una corriente que sube hasta el jugador atrapado (b) / ejecutor: cliente / forzar: /dpbhook chest tornado
    private static void tornado(VertexConsumer g, Matrix4f m, One f, Vec3 cp, float t, float pt) {
        float fade = f.age <= f.life ? Math.min(1, t / 6f) : Math.max(0, 1 - (f.age - f.life + pt) / 10f);
        if (fade <= 0) return;
        Vec3 c = f.pa.lerp(f.a, pt).subtract(cp);
        float H = f.size;
        int layers = 16;
        for (int i = 0; i < layers; i++) {
            float y = i / (float) (layers - 1) * H, k = y / H, rad = 0.45f + 2.3f * (float) Math.pow(k, 1.4) + 0.15f * Mth.sin(t * 0.3f + i);
            float sway = 0.35f * k * Mth.sin(t * 0.12f + k * 3);
            double cx = c.x + sway, cz = c.z + 0.35f * k * Mth.cos(t * 0.1f + k * 2.5f);
            for (int s2 = 0; s2 < 3; s2++) {               // 3 vetas por capa, en arco
                float a0 = -t * (0.55f - 0.2f * k) + s2 * Mth.TWO_PI / 3 + i * 0.5f;
                Vec3 prev = null;
                for (int j = 0; j <= 5; j++) {
                    float an = a0 + j * 0.28f;
                    Vec3 pnt = new Vec3(cx + Mth.cos(an) * rad, c.y + y + j * 0.08f, cz + Mth.sin(an) * rad);
                    if (prev != null) {
                        float w = j / 5f;
                        Intro.ribbon(g, m, prev, pnt, 0.18f + 0.25f * k, s2 == 0 ? 0xB47CFF : 0xDDF4FF, 0.42f * fade * Mth.sin(w * Mth.PI) * (0.6f + 0.4f * k));
                    }
                    prev = pnt;
                }
            }
        }
        Intro.annulus(g, m, (float) c.x, (float) c.y + 0.08f, (float) c.z, 1.6f + 0.2f * Mth.sin(t * 0.4f), 1.4f, 28, 0xC8B8A8, 0.3f * fade);
        Intro.annulus(g, m, (float) c.x, (float) c.y + 0.1f, (float) c.z, 0.9f, 0.4f, 20, 0xFFFFFF, 0.35f * fade);
        if (f.b.distanceToSqr(f.a) > 0.5) {                // corriente hasta el atrapado
            Vec3 b = f.b.subtract(cp).add(0, 0.9, 0);
            for (int j = 0; j < 8; j++) {
                float q0 = j / 8f, q1 = (j + 1) / 8f;
                Vec3 p0 = c.lerp(b, q0).add(0.4 * Mth.cos(t * 0.9f + j), 0, 0.4 * Mth.sin(t * 0.9f + j)), p1 = c.lerp(b, q1).add(0.4 * Mth.cos(t * 0.9f + j + 1), 0, 0.4 * Mth.sin(t * 0.9f + j + 1));
                Intro.ribbon(g, m, p0, p1, 0.5f, 0xDDF4FF, 0.3f * fade);
            }
        }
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
        new Intro.Plane(g, m, rel, l, u).sprite(0, 0, 2.2f, 0, 1, 0xB04CFF, 0.35f);
        float yaw = mv.horizontalDistanceSqr() > 1e-4 ? (float) Math.atan2(-mv.z, mv.x) : t * 0.05f;
        org.joml.Quaternionf rot = new org.joml.Quaternionf().rotateY(yaw).rotateZ(-t * (f.color == 1 ? 0.25f : 0.9f));
        ItemSprite.draw(bs, m, rel, rot, 1.7f, AXE_ITEM);
    }

    // DPB mod 1.0.45: LITTLE SUPPORT: circulo verde en el suelo que se va llenando en 5 s, cruces de cura que giran encima y
    // motas que suben; al curar, columna de luz y anillo que se abre / ejecutor: cliente / forzar: /dpbhook chest support
    private static void support(VertexConsumer g, Matrix4f m, Vector3f l, Vector3f u, One f, Vec3 cp, float t) {
        float T = f.life - BURST, r = f.size, in = Math.min(1, t / 8f);
        Vec3 c = f.a.subtract(cp);
        float x = (float) c.x, y = (float) c.y + 0.07f, z = (float) c.z;
        if (t < T) {
            float q = t / T, pulse = 0.85f + 0.15f * Mth.sin(t * 0.5f);
            Intro.annulus(g, m, x, y, z, r, 0.35f, 48, f.color, 0.8f * in * pulse);
            Intro.annulus(g, m, x, y, z, r, 1.2f, 48, f.color, 0.2f * in);
            Intro.annulus(g, m, x, y, z, r * q * 0.5f, r * q, 40, f.color, 0.14f * in);
            Intro.annulus(g, m, x, y + 0.01f, z, r * q, 0.18f, 40, 0xFFFFFF, 0.7f * in);
            for (int i = 0; i < 6; i++) {                  // cruces de cura
                float an = i * Mth.TWO_PI / 6 + t * 0.04f;
                Vec3 p = new Vec3(x + Mth.cos(an) * r * 0.62f, y + 0.9f + 0.25f * Mth.sin(t * 0.2f + i), z + Mth.sin(an) * r * 0.62f);
                Vec3 lv = new Vec3(l.x(), l.y(), l.z()).scale(0.4), uv = new Vec3(u.x(), u.y(), u.z()).scale(0.4);
                Intro.ribbon(g, m, p.subtract(lv), p.add(lv), 0.22f, f.color, 0.8f * in);
                Intro.ribbon(g, m, p.subtract(uv), p.add(uv), 0.22f, f.color, 0.8f * in);
                new Intro.Plane(g, m, p, l, u).sprite(0, 0, 1.2f, 0, 1, f.color, 0.25f * in);
            }
        } else {
            float q = (t - T) / BURST, out = 1 - q;
            Intro.annulus(g, m, x, y, z, r * (1 + 0.5f * sm(q)), 0.6f * out + 0.1f, 48, f.color, 0.9f * out);
            Intro.annulus(g, m, x, y, z, r * 0.5f, r, 40, f.color, 0.35f * out);
            for (int i = 0; i < 12; i++) {                 // columna de luz
                float an = i * Mth.TWO_PI / 12;
                Vec3 a0 = new Vec3(x + Mth.cos(an) * r * 0.9f, y, z + Mth.sin(an) * r * 0.9f);
                Intro.ribbon(g, m, a0, a0.add(0, 5 * sm(Math.min(1, q * 3)), 0), 0.6f, i % 2 == 0 ? f.color : 0xFFFFFF, 0.5f * out);
            }
            new Intro.Plane(g, m, new Vec3(x, y + 1.5f, z), l, u).sprite(0, 0, r * 2.4f * out, 0, 1, f.color, 0.4f * out);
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
