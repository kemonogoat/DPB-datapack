package dpb.vfx.client;

import com.mojang.blaze3d.vertex.VertexConsumer;
import dpb.vfx.VfxPayload;
import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.client.renderer.RenderType;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.util.Mth;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.item.Items;
import net.minecraft.world.level.levelgen.Heightmap;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.client.event.ClientTickEvent;
import net.neoforged.neoforge.client.event.RenderLevelStageEvent;
import org.joml.Matrix4f;
import org.joml.Quaternionf;
import org.joml.Vector3f;

import java.util.ArrayList;
import java.util.List;
import java.util.Random;

/**
 * DPB mod 1.0.51: rayos con textura (al estilo de capturas/beams recursos.png; texturas de kit/tools/gen_beam.py) y VFX de la
 * Chaos Prison. Llegan por /dpbvfx lines (VfxPayload.LINES, count = tipo; AttackLines los pasa aqui):
 * 21 rbeam  laser 14 (rojo fino con bloom), siempre fino: los 2 laseres que giran alrededor del dragon (true_ending:boss/laser/init).
 * 22 hbeam  laser 16 (naranja ancho con vetas y circulo magico) que deja un rastro de charcos de lava morada donde choca
 *           (cpn/lz_beam, a23). DPB mod 1.0.52: antes el 11 en helice (y el 16 salia en rbeam al tocar a un jugador).
 * 23 lava   un charco de lava morada en el suelo (a = tamano, vida = ticks).
 * 24 sboom  sonic boom con la textura vanilla del warden: anillos cada bloque de p hacia el giro del ejecutor, a = largo.
 * 25 aim    mira de fijado del sonic boom del dragon (1.0.53): de p a la entidad que lo ejecuta; a = ticks hasta quedar fija.
 * 26 cbeam  rayo violeta de carga de una torre al dragon (a11: f1/rod_go).
 * 27 pbeam  rayo violeta vertical del cielo al suelo que sigue al ejecutor (rayos del dragon cargado, f1/bm_tick) y deja charcos.
 * 28 rods   anillo de 24 varas del End (objetos 3D) que brotan del suelo: a = radio, b = giro (grados) (Java PrisonAttacks.rods).
 * 29 cross  cruz de aviso en el suelo de brazos a (a17: f1/x4d_init): se ilumina desde las puntas hacia el centro.
 * 30 tnt    TNT animada que sigue al ejecutor (item_display vacio del disparo pasivo, f1/eye_fire): da vueltas, parpadea en blanco
 *           como la TNT encendida, brillo rojo, estela y humo; al desaparecer la entidad, estallido.
 * Ejecutor: cliente. Forzar: execute as @p at @s anchored eyes run dpbvfx lines rbeam ^ ^ ^1 64 0 FFFFFF 20 (y el resto igual).
 */
final class TexBeams {
    private TexBeams() {}

    static final int RBEAM = 21, HBEAM = 22, LAVA = 23, SBOOM = 24, AIM = 25, CBEAM = 26, PBEAM = 27, RODS = 28, CROSS = 29, TNT = 30;
    private static final ItemStack ROD = new ItemStack(Items.END_ROD), TNT_ITEM = new ItemStack(Items.TNT);
    private static final Random RND = new Random();

    private static final class One { int kind, key, color, age, life, upd, boomAt = -99, seed; float a, b; Vec3 p, p0, d, d0, hit; double[] gh; final java.util.ArrayDeque<Vec3> trail = new java.util.ArrayDeque<>(); boolean seen; }
    private static final class Pool { double x, y, z; float size, rot; int age, life; }
    private static final List<One> LIST = new ArrayList<>();
    private static final List<Pool> POOLS = new ArrayList<>();
    private static RenderType[] sonic;

    // DPB mod 1.0.51: se apunta al repartidor del cliente / ejecutor: cliente (Intro.init) / forzar: -
    static void init() {
        ClientHub.tick(TexBeams::onTick);
        ClientHub.render(TexBeams::onRender);
    }

    static boolean mine(int kind) { return kind >= RBEAM && kind <= TNT; }

    // DPB mod 1.0.51: alta o refresco (misma clave, tipo y b: se mueve con interpolacion y se alarga la vida) / ejecutor: cliente
    // (AttackLines.add) / forzar: /dpbvfx lines rbeam|hbeam|lava|sboom|aim|cbeam|pbeam|rods|cross ...
    static void add(VfxPayload pl) {
        int kind = pl.count();
        Vec3 p = new Vec3(pl.x(), pl.y(), pl.z()), d = new Vec3(pl.x2(), pl.y2(), pl.z2());
        Vec3 hit = parse(pl.tex());
        if (kind == LAVA) { pool(p.x, p.y, p.z, Math.max(0.5f, pl.size()), Math.max(10, pl.life())); return; }
        if (pl.ent() != 0) for (One o : LIST) if (o.kind == kind && o.key == pl.ent() && o.b == pl.size2()) {
            float k = Mth.clamp(o.age - o.upd, 0, 1);
            o.p0 = o.p0.lerp(o.p, k); o.d0 = o.d0.lerp(o.d, k); o.p = p; o.d = d; o.upd = o.age;
            o.a = pl.size(); o.color = pl.color(); o.life = o.age + Math.max(1, pl.life()); o.hit = hit;
            return;
        }
        if (LIST.size() > 300) return;
        One o = new One();
        o.kind = kind; o.key = pl.ent(); o.color = pl.color(); o.a = pl.size(); o.b = pl.size2(); o.life = Math.max(1, pl.life());
        o.p = o.p0 = p; o.d = o.d0 = d; o.hit = hit; o.seed = RND.nextInt(1 << 20);
        LIST.add(o);
        if (kind == SBOOM) sonicStart(o);
    }

    private static Vec3 parse(String s) {
        if (s == null || s.isEmpty()) return null;
        String[] v = s.trim().split(" ");
        if (v.length < 3) return null;
        try { return new Vec3(Double.parseDouble(v[0]), Double.parseDouble(v[1]), Double.parseDouble(v[2])); } catch (NumberFormatException e) { return null; }
    }

    private static int tail(int kind) { return kind == RBEAM || kind == HBEAM || kind == CBEAM || kind == PBEAM ? 4 : 0; }

    private static void onTick(ClientTickEvent.Post e) {
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) { LIST.clear(); POOLS.clear(); return; }
        if (mc.isPaused()) return;
        for (One o : LIST) {
            o.age++;
            if (o.age > o.life) continue;
            switch (o.kind) {
                case TNT -> tntTick(mc, o);
                case HBEAM -> { if (o.age % 3 == 0) poolAt(o.d, 2.4f + RND.nextFloat()); }
                case PBEAM -> { if (o.age % 3 == 0) { Vec3 g = ground(o.p); poolAt(g, 2.6f + RND.nextFloat()); } }
                case CBEAM -> {
                    if (o.age % 2 == 0) {
                        ClientVfx.P q = ClientVfx.add(8, o.d.x + rnd(1), o.d.y + rnd(1), o.d.z + rnd(1), RND.nextBoolean() ? 0xFFFFFF : 0xB06CFF, 0.1f, 10);
                        q.drag = 0.85f; q.round = true;
                    }
                }
                default -> { }
            }
        }
        LIST.removeIf(o -> o.age >= o.life + tail(o.kind));
        for (Pool q : POOLS) {
            q.age++;
            if (RND.nextFloat() < 0.12f) {   // brasas moradas que suben del charco
                ClientVfx.P s = ClientVfx.add(8, q.x + rnd(q.size * 0.4), q.y + 0.1, q.z + rnd(q.size * 0.4), RND.nextBoolean() ? 0xFF6BF0 : 0xFFFFFF, 0.07f + RND.nextFloat() * 0.06f, 14 + RND.nextInt(10));
                s.vy = 0.04 + RND.nextDouble() * 0.04; s.drag = 0.92f; s.round = true;
            }
        }
        POOLS.removeIf(q -> q.age >= q.life);
    }

    // DPB mod 1.0.51: la TNT sigue a su entidad: estela, humo y chispas rojas; si la entidad se va, estalla y se quita /
    // ejecutor: cliente / forzar: /dpb attack cp/a19 (o esperar al disparo pasivo de la Chaos Prison)
    private static void tntTick(Minecraft mc, One o) {
        var en = mc.level.getEntity(o.key);
        if (en == null) {
            if (o.seen || o.age > 40) {
                if (o.seen) {
                    ClientVfx.handle(new VfxPayload(VfxPayload.BURST, 0, o.p.x, o.p.y, o.p.z, 0, 0, 0, 0xFF3A1A, 1.6f, 0, 0, 0));
                    for (int i = 0; i < 12; i++) {
                        ClientVfx.P q = ClientVfx.add(6, o.p.x, o.p.y, o.p.z, 0x2A2222, 0.5f + RND.nextFloat() * 0.4f, 20 + RND.nextInt(12));
                        q.vx = rnd(0.2); q.vy = rnd(0.15) + 0.06; q.vz = rnd(0.2); q.drag = 0.88f;
                    }
                }
                o.life = 0; o.age = 99999;
            }
            return;
        }
        o.seen = true;
        o.life = o.age + 40;
        o.p0 = o.p; o.p = en.position(); o.upd = o.age;
        o.trail.addFirst(o.p);
        while (o.trail.size() > 12) o.trail.removeLast();
        ClientVfx.P q = ClientVfx.add(6, o.p.x + rnd(0.25), o.p.y + rnd(0.25), o.p.z + rnd(0.25), RND.nextBoolean() ? 0x3A3434 : 0x1E1A1A, 0.35f + RND.nextFloat() * 0.3f, 16 + RND.nextInt(10));
        q.vy = 0.03; q.drag = 0.9f;
        if (RND.nextFloat() < 0.6f) {
            ClientVfx.P sp = ClientVfx.add(8, o.p.x, o.p.y + 0.5, o.p.z, RND.nextBoolean() ? 0xFFD23A : 0xFF4A1A, 0.08f + RND.nextFloat() * 0.06f, 8 + RND.nextInt(6));
            sp.vx = rnd(0.12); sp.vy = 0.05 + RND.nextDouble() * 0.1; sp.vz = rnd(0.12); sp.drag = 0.9f; sp.round = true;
        }
    }

    // DPB mod 1.0.51: dibujo de la TNT (bloque 3D que da vueltas, parpadeo blanco, brillo rojo y estela) / ejecutor: cliente / forzar: lo de tntTick
    private static void tnt(MultiBufferSource bs, Matrix4f m, Vec3 cp, Vector3f l, Vector3f u, One o, float pt) {
        if (!o.seen) return;
        Vec3 c = o.p0.lerp(o.p, pt).subtract(cp);
        float t = o.age + pt;
        ItemSprite.draw(bs, m, c, new Quaternionf().rotateY(t * 0.31f).rotateX(t * 0.23f).rotateZ(t * 0.17f), 1.5f, TNT_ITEM);
        VertexConsumer gl = bs.getBuffer(ClientVfx.spriteType("glow", false, true));
        float flash = (int) (t / 4) % 2 == 0 ? 1 : 0.15f;   // como la TNT encendida: blanco cada 4 ticks
        billboard(gl, m, c, l, u, 1.6f, 0, 0xFFFFFF, 0.55f * flash);
        billboard(gl, m, c, l, u, 4.2f + 0.4f * Mth.sin(t * 0.7f), 0, 0xFF2A1A, 0.55f);
        billboard(gl, m, c, l, u, 7f, 0, 0xFF1A0A, 0.18f);
        Vec3 last = c;
        int i = 0;
        for (Vec3 q : o.trail) {
            Vec3 r = q.subtract(cp);
            float k = 1 - ++i / 13f;
            Intro.ribbon(gl, m, last, r, 1.1f * k, 0xFF3A1A, 0.5f * k);
            Intro.ribbon(gl, m, last, r, 0.3f * k, 0xFFD23A, 0.7f * k);
            last = r;
        }
    }

    private static double rnd(double s) { return (RND.nextDouble() - 0.5) * 2 * s; }

    private static Vec3 ground(Vec3 p) {
        Minecraft mc = Minecraft.getInstance();
        return new Vec3(p.x, mc.level.getHeight(Heightmap.Types.MOTION_BLOCKING, Mth.floor(p.x), Mth.floor(p.z)), p.z);
    }

    // DPB mod 1.0.51: charco de lava morada pegado al suelo bajo p (solo si hay suelo cerca) / ejecutor: cliente / forzar: dpbvfx lines lava
    static void poolAt(Vec3 p, float size) {   // DPB mod 1.0.53: tambien lo usa CpLasers
        Vec3 g = ground(p);
        if (Math.abs(g.y - p.y) > 2.5 && p.y > g.y) return;   // el rayo choco en el aire o en una pared alta: sin charco
        pool(g.x, g.y, g.z, size, 100);
    }

    private static void pool(double x, double y, double z, float size, int life) {
        if (POOLS.size() > 300) POOLS.remove(0);
        Pool q = new Pool();
        q.x = x; q.y = y + 0.03 + RND.nextFloat() * 0.02; q.z = z; q.size = size; q.rot = RND.nextFloat() * Mth.TWO_PI; q.life = life;
        POOLS.add(q);
    }

    private static void sonicStart(One o) {
        for (int i = 0; i < 3; i++) {   // DPB mod 1.0.53: 3 chispas (antes 6)
            ClientVfx.P q = ClientVfx.add(8, o.p.x, o.p.y, o.p.z, i % 2 == 0 ? 0xFFFFFF : 0x4FF0E0, 0.12f, 10);
            q.vx = rnd(0.3); q.vy = rnd(0.3); q.vz = rnd(0.3); q.drag = 0.8f; q.round = true;
        }
    }

    private static RenderType sonicType(int frame) {
        if (sonic == null) {
            sonic = new RenderType[16];
            for (int i = 0; i < 16; i++) sonic[i] = ClientVfx.textureType(ResourceLocation.fromNamespaceAndPath("minecraft", "textures/particle/sonic_boom_" + i + ".png"));
        }
        return sonic[Mth.clamp(frame, 0, 15)];
    }

    private static void onRender(RenderLevelStageEvent e) {
        if ((LIST.isEmpty() && POOLS.isEmpty()) || e.getStage() != RenderLevelStageEvent.Stage.AFTER_PARTICLES) return;
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) return;
        MultiBufferSource.BufferSource bs = VfxBuffers.get();
        Matrix4f m = e.getPoseStack().last().pose();
        Vec3 cp = e.getCamera().getPosition();
        Vector3f l = e.getCamera().getLeftVector(), u = e.getCamera().getUpVector();
        float pt = e.getPartialTick().getGameTimeDeltaPartialTick(false), time = (mc.level.getGameTime() % 100000L) + pt;

        if (!POOLS.isEmpty()) {
            VertexConsumer lv = bs.getBuffer(ClientVfx.spriteType("lava_pool", false, true));
            for (Pool q : POOLS) {
                float t = q.age + pt, f = t / q.life, al = Mth.clamp(t / 4f, 0, 1) * (f < 0.65f ? 1 : 1 - (f - 0.65f) / 0.35f);
                float s = q.size * (0.7f + 0.3f * Mth.clamp(t / 6f, 0, 1)) * (1 + 0.04f * Mth.sin(t * 0.3f + q.rot));
                flat(lv, m, q.x - cp.x, q.y - cp.y, q.z - cp.z, s, q.rot, 0xFFFFFF, al);
            }
            VertexConsumer gl = bs.getBuffer(ClientVfx.spriteType("glow", false, true));
            for (Pool q : POOLS) {
                float t = q.age + pt, f = t / q.life, al = Mth.clamp(t / 4f, 0, 1) * (1 - f) * (0.6f + 0.25f * Mth.sin(t * 0.25f + q.rot));
                flat(gl, m, q.x - cp.x, q.y + 0.02 - cp.y, q.z - cp.z, q.size * 1.6f, 0, 0xC03CFF, al * 0.45f);
            }
        }
        for (One o : LIST) {
            float k = Mth.clamp(o.age - o.upd + pt, 0, 1), t = o.age + pt;
            float fade = o.age >= o.life ? 1 - (o.age - o.life + pt) / Math.max(1, tail(o.kind)) : 1;
            if (fade <= 0) continue;
            Vec3 p = o.p0.lerp(o.p, k), d = o.d0.lerp(o.d, k);
            switch (o.kind) {
                case RBEAM -> rbeam(bs, m, cp, l, u, p, d, o, fade, time);
                case HBEAM -> goldBeam(bs, m, cp, l, u, p, d, fade * Mth.clamp(t / 3f, 0, 1), time);   // DPB mod 1.0.52
                case CBEAM -> texBeamFx(bs, m, cp, l, u, p, d, "beam_violet", 1.2f, 5f, time * 0.15f, 0xA24CFF, fade * Mth.clamp(t / 4f, 0, 1));
                case PBEAM -> {
                    Vec3 g = ground(p);
                    int tint = o.color;
                    texBeam(bs.getBuffer(ClientVfx.spriteType("beam_violet", false, true)), m, cp, g.add(0, 90, 0), g, 2.4f, 8f, time * 0.2f, Duo.mix(tint, 0xFFFFFF, 0.35f), fade);
                    Intro.ribbon(bs.getBuffer(ClientVfx.spriteType("glow", false, true)), m, g.add(0, 90, 0).subtract(cp), g.subtract(cp), 6f, tint, fade * 0.3f);
                    VertexConsumer gl = bs.getBuffer(ClientVfx.spriteType("glow", false, true));
                    flat(gl, m, g.x - cp.x, g.y + 0.06 - cp.y, g.z - cp.z, 4.5f + 0.5f * Mth.sin(time * 0.4f), 0, tint, fade * 0.7f);
                    billboard(gl, m, g.add(0, 0.5, 0).subtract(cp), l, u, 3.5f, 0, 0xFFFFFF, fade * 0.5f);
                }
                case SBOOM -> sboom(bs, m, cp, l, u, p, d, o, t);
                case AIM -> aim(bs, m, cp, l, u, p, d, o, fade, t, time);   // DPB mod 1.0.53: mira nueva
                case RODS -> rods(bs, m, cp, l, u, p, o, t);
                case CROSS -> cross(bs, m, cp, p, o, t, time);
                case TNT -> tnt(bs, m, cp, l, u, o, pt);
                default -> { }
            }
        }
        VfxBuffers.flush();
    }

    // ------------------------------------------------------------------ rayos

    // DPB mod 1.0.52: laser de TRU.E (los 2 que giran alrededor del dragon): siempre el 14, rojo fino con bloom /
    // ejecutor: cliente / forzar: la fase laser de TRU.E (/dpb attack cp/a4)
    private static void rbeam(MultiBufferSource bs, Matrix4f m, Vec3 cp, Vector3f l, Vector3f u, Vec3 a, Vec3 b, One o, float fade, float time) {
        float al = fade * Mth.clamp(o.age / 2f + 0.5f, 0, 1);
        VertexConsumer gl = bs.getBuffer(ClientVfx.spriteType("glow", false, true));
        texBeam(bs.getBuffer(ClientVfx.spriteType("beam_red", false, true)), m, cp, a, b, 0.55f, 4f, time * 0.25f, 0xFFFFFF, al);
        Intro.ribbon(gl, m, a.subtract(cp), b.subtract(cp), 2.4f, 0xFF1E2E, al * 0.4f);   // bloom
        Intro.ribbon(gl, m, a.subtract(cp), b.subtract(cp), 0.9f, 0xFF5060, al * 0.5f);
        billboard(gl, m, a.subtract(cp), l, u, 3.2f, 0, 0xFF2E40, al * 0.8f);
        billboard(gl, m, b.subtract(cp), l, u, 2.6f + 0.4f * Mth.sin(time * 1.3f), 0, 0xFF2E40, al * 0.7f);
    }

    // DPB mod 1.0.54: laser grueso dorado de "beams recursos" (cinta que late, circulo magico en la boca y en el choque); desde 1.0.54
    // lo usa CpLasers cuando un laser que gira alcanza a un jugador / ejecutor: cliente / forzar: /dpb attack cp/a7
    static void goldBeam(MultiBufferSource bs, Matrix4f m, Vec3 cp, Vector3f l, Vector3f u, Vec3 a, Vec3 b, float al, float time) { goldBeam(bs, m, cp, l, u, a, b, al, time, true); }
    // DPB mod 1.0.63: sigils = circulos magicos de los extremos (los rayos de la jaula van sin ellos) / ejecutor: cliente / forzar: /dpb attack cp/a23
    static void goldBeam(MultiBufferSource bs, Matrix4f m, Vec3 cp, Vector3f l, Vector3f u, Vec3 a, Vec3 b, float al, float time, boolean sigils) {
        VertexConsumer gl = bs.getBuffer(ClientVfx.spriteType("glow", false, true));
        texBeam(bs.getBuffer(ClientVfx.spriteType("beam_gold", false, true)), m, cp, a, b, 2.8f * (0.92f + 0.08f * Mth.sin(time * 1.7f)), 7f, time * 0.35f, 0xFFFFFF, al);
        Intro.ribbon(gl, m, a.subtract(cp), b.subtract(cp), 7f, 0xFF7A1A, al * 0.35f);
        Vec3 dn = b.subtract(a);
        if (dn.lengthSqr() < 1e-6) return;
        dn = dn.normalize();
        if (sigils) {
            VertexConsumer sg = bs.getBuffer(ClientVfx.spriteType("beam_sigil", false, true));
            sigil(sg, m, cp, a.add(dn.scale(1.5)), dn, 4.5f, time * 0.08f, al);
            sigil(sg, m, cp, b.subtract(dn.scale(0.3)), dn, 5f, -time * 0.1f, al * 0.8f);
        }
        billboard(gl, m, a.subtract(cp), l, u, 4.5f, 0, 0xFFB43D, al * 0.8f);
        billboard(gl, m, b.subtract(cp), l, u, 5.5f + Mth.sin(time * 0.9f), 0, 0xFFB43D, al * 0.8f);
        billboard(gl, m, b.subtract(cp), l, u, 2.2f, 0, 0xFFFFFF, al * 0.8f);
    }

    private static void texBeamFx(MultiBufferSource bs, Matrix4f m, Vec3 cp, Vector3f l, Vector3f u, Vec3 a, Vec3 b, String tex, float w, float tile, float scroll, int glow, float al) {
        texBeam(bs.getBuffer(ClientVfx.spriteType(tex, false, true)), m, cp, a, b, w, tile, scroll, 0xFFFFFF, al);
        VertexConsumer gl = bs.getBuffer(ClientVfx.spriteType("glow", false, true));
        Intro.ribbon(gl, m, a.subtract(cp), b.subtract(cp), w * 2.6f, glow, al * 0.3f);
        billboard(gl, m, a.subtract(cp), l, u, w * 3f, 0, glow, al * 0.8f);
        billboard(gl, m, b.subtract(cp), l, u, w * 2.6f, 0, glow, al * 0.7f);
        billboard(gl, m, b.subtract(cp), l, u, w * 1.2f, 0, 0xFFFFFF, al * 0.8f);
    }

    /**
     * DPB mod 1.0.51: cinta de cara a la camara de a a b con la textura repetida cada "tile" bloques y desplazada "scroll" tiles
     * (sin depender del modo de repeticion de la textura: un trozo por tile) / ejecutor: cliente / forzar: cualquier rayo de aqui.
     */
    static void texBeam(VertexConsumer vc, Matrix4f m, Vec3 cp, Vec3 a, Vec3 b, float w, float tile, float scroll, int col, float al) {
        Vec3 ra = a.subtract(cp), rb = b.subtract(cp), dv = rb.subtract(ra);
        double len = dv.length();
        if (len < 0.05 || al <= 0) return;
        Vec3 n = dv.cross(ra.add(rb).scale(0.5));
        if (n.lengthSqr() < 1e-8) return;
        n = n.normalize().scale(w * 0.5);
        Vec3 dn = dv.scale(1 / len);
        float off = (scroll % 1f) * tile;
        int ia = (int) Math.min(255, al * 255);
        int r = col >> 16 & 255, g = col >> 8 & 255, bl = col & 255;
        int n0 = -1, n1 = (int) Math.ceil(len / tile) + 1;
        for (int i = n0; i < n1; i++) {
            double s0 = i * tile + off, s1 = s0 + tile;
            double c0 = Math.max(0, s0), c1 = Math.min(len, s1);
            if (c1 <= c0) continue;
            float u0 = (float) ((c0 - s0) / tile), u1 = (float) ((c1 - s0) / tile);
            Vec3 p0 = ra.add(dn.scale(c0)), p1 = ra.add(dn.scale(c1));
            vc.addVertex(m, (float) (p0.x - n.x), (float) (p0.y - n.y), (float) (p0.z - n.z)).setUv(u0, 0).setColor(r, g, bl, ia).setLight(ClientVfx.FULL_LIGHT);
            vc.addVertex(m, (float) (p1.x - n.x), (float) (p1.y - n.y), (float) (p1.z - n.z)).setUv(u1, 0).setColor(r, g, bl, ia).setLight(ClientVfx.FULL_LIGHT);
            vc.addVertex(m, (float) (p1.x + n.x), (float) (p1.y + n.y), (float) (p1.z + n.z)).setUv(u1, 1).setColor(r, g, bl, ia).setLight(ClientVfx.FULL_LIGHT);
            vc.addVertex(m, (float) (p0.x + n.x), (float) (p0.y + n.y), (float) (p0.z + n.z)).setUv(u0, 1).setColor(r, g, bl, ia).setLight(ClientVfx.FULL_LIGHT);
        }
    }

    // DPB mod 1.0.51: circulo magico perpendicular al rayo (dn), girando / ejecutor: cliente / forzar: laser 16
    private static void sigil(VertexConsumer vc, Matrix4f m, Vec3 cp, Vec3 c, Vec3 dn, float s, float rot, float al) {
        Vec3 ref = Math.abs(dn.y) > 0.9 ? new Vec3(1, 0, 0) : new Vec3(0, 1, 0);
        Vec3 e1 = dn.cross(ref).normalize(), e2 = dn.cross(e1).normalize();
        float cs = Mth.cos(rot), sn = Mth.sin(rot);
        Vec3 x = e1.scale(cs).add(e2.scale(sn)).scale(s * 0.5), y = e1.scale(-sn).add(e2.scale(cs)).scale(s * 0.5);
        quad(vc, m, c.subtract(cp), x, y, 0xFFFFFF, al);
    }

    // ------------------------------------------------------------------ sonic boom, marcado, varas y cruz

    // DPB mod 1.0.51: sonic boom como el del warden (textura vanilla sonic_boom_0..15, un anillo por bloque) + nucleo cian /
    // ejecutor: cliente / forzar: execute as @p at @s anchored eyes run dpbvfx lines sboom ^ ^ ^2 40 0 2EE6FF 16
    private static void sboom(MultiBufferSource bs, Matrix4f m, Vec3 cp, Vector3f l, Vector3f u, Vec3 p, Vec3 d, One o, float t) {
        double len = Math.max(1, o.a);
        Vec3 dn = d.lengthSqr() < 1e-6 ? new Vec3(0, 0, 1) : d.normalize();
        float life = Math.max(8, o.life), f = t / life;
        int frame = (int) (f * 16);
        if (frame > 15) return;
        VertexConsumer vc = bs.getBuffer(sonicType(frame));
        for (int i = 2; i <= (int) len; i += 3) billboard(vc, m, p.add(dn.scale(i)).subtract(cp), l, u, 2.6f, 0, 0xFFFFFF, 1f);   // DPB mod 1.0.53: un anillo cada 3 bloques (antes cada bloque)
        VertexConsumer gl = bs.getBuffer(ClientVfx.spriteType("glow", false, true));
        float al = 1 - f;
        Intro.ribbon(gl, m, p.subtract(cp), p.add(dn.scale(len)).subtract(cp), 2.2f, 0x2EE6FF, al * 0.35f);
        Intro.ribbon(gl, m, p.subtract(cp), p.add(dn.scale(len)).subtract(cp), 0.5f, 0xBFFFF8, al * 0.6f);
    }

    /**
     * DPB mod 1.0.53: mira de fijado del sonic boom del dragon (rehecha). Mientras sigue al jugador (a = ticks hasta fijar: 40 en a9,
     * 60 en a10): 4 esquinas de cara a la camara que se cierran y giran hacia el pecho del jugador, anillo en el suelo que encoge y linea
     * fina a trazos del dragon al jugador. Fijada: la mira se queda cerrada, parpadea rapido en blanco/rojo y la linea pasa a continua y
     * mas gruesa. Ejecutor: cliente. Forzar: /dpb attack cp/a9 o cp/a10.
     */
    private static void aim(MultiBufferSource bs, Matrix4f m, Vec3 cp, Vector3f l, Vector3f u, Vec3 a, Vec3 b, One o, float fade, float t, float time) {
        Vec3 dv = b.subtract(a);
        double len = dv.length();
        if (len < 1) return;
        Vec3 dn = dv.scale(1 / len);
        VertexConsumer gl = bs.getBuffer(ClientVfx.spriteType("glow", false, true));
        float f = o.a <= 1 ? 1 : Mth.clamp(t / o.a, 0, 1), e = 1 - (1 - f) * (1 - f) * (1 - f);
        boolean lock = f >= 1;
        float blink = lock ? (Mth.sin(time * 2.4f) > 0 ? 1f : 0.35f) : 1f;
        int c = lock ? Duo.mix(0xFF3048, 0xFFFFFF, blink > 0.5f ? 0.45f : 0f) : o.color, hot = Duo.mix(c, 0xFFFFFF, 0.6f);
        Vec3 ch = b.add(0, 1.0, 0);   // pecho del jugador
        // linea del dragon al jugador: trazos que corren hacia el; fijada, continua
        Vec3 end = ch.subtract(dn.scale(1.2));
        double ln = end.subtract(a).length();
        if (lock) {
            Intro.ribbon(gl, m, a.subtract(cp), end.subtract(cp), 0.16f, hot, fade * 0.9f * blink);
            Intro.ribbon(gl, m, a.subtract(cp), end.subtract(cp), 0.7f, c, fade * 0.3f * blink);
        } else {
            float w = 0.05f + 0.07f * e;
            for (double s = (time * 0.9) % 2.0; s < ln; s += 2.0) {
                double s1 = Math.min(ln, s + 1.1);
                Intro.ribbon(gl, m, a.add(dn.scale(s)).subtract(cp), a.add(dn.scale(s1)).subtract(cp), w, hot, fade * (0.35f + 0.5f * e));
            }
        }
        // 4 esquinas alrededor del pecho, de cara a la camara
        Vec3 rel = ch.subtract(cp);
        float r = 3.2f - 2.2f * e, rot = (1 - e) * Mth.HALF_PI + (lock ? 0 : time * 0.02f), arm = 0.45f + 0.2f * (1 - e);
        Vec3 L = new Vec3(l.x(), l.y(), l.z()), U = new Vec3(u.x(), u.y(), u.z());
        for (int k = 0; k < 4; k++) {
            float an = rot + Mth.HALF_PI * k + Mth.PI / 4;
            Vec3 dir = L.scale(Mth.cos(an)).add(U.scale(Mth.sin(an)));
            Vec3 side = L.scale(Mth.cos(an + Mth.HALF_PI)).add(U.scale(Mth.sin(an + Mth.HALF_PI)));
            Vec3 cn = rel.add(dir.scale(r));
            Vec3 aA = cn.add(side.scale(arm)).subtract(dir.scale(arm * 0.7)), aB = cn.subtract(side.scale(arm)).subtract(dir.scale(arm * 0.7));
            Intro.ribbon(gl, m, cn, aA, 0.11f, hot, fade * blink);
            Intro.ribbon(gl, m, cn, aB, 0.11f, hot, fade * blink);
        }
        if (lock) billboard(gl, m, rel, l, u, 1.4f, 0, c, fade * 0.5f * blink);
        // anillo en el suelo que encoge con 4 marcas
        Vec3 g = ground(b).add(0, 0.08, 0);
        float rad = 2.6f - 1.5f * e;
        Vec3 prev = null;
        for (int i = 0; i <= 32; i++) {
            float an = i * Mth.TWO_PI / 32 + time * 0.04f;
            Vec3 q = g.add(Mth.cos(an) * rad, 0, Mth.sin(an) * rad);
            if (prev != null) Intro.ribbon(gl, m, prev.subtract(cp), q.subtract(cp), 0.1f, c, fade * 0.75f * blink);
            prev = q;
        }
        for (int k = 0; k < 4; k++) {
            float an = k * Mth.HALF_PI + time * 0.04f;
            Vec3 q0 = g.add(Mth.cos(an) * (rad + 0.5f), 0, Mth.sin(an) * (rad + 0.5f)), q1 = g.add(Mth.cos(an) * (rad - 0.4f), 0, Mth.sin(an) * (rad - 0.4f));
            Intro.ribbon(gl, m, q0.subtract(cp), q1.subtract(cp), 0.12f, hot, fade * 0.85f * blink);
        }
    }

    // DPB mod 1.0.51: 24 varas del End (objeto 3D, x2,4) que brotan del suelo, giran, brillan y se hunden / ejecutor: cliente /
    // forzar: /dpbhook cpx rods
    private static void rods(MultiBufferSource bs, Matrix4f m, Vec3 cp, Vector3f l, Vector3f u, Vec3 c, One o, float t) {
        Minecraft mc = Minecraft.getInstance();
        if (o.gh == null) {
            o.gh = new double[24];
            for (int i = 0; i < 24; i++) {
                double an = Math.toRadians(i * 15 + o.b);
                o.gh[i] = mc.level.getHeight(Heightmap.Types.MOTION_BLOCKING, Mth.floor(c.x + Math.cos(an) * o.a), Mth.floor(c.z + Math.sin(an) * o.a));
            }
        }
        float life = Math.max(4, o.life), up = Mth.clamp(t / 3f, 0, 1), down = Mth.clamp((life - t) / 3f, 0, 1), h = Intro.sm(Math.min(up, down));
        if (h <= 0) return;
        VertexConsumer gl = bs.getBuffer(ClientVfx.spriteType("glow", false, true));
        for (int i = 0; i < 24; i++) {
            double an = Math.toRadians(i * 15 + o.b);
            Vec3 base = new Vec3(c.x + Math.cos(an) * o.a, o.gh[i], c.z + Math.sin(an) * o.a);
            Vec3 rc = base.add(0, -1.3 + 2.5 * h, 0).subtract(cp);
            ItemSprite.draw(bs, m, rc, new Quaternionf().rotateY(t * 0.35f + i), 2.4f, ROD);
            billboard(gl, m, base.add(0, 0.4 + 1.6 * h, 0).subtract(cp), l, u, 2.2f * h, 0, 0xF2E6FF, 0.55f * h);
            flat(gl, m, base.x - cp.x, base.y + 0.05 - cp.y, base.z - cp.z, 2f * h, 0, o.color, 0.6f * h);
        }
    }

    // DPB mod 1.0.51: cruz de aviso de a17 en el suelo (brazos a): bandas rojas que laten, borde blanco y, al final, se encienden de
    // las puntas al centro (como se cierran los colmillos) / ejecutor: cliente / forzar: /dpb attack cp/a17
    private static void cross(MultiBufferSource bs, Matrix4f m, Vec3 c, Vec3 p, One o, float t, float time) {
        Minecraft mc = Minecraft.getInstance();
        int n = Math.max(1, (int) o.a);
        if (o.gh == null) {
            o.gh = new double[4 * n + 1];
            o.gh[0] = mc.level.getHeight(Heightmap.Types.MOTION_BLOCKING_NO_LEAVES, Mth.floor(p.x), Mth.floor(p.z));
            for (int dir = 0; dir < 4; dir++) for (int i = 1; i <= n; i++) {
                int dx = dir == 0 ? i : dir == 1 ? -i : 0, dz = dir == 2 ? i : dir == 3 ? -i : 0;
                o.gh[1 + dir * n + i - 1] = mc.level.getHeight(Heightmap.Types.MOTION_BLOCKING_NO_LEAVES, Mth.floor(p.x) + dx, Mth.floor(p.z) + dz);
            }
        }
        float life = Math.max(1, o.life), q = Mth.clamp(t / life, 0, 1), fade = Mth.clamp(t / 4f, 0, 1) * Mth.clamp((life + 6 - t) / 6f, 0, 1);
        float beat = 0.6f + 0.4f * Mth.sin(time * (q > 0.75f ? 1.6f : 0.6f));
        VertexConsumer gl = bs.getBuffer(ClientVfx.spriteType("glow", false, true));
        double cx = Mth.floor(p.x) + 0.5, cz = Mth.floor(p.z) + 0.5;
        int col = o.color, hot = Duo.mix(col, 0xFFFFFF, 0.55f);
        flat(gl, m, cx - c.x, o.gh[0] + 0.07 - c.y, cz - c.z, 2.4f, 0, hot, fade * beat);
        for (int dir = 0; dir < 4; dir++) for (int i = 1; i <= n; i++) {
            int dx = dir == 0 ? i : dir == 1 ? -i : 0, dz = dir == 2 ? i : dir == 3 ? -i : 0;
            double y = o.gh[1 + dir * n + i - 1] + 0.07;
            float lit = q > 0.5f ? Mth.clamp((q - 0.5f) * 2 * (n + 1) - (n - i), 0, 1) : 0;   // se encienden de fuera hacia dentro
            flat(gl, m, cx + dx - c.x, y - c.y, cz + dz - c.z, 1.25f, 0, lit > 0 ? hot : col, fade * (0.55f + 0.45f * Math.max(beat, lit)));
            if (i == n) {   // flecha en la punta, hacia el centro
                Vec3 tip = new Vec3(cx + dx * 0.8, y + 0.02, cz + dz * 0.8), side = new Vec3(dz == 0 ? 0 : 0.6, 0, dx == 0 ? 0 : 0.6);
                Vec3 back = new Vec3(cx + dx * 1.15, y + 0.02, cz + dz * 1.15);
                Intro.ribbon(gl, m, back.add(side).subtract(c), tip.subtract(c), 0.16f, 0xFFFFFF, fade * beat);
                Intro.ribbon(gl, m, back.subtract(side).subtract(c), tip.subtract(c), 0.16f, 0xFFFFFF, fade * beat);
            }
        }
        for (int s = -1; s <= 1; s += 2) {   // bordes blancos de los dos brazos
            Intro.ribbon(gl, m, new Vec3(cx - n - 0.5, o.gh[0] + 0.1, cz + s * 0.5).subtract(c), new Vec3(cx + n + 0.5, o.gh[0] + 0.1, cz + s * 0.5).subtract(c), 0.07f, 0xFFFFFF, fade * 0.7f);
            Intro.ribbon(gl, m, new Vec3(cx + s * 0.5, o.gh[0] + 0.1, cz - n - 0.5).subtract(c), new Vec3(cx + s * 0.5, o.gh[0] + 0.1, cz + n + 0.5).subtract(c), 0.07f, 0xFFFFFF, fade * 0.7f);
        }
    }

    // ------------------------------------------------------------------ cuadros

    private static void billboard(VertexConsumer vc, Matrix4f m, Vec3 c, Vector3f l, Vector3f u, float s, float rot, int col, float al) {
        float cs = Mth.cos(rot), sn = Mth.sin(rot), h = s * 0.5f;
        Vec3 x = new Vec3(l.x() * cs + u.x() * sn, l.y() * cs + u.y() * sn, l.z() * cs + u.z() * sn).scale(h);
        Vec3 y = new Vec3(-l.x() * sn + u.x() * cs, -l.y() * sn + u.y() * cs, -l.z() * sn + u.z() * cs).scale(h);
        quad(vc, m, c, x, y, col, al);
    }

    private static void flat(VertexConsumer vc, Matrix4f m, double x, double y, double z, float s, float rot, int col, float al) {
        float h = s * 0.5f, cs = Mth.cos(rot), sn = Mth.sin(rot);
        quad(vc, m, new Vec3(x, y, z), new Vec3(cs * h, 0, sn * h), new Vec3(-sn * h, 0, cs * h), col, al);
    }

    private static void quad(VertexConsumer vc, Matrix4f m, Vec3 c, Vec3 x, Vec3 y, int col, float al) {
        int a = (int) (Mth.clamp(al, 0, 1) * 255);
        if (a <= 0) return;
        int r = col >> 16 & 255, g = col >> 8 & 255, b = col & 255;
        vc.addVertex(m, (float) (c.x - x.x - y.x), (float) (c.y - x.y - y.y), (float) (c.z - x.z - y.z)).setUv(0, 1).setColor(r, g, b, a).setLight(ClientVfx.FULL_LIGHT);
        vc.addVertex(m, (float) (c.x + x.x - y.x), (float) (c.y + x.y - y.y), (float) (c.z + x.z - y.z)).setUv(1, 1).setColor(r, g, b, a).setLight(ClientVfx.FULL_LIGHT);
        vc.addVertex(m, (float) (c.x + x.x + y.x), (float) (c.y + x.y + y.y), (float) (c.z + x.z + y.z)).setUv(1, 0).setColor(r, g, b, a).setLight(ClientVfx.FULL_LIGHT);
        vc.addVertex(m, (float) (c.x - x.x + y.x), (float) (c.y - x.y + y.y), (float) (c.z - x.z + y.z)).setUv(0, 0).setColor(r, g, b, a).setLight(ClientVfx.FULL_LIGHT);
    }
}
