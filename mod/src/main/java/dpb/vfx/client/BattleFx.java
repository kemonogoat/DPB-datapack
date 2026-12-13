package dpb.vfx.client;

import com.mojang.blaze3d.vertex.VertexConsumer;
import dpb.vfx.Fx;
import dpb.vfx.VfxPayload;
import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.util.Mth;
import net.minecraft.world.entity.Entity;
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
 * DPB mod 1.0.15: efectos de combate sin particulas vanilla (VfxPayload.BATTLEFX, count = efecto). Se dibujan con la edad, sin
 * estado por chispa.
 *   FLARE: llamarada de una grieta: a = salida, b = llegada, size = alto, life = ticks de viaje (0 = vertical).
 * DPB mod 1.0.16: el resto de efectos estan descritos en dpb.vfx.Fx.
 */
final class BattleFx {
    private static final class One { int kind, ent, color, age, life, seed, miss; boolean seen; Vec3 a, b, pa; float size, go; Vec3[] pools; }   // DPB mod 1.0.47: pools = charcos de Dragon Blood

    private static final List<One> LIST = new ArrayList<>();
    /** tramos de linea del suelo por bloque: repetirlos solo los renueva */
    private static final Map<Long, One> SEGS = new HashMap<>();
    private static int seeds;

    private BattleFx() {}

    static void init() {
        ClientHub.tick(BattleFx::onTick);
        ClientHub.render(BattleFx::onRender);
    }

    static void add(VfxPayload p) {
        int kind = p.count();
        if (kind >= Fx.ITEM) { ChestFx.add(p); return; }    // DPB mod 1.0.45: ataques nuevos del cofre (RANDOM RAIN, TORNADO HOLD, BUMERANXE, LITTLE SUPPORT)
        if (kind >= Fx.SEAL) { AttackFx.add(p); return; }   // DPB mod 1.0.23: efectos de ataques (AttackFx)
        if (kind >= Fx.SUMMON) { ChestFx.add(p); return; }   // DPB mod 1.0.20: efectos del cofre de ender (ChestFx)
        One f = new One();
        f.kind = kind; f.ent = p.ent(); f.color = p.color(); f.size = p.size(); f.seed = ++seeds * 131;
        f.a = f.pa = new Vec3(p.x(), p.y(), p.z()); f.b = new Vec3(p.x2(), p.y2(), p.z2());
        f.go = p.life();
        f.life = kind == Fx.FLARE ? (f.go > 0 ? (int) f.go + (f.ent == 1 ? 24 : PUDDLE) : 56) : Math.max(1, p.life());   // DPB mod 1.0.45: el arco deja un charco; 1.0.47: ent 1 = llamarada del final (sin charco)
        if (kind == Fx.FLARE) f.pools = pools(f);
        if (kind == Fx.SEG) {
            long k = net.minecraft.core.BlockPos.asLong(Mth.floor(p.x()), Mth.floor(p.y()), Mth.floor(p.z()));
            One o = SEGS.get(k);
            if (o != null) { o.life = o.age + f.life; o.a = f.a; o.b = f.b; o.color = f.color; }
            else if (SEGS.size() < 900) SEGS.put(k, f);
            return;
        }
        if (LIST.size() > 400) return;
        if (kind == Fx.ATOM) dpb.vfx.Atoms.IDS.add(f.ent);
        LIST.add(f);
    }

    /** Fuego morado suelto que crea otro efecto del cliente (discos y ruedas). */
    static void flame(Vec3 at, Vec3 drift, float size, int life, int color) {
        if (LIST.size() > 360) return;
        One f = new One();
        f.kind = Fx.FLAME; f.color = color; f.size = size; f.seed = ++seeds * 131;
        f.a = f.pa = at; f.b = drift; f.go = f.life = life;
        LIST.add(f);
    }

    static float sm(float x) { return Intro.sm(x); }
    static float rnd(int a, int b) { return (Intro.hash(a, b) >>> 8 & 0xFFFF) / 65535f; }

    private static void onTick(ClientTickEvent.Post e) {
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) { LIST.clear(); SEGS.clear(); dpb.vfx.Atoms.IDS.clear(); return; }
        if (LIST.isEmpty() && SEGS.isEmpty() || mc.isPaused()) return;
        SEGS.values().removeIf(f -> ++f.age >= f.life);
        LIST.removeIf(f -> {
            boolean end = ++f.age >= f.life;
            if (!end && f.kind == Fx.FLARE) flareTick(f);
            if (!end && Fx.follows(f.kind)) {   // el paquete puede llegar antes que la entidad: se esperan 20 ticks
                boolean here = mc.level.getEntity(f.ent) != null;
                if (here) { f.seen = true; f.miss = 0; }
                end = !here && (f.seen || ++f.miss > 20);
            }
            if (end && f.kind == Fx.ATOM) dpb.vfx.Atoms.IDS.remove((Integer) f.ent);
            return end;
        });
    }

    private static void onRender(RenderLevelStageEvent e) {
        if (LIST.isEmpty() && SEGS.isEmpty() || e.getStage() != RenderLevelStageEvent.Stage.AFTER_PARTICLES) return;
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) return;
        MultiBufferSource.BufferSource bs = VfxBuffers.get();
        Matrix4f m = e.getPoseStack().last().pose();
        Vec3 cp = e.getCamera().getPosition();
        Vector3f l = e.getCamera().getLeftVector(), u = e.getCamera().getUpVector();
        float pt = e.getPartialTick().getGameTimeDeltaPartialTick(false);
        VertexConsumer g = bs.getBuffer(ClientVfx.spriteType("glow", false, true)), px = bs.getBuffer(ClientVfx.spriteType("px", false, false));
        for (One f : SEGS.values()) seg(g, px, m, f, f.a.subtract(cp), f.b.subtract(cp), f.age + pt);
        for (One f : LIST) {
            float t = f.age + pt;
            Vec3 a = f.a.subtract(cp), b = f.b.subtract(cp);
            Entity en = Fx.follows(f.kind) ? mc.level.getEntity(f.ent) : null;
            if (en != null) a = en.getPosition(pt).subtract(cp);
            else if (Fx.follows(f.kind)) continue;
            switch (f.kind) {
                case Fx.FLARE -> flare(bs, m, l, u, f, a, b, t);
                case Fx.WAVE -> wave(g, px, m, l, u, f, a, t);
                case Fx.SONIC -> sonic(g, px, m, l, u, f, a.add(0, en.getBbHeight() * 0.35, 0), t);
                case Fx.ATOM -> atom(g, px, m, l, u, f, a.add(0, en.getBbHeight() * 0.5, 0), en.getDeltaMovement(), t);
                case Fx.CHARGE -> charge(g, px, m, l, u, f, a, t, f.life, f.size);
                case Fx.FLAME -> flames(g, px, m, l, u, f, a, t);
                case Fx.MINE -> mine(g, px, m, l, u, f, a.add(0, en.getBbHeight() * 0.5, 0), f.b.y - cp.y, t);
                case Fx.MARK -> mark(g, px, m, l, u, f, a, t);
                case Fx.SLAM -> slam(g, px, m, l, u, f, a, t);
                case Fx.SCULKMARK -> sculkMark(g, px, m, l, u, f, a, t);
                case Fx.SCULKBEAM -> sculkBeam(g, px, m, l, u, f, a, t);
                case Fx.PRISON -> prison(g, px, m, l, u, f, a, f.size > 1.5f ? t + CUT : t / 1.15f);   // DPB mod 1.0.43: con llaves, 15 % mas lenta (pk_seq x1,15) / ejecutor: cliente / forzar: function dke:force/free_dragon
                default -> { }
            }
        }
        VfxBuffers.flush();
    }

    // ============================================================================================ 1.0.16: piezas comunes

    /** Dos ejes unitarios perpendiculares a n. */
    private static Vector3f[] axes(Vec3 n) {
        Vec3 d = n.lengthSqr() < 1e-6 ? new Vec3(0, 1, 0) : n.normalize();
        Vec3 e1 = d.cross(Math.abs(d.y) > 0.9 ? new Vec3(1, 0, 0) : new Vec3(0, 1, 0)).normalize();
        return new Vector3f[]{e1.toVector3f(), d.cross(e1).toVector3f()};
    }

    /** Anillo plano (banda de ancho w) en el plano p. */
    private static void band(Intro.Plane p, float r, float w, int seg, int c, float a) {
        int al = (int) (Mth.clamp(a, 0f, 1f) * 255);
        if (al <= 0 || r <= 0) return;
        float r0 = Math.max(0, r - w * 0.5f), r1 = r + w * 0.5f;
        for (int i = 0; i < seg; i++) {
            float a0 = i * Mth.TWO_PI / seg, a1 = (i + 1) * Mth.TWO_PI / seg;
            float c0 = Mth.cos(a0), s0 = Mth.sin(a0), c1 = Mth.cos(a1), s1 = Mth.sin(a1);
            p.v(c0 * r0, s0 * r0, 0.5f, 0, c, al); p.v(c1 * r0, s1 * r0, 0.5f, 0, c, al);
            p.v(c1 * r1, s1 * r1, 0.5f, 1, c, al); p.v(c0 * r1, s0 * r1, 0.5f, 1, c, al);
        }
    }

    private static Vec3 on(Vec3 o, Vector3f[] ax, double x, double y) {
        return o.add(ax[0].x * x + ax[1].x * y, ax[0].y * x + ax[1].y * y, ax[0].z * x + ax[1].z * y);
    }

    private static void spark(VertexConsumer px, VertexConsumer g, Matrix4f m, Vector3f l, Vector3f u, Vec3 p, float s, int c, float al) {
        new Intro.Plane(g, m, p, l, u).sprite(0, 0, s * 3.6f, 0, 1, c, 0.28f * al);
        new Intro.Plane(px, m, p, l, u).sprite(0, 0, s, 0, 1, c, al);
    }

    private static int lit(int c, float k) { return IntroFx.mix(c, 0xFFFFFF, k); }

    // ============================================================================================ 1.0.16: ondas de VIRTUE

    /** Tres anillos paralelos al plano del ojo que se abren 1 bloque por tick (el dano lo lleva dpb.ai.dragon.PlaneWave). */
    private static void wave(VertexConsumer g, VertexConsumer px, Matrix4f m, Vector3f l, Vector3f u, One f, Vec3 a, float t) {
        Vector3f[] ax = axes(f.b);
        Vec3 n = f.b.normalize();
        float fade = Math.min(1, t / 3f) * (1 - sm((t - f.life * 0.75f) / (f.life * 0.25f)));
        for (int k = -1; k <= 1; k++) {
            float r = t - Math.abs(k) * 3.5f;
            if (r <= 0) continue;
            float al = fade * (k == 0 ? 1f : 0.45f);
            int seg = (int) Mth.clamp(24 + r * 1.1f, 24, 110);
            Vec3 o = a.add(n.scale(k * 2.2));
            Intro.Plane gp = new Intro.Plane(g, m, o, ax[0], ax[1]);
            band(gp, r - 1.6f, 5.5f, seg, f.color, 0.34f * al);
            band(gp, r, 1.5f, seg, f.color, 0.9f * al);
            band(gp, r, 0.5f, seg, 0xFFFFFF, 0.9f * al);
            if (k == 0) for (int e = 1; e <= 3; e++) band(gp, r - e * 3.2f, 0.8f, seg, lit(f.color, 0.25f), 0.4f * al / e);
        }
        int n2 = (int) Math.min(90, 20 + t);
        for (int i = 0; i < n2; i++) {
            int id = f.seed + i;
            float an = rnd(id, 1) * Mth.TWO_PI, back = ((t * (0.5f + rnd(id, 2)) + rnd(id, 3) * 9) % 9f), r = t - back;
            if (r <= 0) continue;
            Vec3 p = on(a, ax, Mth.cos(an) * r, Mth.sin(an) * r).add(n.scale((rnd(id, 4) - 0.5) * back * 0.5));
            spark(px, g, m, l, u, p, 0.22f + 0.3f * rnd(id, 5), i % 3 == 0 ? 0xFFFFFF : f.color, fade * (1 - back / 9f));
        }
    }

    // ============================================================================================ 1.0.16: barrera del sonido

    /** Disco de choque delante de la entidad, perpendicular a su direccion, y cono de anillos que se quedan atras. */
    private static void sonic(VertexConsumer g, VertexConsumer px, Matrix4f m, Vector3f l, Vector3f u, One f, Vec3 a, float t) {
        Vector3f[] ax = axes(f.b);
        Vec3 d = f.b.normalize();
        float al = sm(t / 3f) * (1 - sm((t - f.life + 7) / 7f)), s = f.size;
        Vec3 o = a.add(d.scale(s * 1.15));
        Intro.Plane disc = new Intro.Plane(g, m, o, ax[0], ax[1]);
        float beat = 1 + 0.05f * Mth.sin(t * 2.3f);
        band(disc, s * 0.5f, s, 40, f.color, 0.16f * al);
        band(disc, s * beat, s * 0.34f, 48, f.color, 0.85f * al);
        band(disc, s * beat, s * 0.1f, 48, 0xFFFFFF, al);
        // anillos del cono: nacen en el disco, se abren y quedan atras
        for (int k = 0; k < 5; k++) {
            float q = (t * 0.16f + k / 5f) % 1f;
            Intro.Plane p = new Intro.Plane(g, m, o.subtract(d.scale(q * s * 3.2)), ax[0], ax[1]);
            band(p, s * (1 + 0.75f * q), s * 0.22f * (1 - 0.5f * q), 44, lit(f.color, 0.3f), 0.6f * al * (1 - q));
        }
        // onda de arranque al romper la barrera
        if (t < 10) band(disc, s * (1 + 2.6f * sm(t / 10f)), s * 0.4f, 52, 0xFFFFFF, 0.8f * (1 - t / 10f));
        // aire que se parte: rayas que van del borde hacia atras
        for (int i = 0; i < 46; i++) {
            int id = f.seed + i;
            float q = (t * (0.07f + 0.07f * rnd(id, 1)) + rnd(id, 2)) % 1f, an = rnd(id, 3) * Mth.TWO_PI;
            float r0 = s * (0.75f + 0.45f * rnd(id, 4)), r = r0 * (1 + 0.8f * q);
            Vec3 p = on(o, ax, Mth.cos(an) * r, Mth.sin(an) * r).subtract(d.scale(q * s * 4));
            Intro.ribbon(g, m, p, p.subtract(d.scale(s * (0.5 + rnd(id, 5)))), 0.35f, i % 2 == 0 ? 0xFFFFFF : f.color, 0.75f * al * (1 - q));
        }
        Intro.Plane c = new Intro.Plane(g, m, o, l, u);
        c.sprite(0, 0, s * 2.6f, 0, 1, f.color, 0.35f * al);
    }

    // ============================================================================================ 1.0.16: atomo

    /** Nucleo de protones y neutrones, 3 orbitas con sus electrones y estela. */
    private static void atom(VertexConsumer g, VertexConsumer px, Matrix4f m, Vector3f l, Vector3f u, One f, Vec3 a, Vec3 v, float t) {
        float s = f.size * sm(t / 4f), R = 1.05f * s;
        Intro.Plane c = new Intro.Plane(g, m, a, l, u);
        c.sprite(0, 0, s * 3.4f * (1 + 0.08f * Mth.sin(t * 0.9f)), 0, 1, f.color, 0.55f);
        c.sprite(0, 0, s * 0.9f, 0, 1, 0xFFC8FF, 0.3f);
        for (int i = 0; i < 9; i++) {   // nucleo volumetrico: puntos de una esfera que gira
            double y = 1 - 2 * (i + 0.5) / 9, rr = Math.sqrt(1 - y * y), an = i * 2.39996 + t * 0.25;
            Vec3 p = a.add(Math.cos(an) * rr * 0.24 * s, y * 0.24 * s, Math.sin(an) * rr * 0.24 * s);
            new Intro.Plane(px, m, p, l, u).sprite(0, 0, 0.26f * s, 0, 1, i % 2 == 0 ? 0xFF3FA8 : lit(f.color, 0.25f), 1f);
        }
        for (int k = 0; k < 3; k++) {   // orbitas: 3 planos a 60 grados que precesan
            double w = k * Math.PI / 3 + t * 0.03;
            Vector3f[] ax = axes(new Vec3(Math.cos(w), 0.55, Math.sin(w)));
            Vec3 prev = null;
            for (int i = 0; i <= 30; i++) {
                float an = i * Mth.TWO_PI / 30;
                Vec3 p = on(a, ax, Mth.cos(an) * R, Mth.sin(an) * R);
                if (prev != null) {
                    Intro.ribbon(g, m, prev, p, 0.2f * s, f.color, 0.4f);
                    Intro.ribbon(g, m, prev, p, 0.06f * s, lit(f.color, 0.6f), 0.9f);
                }
                prev = p;
            }
            float an = t * 0.55f + k * 2.1f;
            for (int j = 0; j < 7; j++) {
                float q = an - j * 0.16f;
                Vec3 p = on(a, ax, Mth.cos(q) * R, Mth.sin(q) * R);
                spark(px, g, m, l, u, p, (0.24f - j * 0.028f) * s, j == 0 ? 0xFFFFFF : lit(f.color, 0.5f - j * 0.06f), 1 - j / 7f);
            }
        }
        for (int i = 0; i < 14; i++) {   // estela
            int id = f.seed + i;
            float q = (t * 0.12f + rnd(id, 1)) % 1f;
            Vec3 p = a.subtract(v.scale(q * 7)).add((rnd(id, 2) - 0.5) * q * s, (rnd(id, 3) - 0.5) * q * s, (rnd(id, 4) - 0.5) * q * s);
            spark(px, g, m, l, u, p, 0.2f * s * (1 - 0.6f * q), i % 3 == 0 ? 0xFFB7F2 : f.color, 0.9f * (1 - q));
        }
    }

    // ============================================================================================ 1.0.16: energia que converge

    /** Chispas y rayas que caen en espiral hacia el centro, cada vez mas y mas rapido, y un nucleo que crece. */
    private static void charge(VertexConsumer g, VertexConsumer px, Matrix4f m, Vector3f l, Vector3f u, One f, Vec3 a, float t, float life, float size) {
        float k = Mth.clamp(t / life, 0, 1), al = Math.min(1, t / 6f) * (1 - sm((t - life + 4) / 4f));
        int n = (int) (26 + 60 * k);
        for (int i = 0; i < n; i++) {
            int id = f.seed + i;
            float dur = (26 - 14 * k) * (0.7f + 0.6f * rnd(id, 1)), q = (t / dur + rnd(id, 2)) % 1f;
            float far = size * (2.2f + 1.8f * rnd(id, 3)), r = far * (1 - q * q), r2 = far * (1 - (q - 0.09f) * (q - 0.09f));
            float an = rnd(id, 4) * Mth.TWO_PI + q * 1.6f, el = (rnd(id, 5) - 0.5f) * 2.4f, ce = Mth.cos(el);
            Vec3 p = a.add(Mth.cos(an) * ce * r, Mth.sin(el) * r, Mth.sin(an) * ce * r);
            Vec3 p2 = a.add(Mth.cos(an - 0.14f) * ce * r2, Mth.sin(el) * r2, Mth.sin(an - 0.14f) * ce * r2);
            float w = al * Math.min(1, q * 5);
            int c = i % 4 == 0 ? 0xFFFFFF : i % 4 == 1 ? 0xFF7CE6 : f.color;
            Intro.ribbon(g, m, p2, p, 0.3f, c, 0.7f * w);
            new Intro.Plane(px, m, p, l, u).sprite(0, 0, 0.16f + 0.16f * rnd(id, 6), 0, 1, c, w);
        }
        Intro.Plane c = new Intro.Plane(g, m, a, l, u);
        float beat = 1 + 0.12f * Mth.sin(t * (0.5f + k));
        c.sprite(0, 0, size * (1.2f + 2.2f * k) * beat, 0, 1, f.color, 0.55f * al);
        c.sprite(0, 0, size * (0.3f + 0.9f * k) * beat, 0, 1, 0xFFFFFF, 0.6f * al * k);
        float q = (t * (0.05f + 0.06f * k)) % 1f;   // anillo que se cierra
        band(new Intro.Plane(g, m, a, l, u), size * 2.6f * (1 - q), 0.35f, 36, f.color, 0.6f * al * q);
    }

    // ============================================================================================ 1.0.16: fuego suelto

    private static void flames(VertexConsumer g, VertexConsumer px, Matrix4f m, Vector3f l, Vector3f u, One f, Vec3 a, float t) {
        int[] pal = (f.color & 255) < 80 ? FIRE2 : FIRE;   // naranja solo si el color lo es
        Vector3f up = new Vector3f(0, 1, 0);
        for (int i = 0; i < 7; i++) {
            int id = f.seed + i * 5;
            float born = i * 0.8f, lf = f.life * (0.55f + 0.4f * rnd(id, 1)) - born, q = (t - born) / lf;
            if (q <= 0 || q >= 1) continue;
            Vec3 p = a.add(f.b.scale(t - born)).add((rnd(id, 2) - 0.5) * f.size * 1.3 + Mth.sin(t * 0.4f + i) * 0.08, q * f.size * (0.9 + rnd(id, 3)), (rnd(id, 4) - 0.5) * f.size * 1.3);
            float s = f.size * (0.55f - 0.4f * q) * (0.7f + 0.6f * rnd(id, 6)), al = Math.min(1, q * 6) * Math.min(1, (1 - q) * 1.8f);
            if (i >= 5) { spark(g, g, m, l, u, p.add(0, q * f.size * 0.6, 0), 0.12f * f.size, pal[2], al); continue; }   // 2 pavesas (DPB mod 1.0.34: redondas, sin el sprite cuadrado)
            // lengua: 3 capas de brillo alargadas hacia arriba que se estrechan y tiemblan
            Intro.Plane o = new Intro.Plane(g, m, p, l, up);
            float lean = 0.25f * Mth.sin(t * 0.7f + i * 2.1f);
            o.quad(0, 0, s * 0.85f, 0, s * lean, s * 1.3f, 0, 1, fire(0.55f + 0.45f * q, pal), 0.6f * al);
            o.quad(0, -s * 0.2f, s * 0.55f, 0, s * lean, s * 0.95f, 0, 1, fire(0.35f + 0.4f * q, pal), 0.8f * al);
            o.quad(0, -s * 0.4f, s * 0.28f, 0, s * lean * 0.5f, s * 0.5f, 0, 1, fire(0.1f + 0.3f * q, pal), 0.8f * al);
        }
    }

    // ============================================================================================ 1.0.16: linea del suelo

    private static void seg(VertexConsumer g, VertexConsumer px, Matrix4f m, One f, Vec3 a, Vec3 b, float t) {
        float al = Math.min(1, t / 3f) * Math.min(1, (f.life - t) / 3f);
        if (al <= 0) return;
        Vec3 d = b.subtract(a);
        double h = Math.sqrt(d.x * d.x + d.z * d.z);
        if (h < 1e-4) return;
        Vector3f dir = new Vector3f((float) (d.x / h), 0, (float) (d.z / h)), side = new Vector3f(-dir.z, 0, dir.x);
        Intro.Plane p = new Intro.Plane(g, m, a, dir, side);
        float run = 0.5f + 0.5f * Mth.sin((float) (f.a.x * dir.x + f.a.z * dir.z) * 0.7f - t * 0.55f);   // pulso que corre por la linea
        float len = (float) h * 1.02f;
        p.line(0, 0, len, 0, 1.5f, f.color, (0.22f + 0.2f * run) * al);
        p.line(0, 0, len, 0, 0.42f, f.color, 0.8f * al);
        p.line(0, 0, len, 0, 0.14f + 0.12f * run, lit(f.color, 0.75f), al);
        int id = net.minecraft.util.Mth.floor(f.a.x) * 31 + net.minecraft.util.Mth.floor(f.a.z) * 17;
        float q = (t * 0.06f + rnd(id, 1)) % 1f;
        new Intro.Plane(px, m, a.add(0, q * 0.9, 0), dir, new Vector3f(0, 1, 0)).sprite((rnd(id, 2)) * len, 0, 0.12f, 0, 1, lit(f.color, 0.4f), al * (1 - q));
    }

    // ============================================================================================ 1.0.16: ghast mina

    /** Aura del ghast desde que aparece hasta que dispara: latidos cada vez mas seguidos y, los ultimos 40 ticks, zona en el suelo. */
    private static void mine(VertexConsumer g, VertexConsumer px, Matrix4f m, Vector3f l, Vector3f u, One f, Vec3 a, double ground, float t) {
        float k = Mth.clamp(t / f.life, 0, 1), in = sm(t / 15f);
        float ph = t / 45f + k * k * k * 20f;
        Intro.Plane c = new Intro.Plane(g, m, a, l, u);
        c.sprite(0, 0, 7.5f + 4 * k + 0.8f * Mth.sin(ph * Mth.TWO_PI), 0, 1, f.color, (0.18f + 0.35f * k) * in);
        for (int i = 0; i < 3; i++) {   // latidos: 3 anillos en planos que giran
            float q = (ph + i / 3f) % 1f;
            double w = t * 0.02 + i * 2.1;
            Vector3f[] ax = axes(new Vec3(Math.cos(w) * 0.8, 1, Math.sin(w) * 0.8));
            Intro.Plane p = new Intro.Plane(g, m, a, ax[0], ax[1]);
            band(p, 2.6f + 2.6f * sm(q), 0.55f, 40, f.color, (0.35f + 0.6f * k) * (1 - q) * in);
            band(p, 2.6f + 2.6f * sm(q), 0.16f, 40, 0xFFFFFF, (0.2f + 0.7f * k) * (1 - q) * in);
        }
        for (int i = 0; i < 22; i++) {   // pixeles en orbita
            int id = f.seed + i;
            float an = rnd(id, 1) * Mth.TWO_PI + t * (0.03f + 0.05f * k) * (i % 2 == 0 ? 1 : -1), el = (rnd(id, 2) - 0.5f) * 2.6f, r = 2.9f + 0.9f * rnd(id, 3);
            Vec3 p = a.add(Mth.cos(an) * Mth.cos(el) * r, Mth.sin(el) * r, Mth.sin(an) * Mth.cos(el) * r);
            spark(px, g, m, l, u, p, 0.16f + 0.14f * rnd(id, 4), i % 3 == 0 ? 0xFFFFFF : f.color, in * (0.5f + 0.5f * Mth.sin(t * 0.2f + i)));
        }
        float z = t - (f.life - 40);
        if (z <= 0) return;
        charge(g, px, m, l, u, f, a, z, 40, 2.6f);
        float za = sm(z / 6f), gy = (float) ground + 0.12f, q = (z * 0.06f) % 1f;
        Intro.annulus(g, m, (float) a.x, gy, (float) a.z, 8, 1.4f, 56, f.color, 0.8f * za);
        Intro.annulus(g, m, (float) a.x, gy, (float) a.z, 8, 0.4f, 56, 0xFFFFFF, 0.8f * za);
        Intro.annulus(g, m, (float) a.x, gy, (float) a.z, 4, 1f, 40, lit(f.color, 0.3f), 0.7f * za);
        Intro.annulus(g, m, (float) a.x, gy, (float) a.z, 8 * (1 - q), 1.2f, 48, f.color, 0.8f * za * q);
        Intro.ribbon(g, m, new Vec3(a.x, gy, a.z), a, 0.5f + 1.6f * z / 40f, f.color, 0.5f * za);
    }

    // ============================================================================================ 1.0.16: MEGADIVE

    /** Marca del suelo: circulo fijo, anillo que se cierra hasta el impacto y columna de luz. */
    private static void mark(VertexConsumer g, VertexConsumer px, Matrix4f m, Vector3f l, Vector3f u, One f, Vec3 a, float t) {
        float k = Mth.clamp(t / f.life, 0, 1), al = sm(t / 5f) * (1 - sm((t - f.life + 4) / 4f)), s = f.size;
        float x = (float) a.x, y = (float) a.y + 0.12f, z = (float) a.z, blink = 0.7f + 0.3f * Mth.sin(t * (0.4f + 1.1f * k));
        Intro.annulus(g, m, x, y, z, s * 0.5f, s, 56, f.color, 0.2f * al * blink);
        Intro.annulus(g, m, x, y, z, s, 1.5f, 72, f.color, 0.9f * al);
        Intro.annulus(g, m, x, y, z, s, 0.4f, 72, 0xFFFFFF, al);
        Intro.annulus(g, m, x, y, z, s * (1 - k), 1.1f, 56, 0xFFFFFF, 0.9f * al);
        for (int i = 0; i < 4; i++) {   // 4 flechas que apuntan al centro y giran
            float an = i * Mth.HALF_PI + t * 0.03f, r = s * (1.12f - 0.25f * ((t * 0.07f) % 1f));
            Vector3f in = new Vector3f(-Mth.cos(an), 0, -Mth.sin(an)), side = new Vector3f(-in.z, 0, in.x);
            new Intro.Plane(g, m, new Vec3(x - in.x * r, y, z - in.z * r), in, side).tri(0, -s * 0.12f, 0, s * 0.12f, s * 0.22f, 0, f.color, 0.9f * al);
        }
        Vec3 o = new Vec3(x, y, z);
        Intro.ribbon(g, m, o, o.add(0, 120, 0), 1.2f + 3.5f * k, f.color, (0.2f + 0.4f * k) * al * blink);
        Intro.ribbon(g, m, o, o.add(0, 120, 0), 0.3f + 0.7f * k, 0xFFFFFF, (0.3f + 0.6f * k) * al);
    }

    /** Impacto: destello, columna, anillos, cascotes y fuego morado. */
    private static void slam(VertexConsumer g, VertexConsumer px, Matrix4f m, Vector3f l, Vector3f u, One f, Vec3 a, float t) {
        float s = f.size, fl = 1 - sm(t / 14f);
        Intro.Plane c = new Intro.Plane(g, m, a.add(0, 2, 0), l, u);
        c.sprite(0, 0, s * 3.4f * (1.2f - 0.5f * fl), 0, 1, f.color, 0.95f * fl);
        c.sprite(0, 0, s * 1.8f * fl, 0, 1, 0xFFFFFF, fl);
        Intro.ribbon(g, m, a, a.add(0, s * 5 * sm(t / 6f), 0), s * 0.9f * fl, f.color, 0.8f * fl);
        Intro.ribbon(g, m, a, a.add(0, s * 4 * sm(t / 6f), 0), s * 0.3f * fl, 0xFFFFFF, fl);
        for (int k = 0; k < 3; k++) {
            float q = (t - k * 4) / 22f;
            if (q <= 0 || q >= 1) continue;
            Intro.annulus(g, m, (float) a.x, (float) a.y + 0.15f + k * 0.5f, (float) a.z, s * (0.3f + 2.6f * sm(q)), s * 0.35f * (1 - 0.6f * q), 64, k == 1 ? 0xFFFFFF : f.color, 0.9f * (1 - q));
            Vector3f[] ax = axes(new Vec3(Math.cos(k * 2.1), 1.6, Math.sin(k * 2.1)));
            band(new Intro.Plane(g, m, a.add(0, 2, 0), ax[0], ax[1]), s * (0.3f + 1.7f * sm(q)), s * 0.18f, 52, f.color, 0.6f * (1 - q));
        }
        for (int i = 0; i < 130; i++) {
            int id = f.seed + i * 3;
            float lf = f.life * (0.45f + 0.55f * rnd(id, 1));
            if (t >= lf) continue;
            float an = rnd(id, 2) * Mth.TWO_PI, v = s * (0.015f + 0.06f * rnd(id, 3)), vy = s * (0.04f + 0.085f * rnd(id, 4)), q = t / lf;
            double y = vy * t - 0.026 * t * t;
            if (y < -0.4) continue;
            ember(px, g, m, l, u, a.add(Mth.cos(an) * v * t, y, Mth.sin(an) * v * t), (0.4f + 0.4f * rnd(id, 5)) * (1 - 0.6f * q), 0.25f + q * 0.75f, Math.min(1, (1 - q) * 2));
        }
    }

    // ============================================================================================ 1.0.17: sculk vertical

    private static final int SCULK = 0x1FC8C0, SCULK_HI = 0x8CFFF4, SCULK_LO = 0x0A5560;

    /** Arco de anillo horizontal (desde "from", "sweep" radianes). */
    private static void arc(VertexConsumer vc, Matrix4f m, Vec3 a, double y, float r, float w, float from, float sweep, int c, float al) {
        Intro.Plane p = new Intro.Plane(vc, m, a.add(0, y, 0), new Vector3f(1, 0, 0), new Vector3f(0, 0, 1));
        int seg = Math.max(2, (int) (Math.abs(sweep) * 9)), k = (int) (Mth.clamp(al, 0, 1) * 255);
        if (k <= 0) return;
        for (int i = 0; i < seg; i++) {
            float a0 = from + sweep * i / seg, a1 = from + sweep * (i + 1) / seg, r0 = r - w / 2, r1 = r + w / 2;
            p.v(Mth.cos(a0) * r0, Mth.sin(a0) * r0, 0.5f, 0.5f, c, k); p.v(Mth.cos(a1) * r0, Mth.sin(a1) * r0, 0.5f, 0.5f, c, k);
            p.v(Mth.cos(a1) * r1, Mth.sin(a1) * r1, 0.5f, 0.5f, c, k); p.v(Mth.cos(a0) * r1, Mth.sin(a0) * r1, 0.5f, 0.5f, c, k);
        }
    }

    /** El circulo se traza en el suelo durante el 80 % de la vida; al cerrarse destella y sale el laser. */
    private static void sculkMark(VertexConsumer g, VertexConsumer px, Matrix4f m, Vector3f l, Vector3f u, One f, Vec3 a, float t) {
        float k = sm(t / (f.life * 0.8f)), s = f.size, al = Math.min(1, t / 2f), end = sm((t - f.life * 0.8f) / (f.life * 0.2f)), rot = rnd(f.seed, 1) * 6;
        for (int h = 0; h < 2; h++) {   // dos trazos opuestos que se encuentran
            float st = rot + h * Mth.PI;
            arc(g, m, a, 0.10, s, 1.1f, st, Mth.PI * k, SCULK, 0.35f * al);
            arc(px, m, a, 0.11, s, 0.2f, st, Mth.PI * k, lit(SCULK, end), al);
            arc(px, m, a, 0.11, s * 0.62f, 0.12f, -st, -Mth.PI * k, SCULK_HI, 0.8f * al);
            if (k < 1) spark(px, g, m, l, u, a.add(Mth.cos(st + Mth.PI * k) * s, 0.25, Mth.sin(st + Mth.PI * k) * s), 0.26f, 0xFFFFFF, 1);
        }
        for (int i = 0; i < 8; i++) {   // grietas de sculk hacia el centro
            float q = sm(k * 8 - i);
            if (q <= 0) continue;
            float an = rot + i * Mth.PI / 4, bend = (rnd(f.seed, 10 + i) - 0.5f) * 0.5f;
            Vec3 p0 = a.add(Mth.cos(an) * s * 0.95, 0.12, Mth.sin(an) * s * 0.95), p1 = a.add(Mth.cos(an + bend) * s * 0.5, 0.12, Mth.sin(an + bend) * s * 0.5);
            Intro.ribbon(px, m, p0, p0.lerp(p1, q), 0.13f, SCULK_HI, 0.85f * al);
        }
        new Intro.Plane(g, m, a.add(0, 0.14, 0), new Vector3f(1, 0, 0), new Vector3f(0, 0, 1)).sprite(0, 0, s * (0.6f + 1.8f * end), 0, 1, lit(SCULK, end), (0.25f + 0.65f * end) * al);
        for (int i = 0; i < 10; i++) {
            int id = f.seed + i * 5;
            float q = (t * 0.05f + rnd(id, 1)) % 1f, an = rnd(id, 2) * Mth.TWO_PI;
            spark(px, g, m, l, u, a.add(Mth.cos(an) * s * (1 - q), 0.2 + q * 1.6, Mth.sin(an) * s * (1 - q)), 0.13f, i % 2 == 0 ? SCULK_HI : SCULK_LO, al * (1 - q) * k);
        }
    }

    /** Laser que sale del suelo hacia arriba con ondas del warden que suben muy rapido pegadas a el. */
    private static void sculkBeam(VertexConsumer g, VertexConsumer px, Matrix4f m, Vector3f l, Vector3f u, One f, Vec3 a, float t) {
        float out = 1 - sm((t - f.life * 0.5f) / (f.life * 0.5f)), s = f.size, top = Math.min(120, t * 22), w = s * (0.55f + 0.45f * out) * (1 + 0.08f * Mth.sin(t * 2.7f));
        Vec3 hi = a.add(0, top, 0);
        Intro.ribbon(g, m, a, hi, w * 5.5f, SCULK_LO, 0.5f * out);
        Intro.ribbon(g, m, a, hi, w * 2.6f, SCULK, 0.8f * out);
        Intro.ribbon(px, m, a, hi, w * 0.95f, SCULK, out);
        Intro.ribbon(px, m, a, hi, w * 0.5f, SCULK_HI, out);
        Intro.ribbon(px, m, a, hi, w * 0.2f, 0xFFFFFF, out);
        for (int i = 0; i < 16; i++) {   // ondas del warden: tres anillos juntos que se abren al subir
            float b = t - i * 0.7f;
            if (b <= 0) continue;
            float y = b * 11, q = b / 11f;
            if (q >= 1) continue;
            float r = s * (0.9f + 2.6f * sm(q * 1.4f)), al = (1 - q) * Math.min(1, out + 0.35f);
            for (int k = 0; k < 3; k++) {
                float rr = r * (1 - 0.24f * k), yy = y - k * 0.9f;
                if (yy < 0) continue;
                arc(g, m, a, yy, rr, s * 0.8f, 0, Mth.TWO_PI, k == 1 ? SCULK_HI : SCULK, 0.5f * al);
                arc(px, m, a, yy, rr, s * 0.14f, 0, Mth.TWO_PI, k == 0 ? SCULK_HI : SCULK, 0.9f * al);
            }
        }
        for (int k = 0; k < 3; k++) {   // golpe en el suelo
            float q = (t - k * 2) / 12f;
            if (q > 0 && q < 1) arc(g, m, a, 0.15 + k * 0.1, s * (1 + 5f * sm(q)), s * 1.2f * (1 - q), 0, Mth.TWO_PI, k == 1 ? 0xFFFFFF : SCULK, 0.9f * (1 - q));
        }
        new Intro.Plane(g, m, a.add(0, 0.6, 0), l, u).sprite(0, 0, s * 5 * out, 0, 1, SCULK_HI, 0.9f * out);
        for (int i = 0; i < 46; i++) {   // trozos de sculk que arrastra hacia arriba
            int id = f.seed + i * 7;
            float b = t - rnd(id, 1) * f.life * 0.4f, lf = 8 + 10 * rnd(id, 2);
            if (b <= 0 || b >= lf) continue;
            float an = rnd(id, 3) * Mth.TWO_PI + b * 0.5f, r = s * (0.7f + 1.4f * rnd(id, 4)) * (1 + b * 0.04f);
            spark(px, g, m, l, u, a.add(Mth.cos(an) * r, b * (1.2 + 2.6 * rnd(id, 5)), Mth.sin(an) * r), 0.16f + 0.2f * rnd(id, 6), i % 3 == 0 ? SCULK_LO : i % 3 == 1 ? SCULK : SCULK_HI, 1 - b / lf);
        }
    }

    // ============================================================================================ 1.0.17: liberacion de la Chaos Prison

    private static final int CUT = 45, GOLD = 0xFF9E38, CYAN = 0x54EDFF, CAGE = 0xB04CFF;

    /**
     * Secuencia de p1s/pk_seq (mismos tiempos): 18-35 las llaves cargan, 35-45 dos tajos en X, 45 la jaula revienta y la X se apaga
     * hasta el 61. a = centro del dragon; b = hacia donde mira la X.
     */
    private static void prison(VertexConsumer g, VertexConsumer px, Matrix4f m, Vector3f l, Vector3f u, One f, Vec3 a, float t) {
        Vec3 d = new Vec3(f.b.x, 0, f.b.z).lengthSqr() < 1e-4 ? new Vec3(0, 0, 1) : new Vec3(f.b.x, 0, f.b.z).normalize(), r = new Vec3(d.z, 0, -d.x);
        Vec3 c = a.add(0, 1, 0);
        if (f.size < 1.5f) for (int k = 0; k < 2; k++) {
            int col = k == 0 ? GOLD : CYAN;
            double sd = k == 0 ? -1 : 1;
            Vec3 key = a.add(r.scale(8 * sd)).add(0, 7, 0), far = a.add(r.scale(-13 * sd)).add(0, -9, 0);
            float ch = sm((t - 14) / 20f) * (1 - sm((t - CUT) / 4f));
            if (ch > 0) {   // carga: luz que late, anillos que se cierran y energia que converge
                Intro.Plane p = new Intro.Plane(g, m, key, l, u);
                p.sprite(0, 0, 5f * ch * (1 + 0.15f * Mth.sin(t * 1.9f)), 0, 1, col, 0.8f * ch);
                p.sprite(0, 0, 2f * ch, 0, 1, 0xFFFFFF, 0.9f * ch);
                for (int i = 0; i < 3; i++) { float q = 1 - (t * 0.09f + i / 3f) % 1f; band(p, 0.6f + 5 * q, 0.5f, 40, col, 0.7f * ch * (1 - q)); }
                for (int i = 0; i < 26; i++) {
                    int id = f.seed + i * 3 + k * 997;
                    float q = (t * (0.05f + 0.05f * rnd(id, 1)) + rnd(id, 2)) % 1f, an = rnd(id, 3) * Mth.TWO_PI, el = rnd(id, 4) * 2 - 1, h = Mth.sqrt(1 - el * el), dist = 7 * (1 - q);
                    Vec3 o = new Vec3(Mth.cos(an) * h, el, Mth.sin(an) * h);
                    Intro.ribbon(g, m, key.add(o.scale(dist)), key.add(o.scale(dist * 0.82 + 0.1)), 0.3f, i % 3 == 0 ? 0xFFFFFF : col, ch * q);
                }
                Intro.ribbon(g, m, key, c, 0.35f + 0.5f * ch, col, 0.35f * ch * (0.7f + 0.3f * Mth.sin(t * 2.4f + k)));
            }
            float go = sm((t - 35 - k * 3) / 6f), fade = 1 - sm((t - CUT - 4) / 12f);
            if (go > 0 && fade > 0) slash(g, px, m, key.lerp(far, -0.35), key.lerp(far, -0.35 + 1.7 * go), d, 2.6f * (0.35f + 0.65f * fade), col, fade);
        }
        float b = t - CUT;
        if (b < 0) return;
        // rotura: fogonazo, tres anillos en planos distintos, onda en el suelo, rayos de luz y barrotes que salen girando
        float fl = 1 - sm(b / 12f);
        Intro.Plane p = new Intro.Plane(g, m, c, l, u);
        p.sprite(0, 0, 44 * (1.15f - 0.4f * fl), 0, 1, CAGE, 0.9f * fl);
        p.sprite(0, 0, 22 * fl, 0, 1, 0xFFFFFF, fl);
        for (int k = 0; k < 4; k++) {
            float q = (b - k * 2.5f) / 26f;
            if (q <= 0 || q >= 1) continue;
            Vector3f[] ax = axes(k == 3 ? new Vec3(0, 1, 0) : new Vec3(Math.cos(k * 2.1), 0.7, Math.sin(k * 2.1)));
            Intro.Plane rp = new Intro.Plane(g, m, c, ax[0], ax[1]);
            float rr = 6 + 52 * sm(q);
            band(rp, rr, 6 * (1 - 0.6f * q), 72, CAGE, 0.55f * (1 - q));
            band(rp, rr, 1.2f, 72, k == 3 ? GOLD : k == 1 ? CYAN : 0xFFFFFF, 0.95f * (1 - q));
        }
        if (b < 24) for (int i = 0; i < 22; i++) {
            int id = f.seed + i * 11;
            float an = rnd(id, 1) * Mth.TWO_PI, el = rnd(id, 2) * 2 - 1, h = Mth.sqrt(1 - el * el), q = b / (12 + 12 * rnd(id, 3));
            if (q >= 1) continue;
            Vec3 o = new Vec3(Mth.cos(an) * h, el, Mth.sin(an) * h);
            Intro.ribbon(g, m, c.add(o.scale(4 + 20 * q)), c.add(o.scale(10 + 46 * sm(q * 1.5f))), 1.6f * (1 - q), i % 3 == 0 ? GOLD : i % 3 == 1 ? CYAN : 0xFFFFFF, 0.8f * (1 - q));
        }
        for (int i = 0; i < 110; i++) {   // barrotes y esquirlas de la jaula (cubo de 10 de medio lado)
            int id = f.seed + i * 13;
            float lf = 26 + 22 * rnd(id, 1);
            if (b >= lf) continue;
            int face = i % 6;
            float x = rnd(id, 2) * 20 - 10, y = rnd(id, 3) * 20 - 10, z = face % 2 == 0 ? 10 : -10;
            Vec3 o = face < 2 ? new Vec3(z, y, x) : face < 4 ? new Vec3(x, y, z) : new Vec3(x, z, y), dir = o.normalize();
            float sp = 0.9f + 1.5f * rnd(id, 4), drag = (1 - (float) Math.pow(0.93, b)) / 0.07f;
            Vec3 at = c.add(o).add(dir.scale(sp * drag)).add(0, -0.022 * b * b, 0);
            float sz = i % 4 == 0 ? 3.2f : 1.1f + rnd(id, 5), sa = rnd(id, 6) * 6 + b * (0.15f + 0.3f * rnd(id, 7)), sb = rnd(id, 8) * 6 + b * 0.2f, al = Math.min(1, (1 - b / lf) * 2.2f);
            Vec3 ln = new Vec3(Mth.cos(sa) * Mth.cos(sb), Mth.sin(sb), Mth.sin(sa) * Mth.cos(sb)).scale(sz * 0.5);
            int bc = Duo.at(i * 0.37f, i & 1);             // DPB mod 1.0.28: barrotes de colores complementarios variados
            Intro.ribbon(g, m, at.subtract(ln), at.add(ln), 1.3f, bc, 0.5f * al);
            Intro.ribbon(px, m, at.subtract(ln), at.add(ln), i % 4 == 0 ? 0.42f : 0.28f, i % 5 == 0 ? 0xFFFFFF : lit(bc, 0.25f), al);
        }
    }

    /** Tajo: hoja ancha en el medio y afilada en las puntas, con filo blanco. */
    private static void slash(VertexConsumer g, VertexConsumer px, Matrix4f m, Vec3 p0, Vec3 p1, Vec3 n, float w, int c, float al) {
        int seg = 14;
        for (int i = 0; i < seg; i++) {
            float q0 = i / (float) seg, q1 = (i + 1f) / seg, k = Mth.sin(Mth.PI * (q0 + q1) / 2);
            Vec3 a = p0.lerp(p1, q0), b = p0.lerp(p1, q1);
            Intro.ribbon(g, m, a, b, w * 3.2f * k, c, 0.45f * al);
            Intro.ribbon(g, m, a, b, w * 1.3f * k, c, 0.95f * al);
            Intro.ribbon(px, m, a, b, w * 0.42f * k, 0xFFFFFF, al);
        }
    }

    // ============================================================================================ llamaradas de las grietas

    private static final int[] FIRE = {0xFFFFFF, 0xFFC8FF, 0xE070FF, 0xA030FF, 0x5A12B0}, FIRE2 = {0xFFFFFF, 0xFFE9A0, 0xFFA030, 0xFF5A1A, 0x8A1E08};

    /** Color de una llama segun lo quemada que esta (0 recien salida, 1 apagandose). */
    static int fire(float k) { return fire(k, FIRE); }

    static int fire(float k, int[] pal) {
        float x = Mth.clamp(k, 0f, 0.999f) * (pal.length - 1);
        int i = (int) x;
        return IntroFx.mix(pal[i], pal[i + 1], x - i);
    }

    /** Cuadrado de fuego de cara a la camara con su halo. */
    private static void ember(VertexConsumer px, VertexConsumer g, Matrix4f m, Vector3f l, Vector3f u, Vec3 p, float s, float k, float al) {
        int c = fire(k);
        new Intro.Plane(g, m, p, l, u).sprite(0, 0, s * 3.4f, 0, 1, c, 0.30f * al);
        new Intro.Plane(px, m, p, l, u).sprite(0, 0, s, 0, 1, c, al);
    }

    // DPB mod 1.0.34: llamaradas de las grietas con gotas redondas (antes cuadradas, sprite px) / ejecutor: cliente / forzar: /dpbhook island damage 6 con la raid en marcha
    static final int PUDDLE = 150;

    // DPB mod 1.0.45: lava de las llamaradas: brasas rectangulares que suben y salpicaduras en la boca; el arco, al caer, deja un
    // charco que burbujea (revientan burbujas con salpicadura) y se enfria / ejecutor: cliente (onTick) / forzar: /dpbhook island damage 6 con la raid en marcha
    private static void flareTick(One f) {
        var r = java.util.concurrent.ThreadLocalRandom.current();
        Vec3 a = f.a, b = f.b;
        if (f.go <= 0) {
            if (f.age < 30) {
                trail(a.add(r.nextGaussian() * 0.4, r.nextDouble() * f.size * 0.8, r.nextGaussian() * 0.4), f.color, 2);
                for (int i = 0; i < 3; i++) ClientVfx.ember(a.x + r.nextGaussian() * 0.6, a.y + r.nextDouble() * f.size * 0.6, a.z + r.nextGaussian() * 0.6, f.color);
                if (f.age % 6 == 0) ClientVfx.lavaSplash(a.x + r.nextGaussian() * 0.8, a.y, a.z + r.nextGaussian() * 0.8, f.color, 1.4f);
            }
            return;
        }
        if (f.age < f.go) {
            Vec3 h = arc(a, b, f.size, f.age / f.go);
            ClientVfx.ember(h.x + r.nextGaussian() * 0.4, h.y, h.z + r.nextGaussian() * 0.4, f.color);
            trail(h, f.color, f.ent == 1 ? 3 : 2);
        } else if (f.ent == 1) {
            return;
        } else if (f.age == (int) f.go) {
            ClientVfx.lavaSplash(b.x, b.y, b.z, f.color, 2f);
            for (int i = 0; i < 4; i++) ClientVfx.lavaSplash(b.x + r.nextGaussian() * 1.2, b.y, b.z + r.nextGaussian() * 1.2, f.color, 1.2f);
        } else {
            float q = (f.age - f.go) / PUDDLE;
            if (r.nextFloat() < 0.22f * (1 - q)) {
                double an = r.nextDouble() * Math.PI * 2, rr = r.nextDouble() * puddleR(f) * 0.8;
                ClientVfx.lavaSplash(b.x + Math.cos(an) * rr, b.y, b.z + Math.sin(an) * rr, f.color, 0.7f + 0.4f * (1 - q));
            }
        }
    }

    // DPB mod 1.0.47: RASTRO de las llamaradas: cuadrados de fuego (particula k 8, pixel) que se quedan atras y caen despacio y
    // un poco de humo pequeno / ejecutor: cliente (flareTick) / forzar: /dpbhook island damage 6 con la raid en marcha
    private static void trail(Vec3 h, int color, int n) {
        var r = java.util.concurrent.ThreadLocalRandom.current();
        for (int i = 0; i < n; i++) {
            var q = ClientVfx.add(8, h.x + r.nextGaussian() * 0.35, h.y + r.nextGaussian() * 0.35, h.z + r.nextGaussian() * 0.35,
                    r.nextInt(3) == 0 ? 0xFFE0FF : i % 2 == 0 ? color : Duo.mix(color, 0xFF8AE0, 0.5f), 0.07f + r.nextFloat() * 0.08f, 16 + r.nextInt(14));
            q.vx = r.nextGaussian() * 0.015; q.vz = r.nextGaussian() * 0.015; q.vy = -0.01 - r.nextDouble() * 0.02; q.drag = 0.95f;
        }
        if (r.nextInt(3) == 0) {
            var sm = ClientVfx.add(2, h.x + r.nextGaussian() * 0.3, h.y + 0.2, h.z + r.nextGaussian() * 0.3, 0x3A2A48, 0.35f + r.nextFloat() * 0.3f, 26 + r.nextInt(16));
            sm.vy = 0.04 + r.nextDouble() * 0.03; sm.drag = 0.95f;
        }
    }

    // DPB mod 1.0.47: CHARCOS DE DRAGON BLOOD (solo dibujo, no hacen dano) bajo la llamarada mientras esta activa: en la boca y,
    // en los arcos, bajo el camino (al suelo del cliente) / ejecutor: cliente (add) / forzar: /dpbhook island damage 6 con la raid en marcha
    private static Vec3[] pools(One f) {
        if (f.ent == 1) return new Vec3[0];
        var lv = Minecraft.getInstance().level;
        java.util.List<Vec3> out = new java.util.ArrayList<>();
        out.add(f.a);
        if (f.go > 0 && lv != null) for (int i = 1; i <= 3; i++) {
            Vec3 q = f.a.lerp(f.b, i / 4.0 + (rnd(f.seed, 60 + i) - 0.5) * 0.1);
            int x = Mth.floor(q.x), z = Mth.floor(q.z);
            if (!lv.hasChunk(x >> 4, z >> 4)) continue;
            int y = lv.getHeight(net.minecraft.world.level.levelgen.Heightmap.Types.MOTION_BLOCKING_NO_LEAVES, x, z);
            if (y <= lv.getMinBuildHeight() + 1) continue;     // sin suelo (vacio)
            out.add(new Vec3(q.x, y, q.z));
        }
        return out.toArray(new Vec3[0]);
    }

    private static void pools(VertexConsumer g, Matrix4f m, One f, Vec3 cp, float t) {
        float end = f.go > 0 ? f.go + 10 : 40, al = sm(t / 6f) * (1 - sm((t - end) / 14f));
        if (al <= 0.01f || f.pools == null) return;
        float beat = 0.8f + 0.2f * Mth.sin(t * 0.3f);
        for (int i = 0; i < f.pools.length; i++) {
            Vec3 q = f.pools[i].subtract(cp);
            float R = (i == 0 ? 1.1f : 0.6f + 0.35f * rnd(f.seed, 70 + i)) * (0.5f + 0.5f * sm((t - i * 4) / 10f));
            if (R <= 0.05f) continue;
            float x = (float) q.x, y = (float) q.y + 0.05f + i * 0.002f, z = (float) q.z;
            Intro.annulus(g, m, x, y, z, R * 0.45f, R, 20, 0x3A0848, 0.75f * al);
            Intro.annulus(g, m, x, y + 0.002f, z, R * 0.2f, R * 0.55f, 16, f.color, 0.55f * al * beat);
            Intro.annulus(g, m, x, y + 0.004f, z, R * 0.9f, R * 0.14f, 20, 0xFF8AE0, 0.4f * al);
        }
    }

    // DPB mod 1.0.47: LLAMA ANIMADA (flame_anim.png, 16 fotogramas) de pie (eje vertical, de cara a la camara en horizontal):
    // lenguas de fuego que ondulan como en fire.jpg / ejecutor: cliente (flare, ClientVfx.ringDraw) / forzar: llamaradas o anillo de SoF
    static void flameSprite(VertexConsumer fa, Matrix4f m, Vec3 base, Vector3f lh, float w, float h, float time, int seed, int c, float al) {
        int fr = Math.floorMod((int) (time * 0.55f) + seed * 7, 16);
        float sway = Mth.sin(time * 0.21f + seed) * w * 0.15f;
        Intro.Plane p = new Intro.Plane(fa, m, base, lh, new Vector3f(0, 1, 0));
        p.quad(sway * 0.5f, h * 0.5f, w * 0.5f, 0, sway, h * 0.5f, fr / 16f, (fr + 1) / 16f, c, al);
    }

    private static float puddleR(One f) { return 1.3f + 0.9f * rnd(f.seed, 40); }

    // DPB mod 1.0.45: charco de lava irregular (3 manchas) con borde que brilla, centro caliente que late y que se enfria a oscuro
    // / ejecutor: cliente (flare) / forzar: /dpbhook island damage 6 con la raid en marcha
    private static void puddle(VertexConsumer g, Matrix4f m, One f, Vec3 b, float t) {
        float q = Mth.clamp((t - f.go) / PUDDLE, 0, 1), in = sm((t - f.go) / 8f), al = in * (1 - sm((q - 0.6f) / 0.4f));
        if (al <= 0.01f) return;
        float R = puddleR(f) * (0.6f + 0.4f * in), beat = 0.85f + 0.15f * Mth.sin(t * 0.25f);
        int hot = Duo.mix(f.color, 0xFFE0FF, 0.45f), cold = Duo.mix(f.color, 0x1A0420, 0.5f + 0.4f * q);
        for (int i = 0; i < 3; i++) {
            float an = rnd(f.seed, 41 + i) * Mth.TWO_PI, d = i == 0 ? 0 : R * 0.55f, rr = R * (i == 0 ? 1 : 0.6f);
            float x = (float) b.x + Mth.cos(an) * d, y = (float) b.y + 0.06f + i * 0.003f, z = (float) b.z + Mth.sin(an) * d;
            Intro.annulus(g, m, x, y, z, rr * 0.5f, rr, 24, cold, 0.7f * al);
            Intro.annulus(g, m, x, y + 0.002f, z, rr * 0.3f, rr * 0.6f, 20, f.color, 0.6f * al * (1 - q) * beat);
            Intro.annulus(g, m, x, y + 0.004f, z, rr * 0.92f, rr * 0.16f, 24, hot, 0.5f * al * (1 - q));
        }
        Intro.annulus(g, m, (float) b.x, (float) b.y + 0.07f, (float) b.z, R * 0.15f, R * 0.3f, 16, 0xFFFFFF, 0.45f * al * (1 - q) * beat);
    }

    private static void flare(MultiBufferSource.BufferSource bs, Matrix4f m, Vector3f l, Vector3f u, One f, Vec3 a, Vec3 b, float t) {
        VertexConsumer g = bs.getBuffer(ClientVfx.spriteType("glow", false, true)), px = bs.getBuffer(ClientVfx.spriteType("snow_dot", false, true));
        VertexConsumer fa = bs.getBuffer(ClientVfx.spriteType("flame_anim", false, true));
        Vec3 cpos = Minecraft.getInstance().gameRenderer.getMainCamera().getPosition();
        pools(g, m, f, cpos, t);                           // DPB mod 1.0.47
        Vector3f lh = new Vector3f(l.x(), 0, l.z());
        if (lh.lengthSquared() < 1e-4f) lh.set(1, 0, 0); else lh.normalize();
        boolean up = f.go <= 0;
        // erupcion en la boca: resplandor sobre la grieta y gotas que saltan y vuelven a caer
        burst(px, g, m, l, u, f.seed, a, t, up ? 1.5f : 1f);
        if (up) {
            float emit = 30, pw = sm(t / 5f) * (1 - sm((t - emit) / 10f));
            // DPB mod 1.0.45: columna de lenguas de fuego en 3D (Flame3D) en vez de cintas y nube de brasas
            if (pw > 0.01f) {
                // DPB mod 1.0.47: lenguas animadas (flame_anim) alrededor de la columna, de abajo arriba y cada vez mas finas
                for (int i = 0; i < 7; i++) {
                    float an = rnd(f.seed, 80 + i) * Mth.TWO_PI, rr = 0.25f + 0.55f * rnd(f.seed, 90 + i), k = rnd(f.seed, 100 + i);
                    float hh = f.size * (0.45f + 0.55f * (1 - k)) * pw * (0.85f + 0.15f * Mth.sin(t * 0.4f + i));
                    Vec3 bp = a.add(Mth.cos(an) * rr, k * f.size * 0.25f * pw, Mth.sin(an) * rr);
                    flameSprite(fa, m, bp, lh, hh * 0.55f, hh, t + i * 5, f.seed + i, fire(0.25f + 0.2f * k), 0.8f * pw);
                    flameSprite(fa, m, bp, lh, hh * 0.3f, hh * 0.7f, t + i * 5 + 3, f.seed + i + 50, 0xFFFFFF, 0.55f * pw);
                }
                Flame3D.tongue(g, m, Vec3.ZERO, a, new Vec3(0, 1, 0), f.size * 0.95f * pw, 2.6f, t, f.seed, f.color, pw);
                for (int i = 0; i < 4; i++) {
                    float an = i * Mth.TWO_PI / 4 + rnd(f.seed, 20) * 3, lean = 0.3f + 0.25f * rnd(f.seed + i, 21);
                    Flame3D.tongue(g, m, Vec3.ZERO, a.add(Mth.cos(an) * 0.6, 0, Mth.sin(an) * 0.6), new Vec3(Mth.cos(an) * lean, 1, Mth.sin(an) * lean),
                            f.size * (0.4f + 0.25f * rnd(f.seed + i, 22)) * pw, 1.5f, t + i * 9, f.seed + i * 17, f.color, pw * 0.85f);
                }
            }
            return;
        }
        // arco: chorro de fuego que viaja de a a b; cada llama nace donde va la cabeza, sigue un poco y se queda flotando
        // DPB mod 1.0.45: chorro de fuego en 3D (tubo retorcido de Flame3D a lo largo del arco, de la cola a la cabeza) y charco al caer
        float head = t / f.go;
        if (head < 1.25f) {
            float h1 = Math.min(1, head), h0 = Math.max(0, head - (f.ent == 1 ? 0.75f : 0.3f)), fade = head < 1 ? 1 : 1 - (head - 1) / 0.25f;   // 1.0.47: cola larga en el final
            for (int i = 0; i < 8 && h1 > h0 + 0.01f; i++) {   // DPB mod 1.0.47: lenguas animadas que salen del chorro hacia arriba
                float s0 = h0 + (h1 - h0) * (i + 0.5f) / 8f;
                float hh = (1.2f + 1.4f * rnd(f.seed, 110 + i)) * fade * (0.6f + 0.4f * (s0 - h0) / Math.max(0.01f, h1 - h0));
                flameSprite(fa, m, arc(a, b, f.size, s0), lh, hh * 0.6f, hh, t + i * 4, f.seed + i, fire(0.2f + 0.5f * (1 - (s0 - h0) / Math.max(0.01f, h1 - h0))), 0.75f * fade);
            }
            if (h1 > h0 + 0.01f) {
                float ln = (h1 - h0) * (float) a.distanceTo(b);
                Flame3D.layers(g, m, Vec3.ZERO, s -> arc(a, b, f.size, h1 - (h1 - h0) * s)
                                .add(Mth.sin(t * 0.5f + s * 7) * 0.35 * s, Mth.cos(t * 0.45f + s * 6) * 0.3 * s, 0),
                        s -> (1.1f + 0.08f * ln * 0.1f) * Flame3D.shape(s) * (1 + 0.2f * Mth.sin(t * 0.9f + s * 11)), f.color, fade);
            }
        }
        if (head < 1) {
            Vec3 h = arc(a, b, f.size, head);
            Intro.Plane p = new Intro.Plane(g, m, h, l, u);
            p.sprite(0, 0, 4.4f, 0, 1, f.color, 0.8f);
            p.sprite(0, 0, 1.8f, 0, 1, 0xFFFFFF, 0.95f);
        } else if (f.ent == 1) {
            burst(px, g, m, l, u, f.seed + 777, b, t - f.go, 0.8f);   // DPB mod 1.0.47: llega al ojo: sin charco
        } else {
            burst(px, g, m, l, u, f.seed + 777, b, t - f.go, 1.25f);
            puddle(g, m, f, b, t);
        }
    }

    /** Punto de la parabola de a a b que sube h por encima de la linea recta. */
    private static Vec3 arc(Vec3 a, Vec3 b, float h, float k) {
        return a.lerp(b, k).add(0, 4 * h * k * (1 - k), 0);
    }

    private static void burst(VertexConsumer px, VertexConsumer g, Matrix4f m, Vector3f l, Vector3f u, int seed, Vec3 a, float t, float s) {
        if (t < 0 || t > 34) return;
        float fl = 1 - sm(t / 12f);
        Intro.annulus(g, m, (float) a.x, (float) a.y + 0.08f, (float) a.z, 0.6f + 2.6f * s * sm(t / 14f), 1.2f, 28, 0xC050FF, 0.8f * (1 - sm(t / 16f)));
        Intro.Plane p = new Intro.Plane(g, m, a.add(0, 0.5, 0), l, u);
        p.sprite(0, 0, 5.5f * s * (1.1f - 0.4f * fl), 0, 1, 0xB04CFF, 0.8f * fl);
        p.sprite(0, 0, 2.4f * s * fl, 0, 1, 0xFFFFFF, fl);
        for (int i = 0; i < 34; i++) {
            int id = seed + i * 7;
            float lf = 14 + 18 * rnd(id, 11);
            if (t >= lf) continue;
            float an = rnd(id, 12) * Mth.TWO_PI, v = (0.05f + 0.16f * rnd(id, 13)) * s, vy = (0.28f + 0.35f * rnd(id, 14)) * s, q = t / lf;
            double y = vy * t - 0.022 * t * t;
            if (y < -0.3) continue;
            ember(px, g, m, l, u, a.add(Mth.cos(an) * v * t, y, Mth.sin(an) * v * t), 0.42f * (1 - 0.6f * q), q * 0.9f, Math.min(1, (1 - q) * 2));
        }
    }
}
