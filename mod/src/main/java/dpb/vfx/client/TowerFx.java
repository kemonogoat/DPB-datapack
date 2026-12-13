package dpb.vfx.client;

import com.mojang.blaze3d.vertex.VertexConsumer;
import dpb.island.IslandLayout;
import dpb.vfx.VfxPayload;
import net.minecraft.client.Minecraft;
import net.minecraft.client.multiplayer.ClientLevel;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.client.renderer.RenderType;
import net.minecraft.core.BlockPos;
import net.minecraft.core.Direction;
import net.minecraft.util.Mth;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.item.Items;
import net.minecraft.world.level.block.Blocks;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.client.event.ClientTickEvent;
import net.neoforged.neoforge.client.event.RenderLevelStageEvent;
import org.joml.Matrix4f;
import org.joml.Quaternionf;
import org.joml.Vector3f;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Random;

/**
 * DPB mod 1.0.35: VFX de las torres de Chaos Prison (servidor: dpb.island.TowerFx; VfxPayload.TOWERFX, count = efecto).
 * 0 torre rota: llamaradas 2D (lengua de color, capa clara y nucleo blanco) que salen de las caras de la torre en varias
 *   direcciones, tamanos y colores durante 15 s.
 * 1 torre que se va a regenerar: capa de color (35 %) solo en las caras visibles de su obsidiana, en franjas de degradado
 *   complementario que suben despacio; cubre la torre desde abajo segun el progreso, con motas que la orbitan.
 * 2 carga de ataque: llamaradas de colores alrededor del cristal.
 * 3 ojo de ender de torre: el objeto girando y latiendo, aura, aro, estela y chispas (sigue a su item_display vacio).
 * 4/5 flechas de torre: el cliente simula la flecha (atraviesa bloques), girando sobre su eje con estela; 5 = acierta.
 * 6 llaves de la jaula: trial key / ominosa girando sobre si mismas, flotando y latiendo, con brillo, motas y chispas.
 * Ejecutor: cliente. Forzar: /dpbhook tower broken|regen|charge|shot y /dpb attack cp/t3 (ojos), cp/t23 o cp/t30 (flechas).
 */
public final class TowerFx {
    private TowerFx() {}

    private static final Random RND = new Random();
    private static final ItemStack SKULL = new ItemStack(Items.WITHER_SKELETON_SKULL);   // DPB mod 1.0.51
    private static final ItemStack ARROW = new ItemStack(Items.ARROW), KEY0 = new ItemStack(Items.TRIAL_KEY), KEY1 = new ItemStack(Items.OMINOUS_TRIAL_KEY);
    private static final int[] FLAME_COLS = {0xFF3FD8, 0xE040FF, 0xB04CFF, 0xFF5FA8, 0x7F5CFF, 0xFF7A3D, 0x3DD8FF, 0xFFD23D};

    /** Cara visible de un bloque de la torre: centro de la cara y direccion (Direction.ordinal). */
    private record Face(float x, float y, float z, int dir) {}

    private static final class Tower { double x, y, z, rad = 5; List<Face> faces; double bottom, top; int age, life, quiet; float prog, shown, shownO; }

    private static final class Flame { Vec3 base, dir; float len, width; int color, age, life, seed; }

    private static final class Eye { int ent, age, color, kind; final ArrayDeque<Vec3> trail = new ArrayDeque<>(); Vec3 last; boolean seen; }

    private static final class Shot { int id, age, life; Vec3 pos, vel; float grav; final ArrayDeque<Vec3> trail = new ArrayDeque<>(); }

    private static final List<Tower> BROKEN = new ArrayList<>(), CHARGE = new ArrayList<>();
    private static final Map<Long, Tower> REGEN = new HashMap<>();
    private static final List<Flame> FLAMES = new ArrayList<>();
    private static final Map<Integer, Eye> EYES = new HashMap<>();
    private static final Map<Integer, Shot> SHOTS = new HashMap<>(), SKULLS = new HashMap<>();   // DPB mod 1.0.51: + calaveras wither
    private static int age;

    static void init() {
        ClientHub.tick(TowerFx::onTick);
        ClientHub.render(TowerFx::onRender);
    }

    // DPB mod 1.0.35: paquete del servidor (count = efecto) / ejecutor: cliente / forzar: /dpbhook tower ...
    static void handle(VfxPayload p) {
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) return;
        switch (p.count()) {
            case 0 -> {
                Tower t = new Tower();
                t.x = p.x(); t.y = p.y(); t.z = p.z(); t.life = Math.max(20, p.life());
                scan(mc.level, t);
                BROKEN.add(t);
            }
            case 1 -> {
                long key = ((long) Mth.floor(p.x()) << 32) ^ (Mth.floor(p.z()) & 0xFFFFFFFFL);
                Tower t = REGEN.get(key);
                if (t == null) {
                    t = new Tower();
                    t.x = p.x(); t.y = p.y(); t.z = p.z();
                    scan(mc.level, t);
                    t.shown = t.shownO = p.size();
                    REGEN.put(key, t);
                }
                t.prog = p.size(); t.quiet = 0;
                if (t.age % 100 == 0) scan(mc.level, t);   // la torre puede haber cambiado
            }
            case 2 -> {
                Tower t = new Tower();
                t.x = p.x(); t.y = p.y(); t.z = p.z(); t.life = Math.max(10, p.life());
                CHARGE.add(t);
            }
            case 3, 6 -> {
                Eye e = new Eye();
                e.ent = p.ent(); e.color = p.color(); e.kind = p.count() == 3 ? 0 : 1 + (int) p.size();
                EYES.put(e.ent, e);
            }
            case 4 -> {
                Shot s = new Shot();
                s.id = p.ent(); s.pos = new Vec3(p.x(), p.y(), p.z()); s.vel = new Vec3(p.x2(), p.y2(), p.z2());
                s.grav = p.size(); s.life = Math.max(1, p.life());
                SHOTS.put(s.id, s);
            }
            case 5 -> {
                Shot s = SHOTS.remove(p.ent());
                if (p.size() > 0) burst(new Vec3(p.x(), p.y(), p.z()), 0xC7F2FF, 10, 0.25);
                if (s == null) return;
            }
            case 7 -> {   // DPB mod 1.0.51: calavera wither (island.TowerFx.skull): linea recta, atraviesa bloques
                Shot s = new Shot();
                s.id = p.ent(); s.pos = new Vec3(p.x(), p.y(), p.z()); s.vel = new Vec3(p.x2(), p.y2(), p.z2()); s.life = Math.max(1, p.life());
                SKULLS.put(s.id, s);
            }
            case 8 -> {
                SKULLS.remove(p.ent());
                if (p.size() > 0) skullBoom(new Vec3(p.x(), p.y(), p.z()));
            }
            default -> { }
        }
    }

    // DPB mod 1.0.51: choque de la calavera: humo negro, chispas moradas y fogonazo / ejecutor: cliente / forzar: /dpb attack cp/a14
    private static void skullBoom(Vec3 c) {
        ClientVfx.handle(new VfxPayload(VfxPayload.BURST, 0, c.x, c.y, c.z, 0, 0, 0, 0x5A2A6E, 1.4f, 0, 0, 0));
        for (int i = 0; i < 18; i++) {
            ClientVfx.P q = ClientVfx.add(i % 3 == 0 ? 8 : 6, c.x, c.y, c.z, i % 3 == 0 ? 0xB04CFF : 0x120A16, 0.3f + RND.nextFloat() * 0.4f, 16 + RND.nextInt(14));
            q.vx = rnd(0.25); q.vy = rnd(0.2) + 0.05; q.vz = rnd(0.25); q.drag = 0.86f;
        }
    }

    private static boolean towerBlock(BlockState s) {
        return s.is(Blocks.OBSIDIAN) || s.is(Blocks.CRYING_OBSIDIAN);
    }

    // DPB mod 1.0.35: caras visibles de la obsidiana de la torre bajo (x, z): caja de 25x25 desde el suelo de las torres hasta el
    // cristal / ejecutor: cliente (handle) / forzar: /dpbhook tower regen encima de una torre
    private static void scan(ClientLevel lv, Tower t) {
        List<Face> out = new ArrayList<>();
        int cx = Mth.floor(t.x), cz = Mth.floor(t.z), y0 = IslandLayout.PILLAR_GROUND_Y - 4, y1 = Mth.floor(t.y) + 3;
        double lo = Double.MAX_VALUE, hi = -Double.MAX_VALUE;
        BlockPos.MutableBlockPos mp = new BlockPos.MutableBlockPos(), np = new BlockPos.MutableBlockPos();
        for (int y = y0; y <= y1 && out.size() < 9000; y++)
            for (int x = cx - 12; x <= cx + 12; x++)
                for (int z = cz - 12; z <= cz + 12; z++) {
                    mp.set(x, y, z);
                    if (!towerBlock(lv.getBlockState(mp))) continue;
                    for (Direction d : Direction.values()) {
                        np.setWithOffset(mp, d);
                        BlockState n = lv.getBlockState(np);
                        if (towerBlock(n) || n.isSolidRender(lv, np)) continue;
                        out.add(new Face(x + 0.5f + d.getStepX() * 0.5f, y + 0.5f + d.getStepY() * 0.5f, z + 0.5f + d.getStepZ() * 0.5f, d.ordinal()));
                        lo = Math.min(lo, y); hi = Math.max(hi, y + 1);
                    }
                }
        t.faces = out;
        double rr = 3;   // DPB mod 1.0.43: radio de la torre (para el anillo de regeneracion)
        for (Face f : out) rr = Math.max(rr, Math.sqrt((f.x - t.x) * (f.x - t.x) + (f.z - t.z) * (f.z - t.z)));
        t.rad = rr;
        t.bottom = out.isEmpty() ? t.y - 20 : lo;
        t.top = out.isEmpty() ? t.y : hi;
    }

    private static void onTick(ClientTickEvent.Post ev) {
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) { clear(); return; }
        if (mc.isPaused()) return;
        age++;
        BROKEN.removeIf(t -> {
            if (++t.age > t.life) return true;
            float k = 1 - t.age / (float) t.life;
            int n = t.faces.isEmpty() ? 0 : (RND.nextFloat() < 0.35f + 0.5f * k ? 1 : 0) + (RND.nextFloat() < 0.3f * k ? 1 : 0);
            for (int i = 0; i < n; i++) {
                Face f = t.faces.get(RND.nextInt(t.faces.size()));
                if (f.dir == 0) continue;   // sin caras de abajo
                Direction d = Direction.values()[f.dir];
                Vec3 out = new Vec3(d.getStepX(), d.getStepY(), d.getStepZ());
                if (d.getAxis() != Direction.Axis.Y) out = out.add(rnd(0.7), 0.15 + RND.nextDouble() * 0.9, rnd(0.7));
                else out = out.add(rnd(0.9), 0, rnd(0.9));
                flame(new Vec3(f.x, f.y, f.z), out.normalize(), 1.2f + RND.nextFloat() * (2.4f + 2.2f * k), FLAME_COLS[RND.nextInt(FLAME_COLS.length)], 14 + RND.nextInt(16));
            }
            return false;
        });
        CHARGE.removeIf(t -> {
            if (++t.age > t.life) return true;
            for (int i = 0; i < 2; i++) {
                double an = RND.nextDouble() * Math.PI * 2, r = 0.9 + RND.nextDouble() * 1.4;
                Vec3 b = new Vec3(t.x + Math.cos(an) * r, t.y + 0.4 + rnd(1.2), t.z + Math.sin(an) * r);
                Vec3 d = new Vec3(Math.cos(an) * 0.6, 0.8 + RND.nextDouble() * 0.6, Math.sin(an) * 0.6).normalize();
                flame(b, d, 0.8f + RND.nextFloat() * 1.6f, FLAME_COLS[RND.nextInt(FLAME_COLS.length)], 10 + RND.nextInt(10));
            }
            return false;
        });
        FLAMES.removeIf(f -> ++f.age > f.life);
        for (Iterator<Tower> it = REGEN.values().iterator(); it.hasNext(); ) {
            Tower t = it.next();
            t.age++;
            if (++t.quiet > 40) { it.remove(); continue; }
            t.shownO = t.shown;
            t.shown += (t.prog - t.shown) * 0.1f;
            // DPB mod 1.0.43: sin motas: solo el anillo que sube (regenDraw)
        }
        for (Iterator<Eye> it = EYES.values().iterator(); it.hasNext(); ) {
            Eye e = it.next();
            Entity en = mc.level.getEntity(e.ent);
            if ((++e.age > 400 && e.kind == 0) || (en == null && (e.seen || e.age > 40))) {
                if (e.last != null) burst(e.last, e.color, 14, 0.3);
                it.remove();
                continue;
            }
            if (en == null) continue;
            e.seen = true;
            Vec3 p = en.position();
            e.last = p;
            e.trail.addFirst(p);
            while (e.trail.size() > 10) e.trail.removeLast();
            if (e.kind > 0) {   // llave: chispas que caen de vez en cuando
                if (e.age % 3 == 0) {
                    ClientVfx.P q = ClientVfx.add(8, p.x + rnd(0.6), p.y + rnd(0.6), p.z + rnd(0.6), RND.nextBoolean() ? 0xFFFFFF : e.color, 0.09f + RND.nextFloat() * 0.08f, 16 + RND.nextInt(10));
                    q.vy = -0.02; q.vx = rnd(0.02); q.vz = rnd(0.02); q.drag = 0.95f; q.round = true;
                }
                continue;
            }
            for (int i = 0; i < 3; i++) {
                ClientVfx.P q = ClientVfx.add(8, p.x + rnd(0.5), p.y + rnd(0.5), p.z + rnd(0.5), i == 0 ? 0xFFFFFF : i == 1 ? e.color : 0xB04CFF, 0.1f + RND.nextFloat() * 0.12f, 12 + RND.nextInt(10));
                q.vx = rnd(0.06); q.vy = rnd(0.06); q.vz = rnd(0.06); q.drag = 0.9f; q.round = true;
            }
        }
        for (Iterator<Shot> it = SHOTS.values().iterator(); it.hasNext(); ) {
            Shot s = it.next();
            s.trail.addFirst(s.pos);
            while (s.trail.size() > 7) s.trail.removeLast();
            s.pos = s.pos.add(s.vel);
            s.vel = s.vel.scale(0.99).add(0, -s.grav, 0);
            if (++s.age > s.life) it.remove();
            else if (s.age % 2 == 0) {
                ClientVfx.P q = ClientVfx.add(8, s.pos.x, s.pos.y, s.pos.z, 0xC7F2FF, 0.07f, 8);
                q.round = true; q.drag = 0.8f;
            }
        }
        for (Iterator<Shot> it = SKULLS.values().iterator(); it.hasNext(); ) {   // DPB mod 1.0.51: calaveras: estela y humo negro
            Shot s = it.next();
            s.trail.addFirst(s.pos);
            while (s.trail.size() > 14) s.trail.removeLast();
            s.pos = s.pos.add(s.vel);
            if (++s.age > s.life) { it.remove(); continue; }
            ClientVfx.P q = ClientVfx.add(6, s.pos.x + rnd(0.2), s.pos.y + rnd(0.2), s.pos.z + rnd(0.2), 0x0E0812, 0.35f + RND.nextFloat() * 0.25f, 14 + RND.nextInt(8));
            q.vy = 0.02; q.drag = 0.9f;
        }
    }

    private static double rnd(double s) { return (RND.nextDouble() - 0.5) * 2 * s; }

    private static void flame(Vec3 base, Vec3 dir, float len, int color, int life) {
        if (FLAMES.size() > 500) return;
        Flame f = new Flame();
        f.base = base; f.dir = dir; f.len = len; f.width = len * (0.22f + RND.nextFloat() * 0.12f); f.color = color; f.life = life; f.seed = RND.nextInt();
        FLAMES.add(f);
    }

    private static void burst(Vec3 c, int color, int n, double sp) {
        for (int i = 0; i < n; i++) {
            ClientVfx.P q = ClientVfx.add(8, c.x, c.y, c.z, i % 3 == 0 ? 0xFFFFFF : color, 0.12f + RND.nextFloat() * 0.1f, 10 + RND.nextInt(8));
            q.vx = rnd(sp); q.vy = rnd(sp); q.vz = rnd(sp); q.drag = 0.85f; q.round = true;
        }
    }

    private static void clear() { BROKEN.clear(); CHARGE.clear(); REGEN.clear(); FLAMES.clear(); EYES.clear(); SHOTS.clear(); SKULLS.clear(); }

    private static void onRender(RenderLevelStageEvent e) {
        if (e.getStage() != RenderLevelStageEvent.Stage.AFTER_PARTICLES || Minecraft.getInstance().level == null) return;
        if (FLAMES.isEmpty() && REGEN.isEmpty() && EYES.isEmpty() && SHOTS.isEmpty() && SKULLS.isEmpty()) return;
        Minecraft mc = Minecraft.getInstance();
        MultiBufferSource.BufferSource bs = VfxBuffers.get();
        Matrix4f m = e.getPoseStack().last().pose();
        Vec3 cp = e.getCamera().getPosition();
        Vector3f l = e.getCamera().getLeftVector(), u = e.getCamera().getUpVector();
        float pt = e.getPartialTick().getGameTimeDeltaPartialTick(false), t = age + pt;

        // objetos (ojos y flechas)
        for (Eye ey : EYES.values()) {
            Entity en = mc.level.getEntity(ey.ent);
            if (en == null) continue;
            Vec3 c = en.getPosition(pt).subtract(cp);
            float tt = ey.age + pt;
            if (ey.kind > 0) {   // llave: gira sobre su eje vertical, flota y se balancea
                Vec3 kc = c.add(0, 0.45 * Mth.sin(tt * 0.09f + ey.kind * 2), 0);
                Quaternionf kq = new Quaternionf().rotateY(tt * 0.11f + ey.kind * 3).rotateZ(0.3f * Mth.sin(tt * 0.06f));
                ItemSprite.draw(bs, m, kc, kq, 2.4f * (1 + 0.06f * Mth.sin(tt * 0.2f)), ey.kind == 1 ? KEY0 : KEY1);
                continue;
            }
            float beat = 1 + 0.12f * Mth.sin(tt * 0.5f);
            ItemSprite.billboard(bs, m, c, 1.3f * beat, tt * 0.25f, ItemSprite.EYE);
        }
        for (Shot s : SHOTS.values()) {
            Vec3 c = s.pos.add(s.vel.scale(pt)).subtract(cp);
            if (s.vel.lengthSqr() < 1e-6) continue;
            Vector3f ax = s.vel.toVector3f().normalize();
            Quaternionf q = new Quaternionf().rotateAxis((s.age + pt) * 0.6f, ax.x, ax.y, ax.z).mul(ItemSprite.along(s.vel, c.scale(-1)));
            ItemSprite.draw(bs, m, c, q, 1.15f, ARROW);
        }

        // DPB mod 1.0.51: calaveras wither en 3D: miran hacia donde van, se bambolean y giran, con estela negra (mezcla normal)
        // y un halo morado / ejecutor: cliente / forzar: /dpb attack cp/a14
        if (!SKULLS.isEmpty()) {
            for (Shot s : SKULLS.values()) {
                Vec3 c = s.pos.add(s.vel.scale(pt)).subtract(cp);
                float tt = s.age + pt;
                float yaw = (float) Math.atan2(s.vel.x, s.vel.z), pitch = (float) Math.atan2(-s.vel.y, Math.sqrt(s.vel.x * s.vel.x + s.vel.z * s.vel.z));
                Quaternionf q = new Quaternionf().rotateY(yaw).rotateX(pitch).rotateZ(0.5f * Mth.sin(tt * 0.45f + s.id)).rotateY(0.35f * Mth.sin(tt * 0.3f)).rotateX(0.25f * Mth.cos(tt * 0.37f));
                ItemSprite.draw(bs, m, c.add(0, 0.12 * Mth.sin(tt * 0.5f), 0), q, 1.7f * (1 + 0.05f * Mth.sin(tt * 0.8f)), SKULL);
            }
            RenderType dk = ClientVfx.spriteType("glow", true, true);
            VertexConsumer d = bs.getBuffer(dk);
            for (Shot s : SKULLS.values()) {
                Vec3 last = s.pos.add(s.vel.scale(pt)).subtract(cp);
                int i = 0;
                for (Vec3 q : s.trail) {
                    Vec3 r = q.subtract(cp);
                    float k = 1 - ++i / 15f;
                    Intro.ribbon(d, m, last, r, 1.1f * k + 0.2f, 0x000000, 0.75f * k);
                    last = r;
                }
            }
            bs.endBatch(dk);
            RenderType gt = ClientVfx.spriteType("glow", false, true);
            VertexConsumer g = bs.getBuffer(gt);
            for (Shot s : SKULLS.values()) {
                Vec3 c = s.pos.add(s.vel.scale(pt)).subtract(cp);
                new Intro.Plane(g, m, c, l, u).sprite(0, 0, 2.6f + 0.3f * Mth.sin((s.age + pt) * 0.6f), 0, 1, 0x6A2C8E, 0.35f);
            }
            bs.endBatch(gt);
        }

        // capa de regeneracion (mezcla normal, 35 %)
        if (!REGEN.isEmpty()) {
            RenderType rt = ClientVfx.spriteType("glow", false, true);   // DPB mod 1.0.43: anillo aditivo en vez de la capa
            VertexConsumer vc = bs.getBuffer(rt);
            for (Tower tw : REGEN.values()) regenDraw(vc, m, cp, tw, t, Mth.lerp(pt, tw.shownO, tw.shown));
            bs.endBatch(rt);
        }

        // llamaradas: lengua solida (mezcla normal) + brillo aditivo
        if (!FLAMES.isEmpty()) {
            RenderType gt = ClientVfx.spriteType("glow", false, true);
            VertexConsumer g = bs.getBuffer(gt);
            for (Flame f : FLAMES) { flameGlow(g, m, cp, f, pt); flame3d(g, m, cp, f, pt); }
            for (Eye ey : EYES.values()) eyeGlow(g, m, l, u, cp, ey, pt);
            for (Shot s : SHOTS.values()) shotTrail(g, m, cp, s, pt);
            bs.endBatch(gt);
        } else if (!EYES.isEmpty() || !SHOTS.isEmpty()) {
            RenderType gt = ClientVfx.spriteType("glow", false, true);
            VertexConsumer g = bs.getBuffer(gt);
            for (Eye ey : EYES.values()) eyeGlow(g, m, l, u, cp, ey, pt);
            for (Shot s : SHOTS.values()) shotTrail(g, m, cp, s, pt);
            bs.endBatch(gt);
        }
        VfxBuffers.flush();
    }

    private static void vtx(VertexConsumer vc, Matrix4f m, double x, double y, double z, float uu, float vv, int c, int a) {
        vc.addVertex(m, (float) x, (float) y, (float) z).setUv(uu, vv).setColor(c >> 16 & 255, c >> 8 & 255, c & 255, a).setLight(ClientVfx.FULL_LIGHT);
    }

    // DPB mod 1.0.43: la torre que se va a regenerar solo lleva un anillo de luz que la rodea y sube despacio desde la base hasta
    // el cristal segun el progreso (sin capa sobre la obsidiana ni motas) / ejecutor: cliente (onRender) / forzar: /dpbhook tower regen
    // encima de una torre
    private static void regenDraw(VertexConsumer vc, Matrix4f m, Vec3 cp, Tower tw, float t, float prog) {
        double y = tw.bottom + (tw.top - tw.bottom) * Mth.clamp(prog, 0.02f, 1f) - cp.y;
        float fade = Math.min(1, (tw.age + 1) / 20f) * Math.min(1, (40 - tw.quiet) / 10f);
        double r = tw.rad + 1.2;
        int ca = Duo.at((float) (tw.x * 0.013 + tw.z * 0.017) + t / 300f, 0);
        float pulse = 0.8f + 0.2f * Mth.sin(t * 0.15f);
        int seg = 64;
        for (int k = 0; k < 2; k++) {
            double w = k == 0 ? 0.9 : 0.22;
            int col = k == 0 ? ca : 0xFFFFFF, a = (int) (255 * fade * pulse * (k == 0 ? 0.7f : 0.95f));
            for (int i = 0; i < seg; i++) {
                double a0 = i * Math.PI * 2 / seg, a1 = (i + 1) * Math.PI * 2 / seg;
                double x0 = tw.x + Math.cos(a0) * r - cp.x, z0 = tw.z + Math.sin(a0) * r - cp.z, x1 = tw.x + Math.cos(a1) * r - cp.x, z1 = tw.z + Math.sin(a1) * r - cp.z;
                vtx(vc, m, x0, y - w, z0, 0.5f, 0, col, a); vtx(vc, m, x1, y - w, z1, 0.5f, 0, col, a);
                vtx(vc, m, x1, y + w, z1, 0.5f, 1, col, a); vtx(vc, m, x0, y + w, z0, 0.5f, 1, col, a);
            }
        }
    }

    /** Cara de 1x1 centrada en (x,y,z) (relativa a la camara), separada un poco hacia fuera. */
    private static void quadFace(VertexConsumer vc, Matrix4f m, double x, double y, double z, int dir, int col, int a) {
        Direction d = Direction.values()[dir];
        double o = 0.012;
        x += d.getStepX() * o; y += d.getStepY() * o; z += d.getStepZ() * o;
        double h = 0.5;
        switch (d.getAxis()) {
            case X -> { vtx(vc, m, x, y - h, z - h, 0, 0, col, a); vtx(vc, m, x, y - h, z + h, 1, 0, col, a); vtx(vc, m, x, y + h, z + h, 1, 1, col, a); vtx(vc, m, x, y + h, z - h, 0, 1, col, a); }
            case Y -> { vtx(vc, m, x - h, y, z - h, 0, 0, col, a); vtx(vc, m, x + h, y, z - h, 1, 0, col, a); vtx(vc, m, x + h, y, z + h, 1, 1, col, a); vtx(vc, m, x - h, y, z + h, 0, 1, col, a); }
            case Z -> { vtx(vc, m, x - h, y - h, z, 0, 0, col, a); vtx(vc, m, x + h, y - h, z, 1, 0, col, a); vtx(vc, m, x + h, y + h, z, 1, 1, col, a); vtx(vc, m, x - h, y + h, z, 0, 1, col, a); }
        }
    }

    /** Punto s (0..1) del eje de la llamarada: sale recta y se curva hacia arriba; ondula con el tiempo. */
    private static Vec3 flameAt(Flame f, float s, float t, float grow) {
        float L = f.len * grow;
        double wob = Mth.sin(t * 0.45f + f.seed + s * 4) * 0.12 * s * L;
        Vec3 side = f.dir.cross(new Vec3(0, 1, 0));
        if (side.lengthSqr() < 1e-4) side = new Vec3(1, 0, 0);
        side = side.normalize();
        return f.base.add(f.dir.scale(L * s)).add(0, L * 0.35 * s * s, 0).add(side.scale(wob));
    }

    private static float grow(Flame f, float t) {
        float a = t / f.life;
        return a < 0.25f ? Mth.sin(a / 0.25f * Mth.HALF_PI) : 1 - 0.35f * (a - 0.25f) / 0.75f;
    }

    private static float alpha(Flame f, float t) {
        float a = t / f.life;
        return a < 0.7f ? 1 : Math.max(0, 1 - (a - 0.7f) / 0.3f);
    }

    // DPB mod 1.0.45: lengua de fuego en 3D (tubo retorcido de Flame3D sobre el eje flameAt, sustituye a la cinta por fotogramas)
    // / ejecutor: cliente / forzar: /dpbhook tower broken encima de una torre
    private static void flame3d(VertexConsumer g, Matrix4f m, Vec3 cp, Flame f, float pt) {
        float t = f.age + pt, gr = grow(f, t), al = alpha(f, t);
        if (al <= 0) return;
        float w = f.width * gr * 1.1f;
        Flame3D.layers(g, m, cp, s -> flameAt(f, s, t, gr), s -> w * 0.5f * Flame3D.shape(s) * (1 + 0.15f * Mth.sin(t * 0.7f + s * 9 + f.seed)), f.color, al);
    }

    private static void flameGlow(VertexConsumer g, Matrix4f m, Vec3 cp, Flame f, float pt) {
        float t = f.age + pt, gr = grow(f, t), al = alpha(f, t);
        if (al <= 0) return;
        Vec3 a = flameAt(f, 0, t, gr).subtract(cp), b = flameAt(f, 0.8f, t, gr).subtract(cp);
        Intro.ribbon(g, m, a, b, f.width * gr * 2.2f, f.color, 0.35f * al);
    }

    // DPB mod 1.0.35: aura, aro que gira y estela del ojo de torre / ejecutor: cliente / forzar: /dpb attack cp/t3
    private static void eyeGlow(VertexConsumer g, Matrix4f m, Vector3f l, Vector3f u, Vec3 cp, Eye ey, float pt) {
        Entity en = Minecraft.getInstance().level.getEntity(ey.ent);
        if (en == null) return;
        float t = ey.age + pt;
        Vec3 c = en.getPosition(pt).subtract(cp);
        int comp = Duo.comp(ey.color);
        if (ey.kind > 0) {   // llave: halo que late y dos motas que la orbitan
            Vec3 kc = c.add(0, 0.45 * Mth.sin(t * 0.09f + ey.kind * 2), 0);
            Intro.Plane kp = new Intro.Plane(g, m, kc, l, u);
            kp.sprite(0, 0, 4.2f + 0.8f * Mth.sin(t * 0.2f), 0, 1, ey.color, 0.28f);
            kp.sprite(0, 0, 1.8f, 0, 1, 0xFFFFFF, 0.25f);
            for (int i = 0; i < 3; i++) {
                float an = t * 0.18f + i * Mth.TWO_PI / 3;
                Vec3 q = kc.add(Mth.cos(an) * 1.6, Mth.sin(an * 2) * 0.4, Mth.sin(an) * 1.6);
                new Intro.Plane(g, m, q, l, u).sprite(0, 0, 0.35f, 0, 1, i == 0 ? 0xFFFFFF : ey.color, 0.85f);
            }
            return;
        }
        Intro.Plane p = new Intro.Plane(g, m, c, l, u);
        p.sprite(0, 0, 3.4f + 0.4f * Mth.sin(t * 0.5f), 0, 1, ey.color, 0.35f);
        p.sprite(0, 0, 1.6f, 0, 1, comp, 0.45f);
        Vec3 prev = null;
        for (int j = 0; j <= 20; j++) {   // aro inclinado que gira
            float an = j * Mth.TWO_PI / 20 + t * 0.3f;
            Vec3 v = c.add(Mth.cos(an) * 1.1, Mth.sin(an) * 1.1 * Mth.sin(t * 0.07f), Mth.sin(an) * 1.1 * Mth.cos(t * 0.07f));
            if (prev != null) Intro.ribbon(g, m, prev, v, 0.1f, j % 2 == 0 ? 0xFFFFFF : ey.color, 0.7f);
            prev = v;
        }
        Vec3 last = c;
        int i = 0;
        for (Vec3 q : ey.trail) {
            if (i++ == 0) continue;
            Vec3 r = q.subtract(cp);
            float k = 1 - i / 11f;
            Intro.ribbon(g, m, last, r, 0.7f * k, ey.color, 0.5f * k);
            Intro.ribbon(g, m, last, r, 0.2f * k, 0xFFFFFF, 0.7f * k);
            last = r;
        }
    }

    private static void shotTrail(VertexConsumer g, Matrix4f m, Vec3 cp, Shot s, float pt) {
        Vec3 last = s.pos.add(s.vel.scale(pt)).subtract(cp);
        int i = 0;
        for (Vec3 q : s.trail) {
            Vec3 r = q.subtract(cp);
            float k = 1 - ++i / 8f;
            Intro.ribbon(g, m, last, r, 0.3f * k, 0x8FD8FF, 0.45f * k);
            Intro.ribbon(g, m, last, r, 0.08f * k, 0xFFFFFF, 0.8f * k);
            last = r;
        }
    }
}
