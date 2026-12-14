package dpb.vfx.client;

import com.mojang.blaze3d.vertex.VertexConsumer;
import dpb.vfx.VfxPayload;
import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.util.Mth;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.client.event.ClientTickEvent;
import net.neoforged.neoforge.client.event.RenderLevelStageEvent;
import org.joml.Matrix4f;
import org.joml.Vector3f;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Random;

/**
 * DPB mod 1.0.53: laseres de la Chaos Prison hechos desde cero (texturas propias cpl_* de kit/tools/gen_cplaser.py):
 * 31 orbit   (1.0.54) los laseres que giran (TRU.E a7/a13 y 34 LASER): linea roja fina cpl_line; al alcanzar a un jugador, laser grueso dorado de beams recursos (TexBeams.goldBeam) y estallido.
 *            servidor dice que cruza a un jugador (a 2, tex = punto del choque) se calienta: crece al laser grueso animado y
 *            estalla en el choque (destello, ondas y chispas); al dejar de tocarlo se enfria y vuelve a la linea.
 * 32 dlaser  el laser que dispara el dragon (cpn/lz_beam, a23): rojo grueso que sale de la boca y se alarga hasta el choque,
 *            con capas que corren en sentidos contrarios, latido, destellos en la boca y en el choque, ondas, chispas y charcos
 *            de lava morada solo donde choca (TexBeams.poolAt).
 * 33 hzray   (1.0.56) los 12 rayos de la jaula que giran alrededor del centro (tick_entities/hazards/thunder): la misma linea fina
 *            (con su color) y, al tocar a un jugador (columna de 3x3 en el servidor), el laser grueso dorado de beams recursos.
 * Clave = ejecutor + b (0/1 para los 2 de TRU.E). Ejecutor: cliente. Forzar: /dpb attack cp/a4 (orbit) y /dpb attack cp/a23 (dlaser).
 */
final class CpLasers {
    private CpLasers() {}

    static final int ORBIT = 31, DLASER = 32, HZRAY = 33;   // DPB mod 1.0.56: 33 = rayos que giran alrededor del centro (jaula)
    private static final int TAIL = 5;
    // DPB mod 1.0.57: el laser grueso de los rayos de la jaula dura al menos 4 s desde el ultimo toque
    private static final int HOLD = 80;
    private static final Random RND = new Random();

    private static final class Beam { int kind, key, age, life, upd, hold, col = 0xFFFFFF; float b, heat; boolean touch; Vec3 p, p0, d, d0, hit; }
    private static final class Shock { Vec3 c; float size; int age, life, col; }
    private static final List<Beam> LIST = new ArrayList<>();
    private static final List<Shock> SHOCKS = new ArrayList<>();
    // DPB mod 1.0.60: rayitos que saltan de golpe de la linea fina de los rayos de la jaula (puntos relativos al pie del rayo)
    private static final class Zap { Beam o; final List<Vec3> pts = new ArrayList<>(); final List<Vec3> br = new ArrayList<>(); int age, life; }
    private static final List<Zap> ZAPS = new ArrayList<>();

    // DPB mod 1.0.53: se apunta al repartidor del cliente / ejecutor: cliente (Intro.init) / forzar: -
    static void init() {
        ClientHub.tick(CpLasers::onTick);
        ClientHub.render(CpLasers::onRender);
    }

    static boolean mine(int kind) { return kind == ORBIT || kind == DLASER || kind == HZRAY; }

    // DPB mod 1.0.53: alta o refresco de un laser (misma clave, tipo y b: se mueve con interpolacion y se alarga la vida) /
    // ejecutor: cliente (AttackLines.add) / forzar: /dpbvfx lines orbit|dlaser ...
    static void add(VfxPayload pl) {
        int kind = pl.count();
        Vec3 p = new Vec3(pl.x(), pl.y(), pl.z()), d = new Vec3(pl.x2(), pl.y2(), pl.z2());
        Vec3 hit = parse(pl.tex());
        boolean touch = pl.size() > 1.5f && hit != null;
        for (Beam o : LIST) if (o.kind == kind && o.key == pl.ent() && o.b == pl.size2()) {
            float k = Mth.clamp(o.age - o.upd, 0, 1);
            o.p0 = o.p0.lerp(o.p, k); o.d0 = o.d0.lerp(o.d, k); o.p = p; o.d = d; o.upd = o.age;
            o.life = o.age + Math.max(1, pl.life()); o.touch = touch; if (hit != null) o.hit = hit;
            if (kind == HZRAY) { o.col = pl.color(); if (touch) o.hold = HOLD; }
            return;
        }
        if (LIST.size() > 64) return;
        Beam o = new Beam();
        o.kind = kind; o.key = pl.ent(); o.b = pl.size2(); o.life = Math.max(1, pl.life());
        o.p = o.p0 = p; o.d = o.d0 = d; o.hit = hit; o.touch = touch;
        if (kind == HZRAY && touch) o.hold = HOLD;
        if (kind == HZRAY) o.col = pl.color();   // DPB mod 1.0.56: la linea fina de los rayos de la jaula lleva su color
        LIST.add(o);
    }

    private static Vec3 parse(String s) {
        if (s == null || s.isBlank()) return null;
        String[] v = s.trim().split(" ");
        if (v.length < 3) return null;
        try { return new Vec3(Double.parseDouble(v[0]), Double.parseDouble(v[1]), Double.parseDouble(v[2])); } catch (NumberFormatException e) { return null; }
    }

    // DPB mod 1.0.53: un tick: calor de los orbit, chispas, ondas y charcos del dlaser donde choca / ejecutor: cliente / forzar: los ataques
    private static void onTick(ClientTickEvent.Post e) {
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) { LIST.clear(); SHOCKS.clear(); ZAPS.clear(); return; }
        if (mc.isPaused()) return;
        for (Iterator<Beam> it = LIST.iterator(); it.hasNext(); ) {
            Beam o = it.next();
            o.age++;
            if (o.age > o.life + TAIL) { it.remove(); continue; }
            if (o.age > o.life) continue;
            if (o.kind == ORBIT || o.kind == HZRAY) {
                if (o.hold > 0) o.hold--;
                o.heat = Mth.clamp(o.heat + (hot(o) ? 0.3f : -0.1f), 0, 1);
                if (o.kind == HZRAY) { cutSparks(o); if (!hot(o) && RND.nextInt(22) == 0) zap(o); }   // DPB mod 1.0.60: + rayitos   // DPB mod 1.0.58: chispas de corte en el suelo, como antes
                // DPB mod 1.0.66: los laseres que orbitan el dragon (34 LASER) dejan el aura de fuego morado de los rayos de la jaula
                // donde tocan el suelo, siguiendo su giro / ejecutor: cliente / forzar: /dpb attack cp/a34
                if (o.kind == ORBIT) ClientVfx.trailAt(-1_000_000 - o.key, o.d, 0xC060FF, 2f, 3);
                if (o.touch && o.hit != null) {
                    sparks(o.hit, 4, 0xFF4030);
                    if (o.age % 5 == 0) shock(o.hit, 5f, 0xFF3A28);
                }
            } else {
                // DPB mod 1.0.54: choque animado: chispas que saltan, brasas que suben, ondas y rastro de charcos de lava donde choca
                if (o.age % 3 == 0) TexBeams.poolAt(o.d, 2.3f + RND.nextFloat() * 1.2f);
                sparks(o.d, 5, 0xFF3048);
                for (int i = 0; i < 2; i++) {
                    ClientVfx.P q = ClientVfx.add(8, o.d.x + (RND.nextDouble() - 0.5) * 2, o.d.y + 0.2, o.d.z + (RND.nextDouble() - 0.5) * 2, i == 0 ? 0xFF5A20 : 0xC040FF, 0.14f, 20 + RND.nextInt(15));
                    q.vx = (RND.nextDouble() - 0.5) * 0.08; q.vy = 0.08 + RND.nextDouble() * 0.12; q.vz = (RND.nextDouble() - 0.5) * 0.08; q.drag = 0.94f; q.round = true;
                }
                if (o.age % 5 == 0) shock(o.d, 7f, 0xFF2840);
            }
        }
        for (Shock sh : SHOCKS) sh.age++;
        ZAPS.removeIf(z -> ++z.age > z.life || !LIST.contains(z.o));
        SHOCKS.removeIf(s -> s.age > s.life);
    }

    // DPB mod 1.0.57: laser grueso encendido: orbit mientras toca; hzray hasta 4 s despues del ultimo toque / ejecutor: cliente / forzar: los ataques
    // DPB mod 1.0.58: chispas pixeladas que saltan del corte del rayo en el suelo (hacia los lados y atras) y brasas que suben detras
    // (las del pilar de luz de 1.0.2j, en VFX) / ejecutor: cliente (onTick) / forzar: automatico en Chaos Prison
    private static void cutSparks(Beam o) {
        Vec3 p = o.p, q0 = o.p0 != null ? o.p0 : o.p;
        double dx = p.x - q0.x, dz = p.z - q0.z, d = Math.sqrt(dx * dx + dz * dz);
        boolean moving = d > 0.02;
        if (moving) { dx /= d; dz /= d; }
        for (int i = 0, n = moving ? 5 : 2; i < n; i++) {
            ClientVfx.P q = ClientVfx.add(11, p.x + dx * 0.6 + (RND.nextDouble() - 0.5) * 0.6, p.y + 0.1, p.z + dz * 0.6 + (RND.nextDouble() - 0.5) * 0.6,
                    RND.nextInt(3) == 0 ? 0xFFFFFF : RND.nextBoolean() ? 0xFFD0FF : o.col, 0.09f + RND.nextFloat() * 0.06f, 8 + RND.nextInt(10));
            double sp = 0.22 + RND.nextDouble() * 0.3, side = (RND.nextBoolean() ? 1 : -1) * (0.6 + RND.nextDouble() * 0.6), back = 0.2 + RND.nextDouble() * 0.9;
            double ox = moving ? dx : RND.nextGaussian(), oz = moving ? dz : RND.nextGaussian();
            q.vx = (-ox * back - oz * side) * sp; q.vz = (-oz * back + ox * side) * sp;
            q.vy = 0.14 + RND.nextDouble() * 0.25; q.grav = 0.05f; q.drag = 0.93f;
        }
        // DPB mod 1.0.68: con el laser grueso (color fuego) saltan ademas chispas mas grandes de ese color / ejecutor: cliente / forzar: -
        if (o.heat > 0.3f) for (int i = 0; i < 3; i++) {
            ClientVfx.P q = ClientVfx.add(11, p.x + (RND.nextDouble() - 0.5) * 0.8, p.y + 0.1, p.z + (RND.nextDouble() - 0.5) * 0.8,
                    RND.nextInt(3) == 0 ? 0xFFD080 : RND.nextBoolean() ? 0xFF7A1A : 0xFFB43D, 0.18f + RND.nextFloat() * 0.14f, 10 + RND.nextInt(12));
            double an = RND.nextDouble() * Math.PI * 2, sp = 0.2 + RND.nextDouble() * 0.35;
            q.vx = Math.cos(an) * sp - (moving ? dx * 0.2 : 0); q.vz = Math.sin(an) * sp - (moving ? dz * 0.2 : 0);
            q.vy = 0.2 + RND.nextDouble() * 0.3; q.grav = 0.05f; q.drag = 0.92f;
        }
        for (int i = 0; i < 3; i++) {
            double bx = p.x - dx * (0.5 + RND.nextDouble() * 3) + (RND.nextDouble() - 0.5) * 1.6, bz = p.z - dz * (0.5 + RND.nextDouble() * 3) + (RND.nextDouble() - 0.5) * 1.6;
            ClientVfx.P q = ClientVfx.add(0, bx, p.y + 0.2 + RND.nextDouble() * 0.6, bz, RND.nextInt(3) == 0 ? 0xFF9CF0 : RND.nextBoolean() ? 0xC060FF : 0xE070FF, 0.12f + RND.nextFloat() * 0.12f, 14 + RND.nextInt(14));
            q.vy = 0.05 + RND.nextDouble() * 0.07; q.vx = (RND.nextDouble() - 0.5) * 0.03; q.vz = (RND.nextDouble() - 0.5) * 0.03; q.drag = 0.96f;
        }
    }

    // DPB mod 1.0.68: rayo que lleva el rastro ftKey: rayo de la jaula (su clave) o laser que orbita el dragon (-1000000 - clave) /
    // ejecutor: cliente / forzar: -
    private static Beam trailBeam(int ftKey) {
        for (Beam o : LIST) if (o.age <= o.life && ((o.kind == HZRAY && o.key == ftKey) || (o.kind == ORBIT && -1_000_000 - o.key == ftKey))) return o;
        return null;
    }

    // DPB mod 1.0.68: calor del laser grueso (0 linea fina, 1 grueso color fuego) para el rastro / ejecutor: cliente (ClientVfx) / forzar: -
    static float trailHeat(int ftKey) {
        Beam o = trailBeam(ftKey);
        return o == null ? 0 : o.heat;
    }

    // DPB mod 1.0.68: pie del laser tal como se dibuja este fotograma (para que el rastro salga pegado a el, no adelantado) /
    // ejecutor: cliente (ClientVfx.fireTrailsDraw) / forzar: -
    static Vec3 trailFoot(int ftKey, float pt) {
        Beam o = trailBeam(ftKey);
        if (o == null) return null;
        float k = Mth.clamp(o.age - o.upd + pt, 0, 1);
        return o.kind == HZRAY ? o.p0.lerp(o.p, k) : o.d0.lerp(o.d, k);
    }

    // DPB mod 1.0.63: color del rayo de la jaula (para su aura de rastro); morado si no esta / ejecutor: cliente (ClientVfx.fireTrailsDraw) / forzar: -
    static int colorOf(int key) {
        for (Beam o : LIST) if (o.kind == HZRAY && o.key == key) return o.col;
        return 0xC060FF;
    }

    // DPB mod 1.0.59: pie del rayo de la jaula (para la llamarada si su entidad no esta en el cliente) / ejecutor: cliente (ClientVfx.fireTrailTick) / forzar: -
    static Vec3 groundOf(int key) {
        for (Beam o : LIST) if (o.kind == HZRAY && o.key == key && o.age <= o.life) return o.p;
        return null;
    }

    // DPB mod 1.0.60: crea un rayito en zigzag que sale de la linea fina a una altura al azar (a veces con una rama) y dura 2-4
    // ticks / ejecutor: cliente (onTick) / forzar: automatico en Chaos Prison
    private static void zap(Beam o) {
        if (ZAPS.size() > 40) return;
        double len = Math.min(60, o.d.distanceTo(o.p));
        if (len < 2) return;
        Zap z = new Zap();
        z.o = o; z.life = 2 + RND.nextInt(3);
        double y = 1 + RND.nextDouble() * (len - 1), an = RND.nextDouble() * Math.PI * 2, reach = 1.5 + RND.nextDouble() * 3;
        double dx = Math.cos(an), dz = Math.sin(an), dy = (RND.nextDouble() - 0.5) * 1.2;
        Vec3 c = new Vec3(0, y, 0);
        int n = 4 + RND.nextInt(3);
        z.pts.add(c);
        for (int i = 1; i <= n; i++) {
            double f = i / (double) n;
            Vec3 q = new Vec3(dx * reach * f, y + dy * reach * f, dz * reach * f).add((RND.nextDouble() - 0.5) * 0.8, (RND.nextDouble() - 0.5) * 0.8, (RND.nextDouble() - 0.5) * 0.8);
            z.pts.add(q);
        }
        if (RND.nextBoolean()) {   // rama
            Vec3 b0 = z.pts.get(1 + RND.nextInt(Math.max(1, n - 2)));
            z.br.add(b0);
            double ba = an + (RND.nextBoolean() ? 0.8 : -0.8);
            for (int i = 1; i <= 3; i++) z.br.add(b0.add(Math.cos(ba) * 0.7 * i + (RND.nextDouble() - 0.5) * 0.5, (RND.nextDouble() - 0.5) * 0.8, Math.sin(ba) * 0.7 * i + (RND.nextDouble() - 0.5) * 0.5));
        }
        ZAPS.add(z);
    }

    // DPB mod 1.0.60: dibuja los rayitos (brillo del color del rayo + nucleo blanco) pegados al pie actual del rayo / ejecutor: cliente / forzar: -
    private static void zapsDraw(MultiBufferSource bs, Matrix4f m, Vec3 cp, Vector3f l, Vector3f u, float pt) {
        VertexConsumer glow = bs.getBuffer(ClientVfx.spriteType("glow", false, true)), line = bs.getBuffer(ClientVfx.spriteType("cpl_line", false, true));
        for (Zap z : ZAPS) {
            Beam o = z.o;
            float k = Mth.clamp(o.age - o.upd + pt, 0, 1);
            Vec3 base = o.p0.lerp(o.p, k);
            float al = 1 - (z.age + pt) / (z.life + 1f);
            if (al <= 0) continue;
            for (List<Vec3> pl : List.of(z.pts, z.br))
                for (int i = 1; i < pl.size(); i++) {
                    Vec3 a = base.add(pl.get(i - 1)), b = base.add(pl.get(i));
                    float w = pl == z.br ? 0.6f : 1f;
                    strip(glow, m, cp, a, b, 0.7f * w, 0, 0, o.col, al * 0.55f);
                    strip(line, m, cp, a, b, 0.22f * w, 0, 0, 0xFFFFFF, al);
                }
            board(glow, m, base.add(z.pts.get(0)).subtract(cp), l, u, 1.4f, 0, 0xFFFFFF, al * 0.6f);
        }
    }

    private static boolean hot(Beam o) { return o.kind == HZRAY ? o.hold > 0 : o.touch; }

    private static void sparks(Vec3 c, int n, int col) {
        for (int i = 0; i < n; i++) {
            ClientVfx.P q = ClientVfx.add(8, c.x, c.y, c.z, RND.nextInt(3) == 0 ? 0xFFFFFF : col, 0.08f + RND.nextFloat() * 0.07f, 8 + RND.nextInt(10));
            q.vx = (RND.nextDouble() - 0.5) * 0.9; q.vy = 0.1 + RND.nextDouble() * 0.45; q.vz = (RND.nextDouble() - 0.5) * 0.9;
            q.grav = 0.03f; q.drag = 0.88f; q.round = true;
        }
    }

    private static void shock(Vec3 c, float size, int col) {
        if (SHOCKS.size() > 40) return;
        Shock s = new Shock();
        s.c = c; s.size = size; s.life = 10; s.col = col;
        SHOCKS.add(s);
    }

    // DPB mod 1.0.53: dibuja los laseres y las ondas / ejecutor: cliente (despues de las particulas) / forzar: los ataques
    private static void onRender(RenderLevelStageEvent e) {
        if ((LIST.isEmpty() && SHOCKS.isEmpty()) || e.getStage() != RenderLevelStageEvent.Stage.AFTER_PARTICLES) return;
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) return;
        MultiBufferSource.BufferSource bs = VfxBuffers.get();
        Matrix4f m = e.getPoseStack().last().pose();
        Vec3 cp = e.getCamera().getPosition();
        Vector3f l = e.getCamera().getLeftVector(), u = e.getCamera().getUpVector();
        float pt = e.getPartialTick().getGameTimeDeltaPartialTick(false), time = (mc.level.getGameTime() % 100000L) + pt;
        for (Beam o : LIST) {
            float k = Mth.clamp(o.age - o.upd + pt, 0, 1), t = o.age + pt;
            float fade = o.age >= o.life ? 1 - (o.age - o.life + pt) / TAIL : 1;
            if (fade <= 0) continue;
            Vec3 p = o.p0.lerp(o.p, k), d = o.d0.lerp(o.d, k);
            if (o.kind == ORBIT || o.kind == HZRAY) orbit(bs, m, cp, l, u, p, d, o, fade, time, pt);
            else dlaser(bs, m, cp, l, u, p, d, fade, t, time);
        }
        if (!ZAPS.isEmpty()) zapsDraw(bs, m, cp, l, u, pt);   // DPB mod 1.0.60
        if (!SHOCKS.isEmpty()) {
            VertexConsumer fl = bs.getBuffer(ClientVfx.spriteType("cpl_flare", false, true));
            for (Shock s : SHOCKS) {
                float f = (s.age + pt) / s.life;
                board(fl, m, s.c.subtract(cp), l, u, s.size * (0.4f + 1.2f * f), f * 2f, s.col, (1 - f) * 0.8f);
            }
        }
        VfxBuffers.flush();
    }

    // DPB mod 1.0.54: laser que gira (31), rehecho: una linea fina roja (textura cpl_line, como "beam recursos 3") con gotas que corren;
    // al alcanzar a un jugador aparece el laser grueso dorado de "beams recursos" (TexBeams.goldBeam, con circulos magicos) y estalla
    // en el choque; al dejar de tocarlo vuelve a la linea / ejecutor: cliente / forzar: /dpb attack cp/a7 (y cp/a34)
    private static void orbit(MultiBufferSource bs, Matrix4f m, Vec3 cp, Vector3f l, Vector3f u, Vec3 a, Vec3 b, Beam o, float fade, float time, float pt) {
        float h = Mth.clamp(o.heat + (hot(o) ? 0.3f : -0.1f) * pt, 0, 1), hs = h * h * (3 - 2 * h);
        VertexConsumer glow = bs.getBuffer(ClientVfx.spriteType("glow", false, true));
        float thin = fade * (1 - hs);
        if (o.kind == HZRAY) {   // DPB mod 1.0.58: orbe pequena que late donde el rayo toca los bloques
            float pu = 0.5f + 0.5f * Mth.sin(time * 0.9f + o.key);
            board(glow, m, a.subtract(cp), l, u, 2.6f + 0.5f * pu, 0, o.col, fade * 0.5f);
            board(bs.getBuffer(ClientVfx.spriteType("tel_orb", false, true)), m, a.add(0, 0.25, 0).subtract(cp), l, u, 0.95f + 0.2f * pu, time * 0.05f, o.col, fade);
            board(bs.getBuffer(ClientVfx.spriteType("tel_orb", false, true)), m, a.add(0, 0.25, 0).subtract(cp), l, u, 0.45f, 0, 0xFFFFFF, fade * 0.9f);
        }
        if (thin > 0.01f) {
            strip(bs.getBuffer(ClientVfx.spriteType("cpl_line", false, true)), m, cp, a, b, 0.32f, 9f, time * 0.9f, o.col, thin);
            strip(glow, m, cp, a, b, 0.9f, 0, 0, o.kind == HZRAY ? o.col : 0xFF2030, thin * 0.22f);
            VertexConsumer st = bs.getBuffer(ClientVfx.spriteType("cpl_star", false, true));
            board(st, m, a.subtract(cp), l, u, 1.6f, 0, 0xFFFFFF, thin);
            board(st, m, b.subtract(cp), l, u, 1.3f + 0.3f * Mth.sin(time * 1.5f), time * 0.1f, 0xFFFFFF, thin * 0.8f);
        }
        if (hs <= 0.01f) return;
        float al = fade * hs;
        Vec3 c = o.hit != null ? o.hit : b;
        TexBeams.goldBeam(bs, m, cp, l, u, a, o.kind == HZRAY ? b : c, al, time, o.kind != HZRAY);   // DPB mod 1.0.63: sin circulos magicos en los rayos de la jaula   // DPB mod 1.0.56: en los rayos de la jaula, toda la columna
        if (o.kind == HZRAY && !o.touch) return;   // DPB mod 1.0.57: el estallido solo mientras toca al jugador
        float pulse = 0.5f + 0.5f * Mth.sin(time * 1.7f);
        VertexConsumer fl = bs.getBuffer(ClientVfx.spriteType("cpl_flare", false, true));
        board(fl, m, c.subtract(cp), l, u, (5f + 2f * pulse) * hs, time * 0.15f, 0xFFD080, al);
        board(bs.getBuffer(ClientVfx.spriteType("cpl_star", false, true)), m, c.subtract(cp), l, u, 4.5f * hs, 0, 0xFFFFFF, al);
    }

    // DPB mod 1.0.54: laser del dragon (32), rehecho como el rojo de "beam recursos 3" desde que sale: linea roja ancha con nucleo blanco
    // y gotas que corren (cpl_line), halo rojo, rayas de salida en la boca (cpl_muzzle) y estrella en el choque (cpl_star); se alarga en
    // 5 ticks. Las particulas del choque y los charcos van en onTick / ejecutor: cliente / forzar: /dpb attack cp/a23
    private static void dlaser(MultiBufferSource bs, Matrix4f m, Vec3 cp, Vector3f l, Vector3f u, Vec3 a, Vec3 b, float fade, float t, float time) {
        float grow = Mth.clamp(t / 5f, 0, 1), open = Mth.clamp(t / 3f, 0, 1);
        Vec3 end = a.lerp(b, grow * grow * (3 - 2 * grow));
        Vec3 dv = end.subtract(a);
        if (dv.lengthSqr() < 1e-4) return;
        Vec3 dn = dv.normalize();
        float pulse = 0.5f + 0.5f * Mth.sin(time * 1.9f), al = fade;
        float w = 2.4f * open * (0.9f + 0.12f * pulse);
        VertexConsumer glow = bs.getBuffer(ClientVfx.spriteType("glow", false, true));
        VertexConsumer ln = bs.getBuffer(ClientVfx.spriteType("cpl_line", false, true));
        strip(ln, m, cp, a, end, w, 14f, time * 0.7f, 0xFFFFFF, al);
        strip(ln, m, cp, a, end, w * 0.45f, 6f, time * 1.3f, 0xFFFFFF, al * 0.8f);
        strip(glow, m, cp, a, end, w * 2.6f, 0, 0, 0xFF1C24, al * 0.3f);
        strip(bs.getBuffer(ClientVfx.spriteType("cpl_muzzle", false, true)), m, cp, a.subtract(dn.scale(7 * open)), a.add(dn.scale(0.6)), w * 2.2f, 0, 0, 0xFFFFFF, al);
        VertexConsumer st = bs.getBuffer(ClientVfx.spriteType("cpl_star", false, true));
        board(st, m, a.subtract(cp), l, u, 5f * open + pulse, 0, 0xFFFFFF, al);
        board(glow, m, a.subtract(cp), l, u, 7f * open, 0, 0xFF2830, al * 0.5f);
        if (grow < 0.95f) return;
        Vec3 c = end.subtract(cp);
        board(st, m, c, l, u, 7f + 2.5f * pulse, time * 0.05f, 0xFFFFFF, al);
        board(bs.getBuffer(ClientVfx.spriteType("cpl_flare", false, true)), m, c, l, u, 5f + pulse, time * 0.3f, 0xFFB0A0, al * 0.9f);
        board(glow, m, c, l, u, 11f + 3f * pulse, 0, 0xFF2030, al * 0.35f);
    }

    /**
     * DPB mod 1.0.53: cinta de cara a la camara de a a b; con tile > 0 la textura se repite cada tile bloques y corre scroll tiles
     * (un trozo por tile); con tile 0, una sola pieza / ejecutor: cliente / forzar: cualquier laser de aqui.
     */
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

    // DPB mod 1.0.53: cuadro de cara a la camara (lado s, giro rot) / ejecutor: cliente / forzar: cualquier laser de aqui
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
