package dpb.vfx.client;

import com.mojang.blaze3d.vertex.DefaultVertexFormat;
import com.mojang.blaze3d.vertex.VertexConsumer;
import com.mojang.blaze3d.vertex.VertexFormat;
import dpb.core.Dpb;
import dpb.vfx.VfxPayload;
import net.minecraft.client.Camera;
import net.minecraft.client.Minecraft;
import net.minecraft.client.multiplayer.ClientLevel;
import net.minecraft.client.renderer.GameRenderer;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.client.renderer.RenderStateShard;
import net.minecraft.client.renderer.RenderType;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.util.Mth;
import net.minecraft.util.RandomSource;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.client.event.ClientTickEvent;
import net.neoforged.neoforge.client.event.RenderLevelStageEvent;
import net.neoforged.neoforge.common.NeoForge;
import org.joml.Matrix4f;
import org.joml.Vector3f;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/**
 * Efectos del lado del cliente (estilo Fancy VFX, codigo y texturas propios): estelas aditivas con degradado,
 * orbes de luz, rayos, destellos, anillos, humo y chispas. Todo se dibuja en AFTER_PARTICLES con luz completa.
 */
public final class ClientVfx {
    private static final RenderStateShard.ShaderStateShard SHADER = new RenderStateShard.ShaderStateShard(GameRenderer::getPositionTexColorShader);
    private static final RenderType T_TRAIL = type("trail", RenderStateShard.LIGHTNING_TRANSPARENCY);
    private static final RenderType T_GLOW = type("glow", RenderStateShard.LIGHTNING_TRANSPARENCY);
    private static final RenderType T_RING = type("ring_px", RenderStateShard.LIGHTNING_TRANSPARENCY);
    private static final RenderType T_SMOKE = type("smoke", RenderStateShard.TRANSLUCENT_TRANSPARENCY);
    private static final RenderType T_SHELL = type("shell", RenderStateShard.TRANSLUCENT_TRANSPARENCY);

    private static final List<Trail> TRAILS = new ArrayList<>();
    private static final List<Beam> BEAMS = new ArrayList<>();
    private static final List<P> PARTS = new ArrayList<>();
    private static final RandomSource RND = RandomSource.create();
    private static ClientLevel lastLevel;

    private ClientVfx() {}

    private static RenderType type(String tex, RenderStateShard.TransparencyStateShard tr) {
        return RenderType.create("dpb_ai_" + tex, DefaultVertexFormat.POSITION_TEX_COLOR, VertexFormat.Mode.QUADS, 1 << 16, false, false,
                RenderType.CompositeState.builder()
                        .setShaderState(SHADER)
                        .setTextureState(new RenderStateShard.TextureStateShard(ResourceLocation.fromNamespaceAndPath(Dpb.VFX_NAMESPACE, "textures/vfx/" + tex + ".png"), false, false))
                        .setTransparencyState(tr)
                        .setCullState(RenderStateShard.NO_CULL)
                        .setWriteMaskState(RenderStateShard.COLOR_WRITE)
                        .setLightmapState(RenderStateShard.NO_LIGHTMAP)
                        .createCompositeState(false));
    }

    public static void init() {
        NeoForge.EVENT_BUS.addListener(ClientVfx::onTick);
        NeoForge.EVENT_BUS.addListener(ClientVfx::onCamera);
        NeoForge.EVENT_BUS.addListener(ClientVfx::onRender);
    }

    // ---------- datos ----------
    private static final class Trail {
        int ent, color, len, miss, tk; float width, orb; boolean dead, seen, comet, sonic;
        final ArrayDeque<Vec3> pts = new ArrayDeque<>();
    }
    private static final class Beam { Vec3 a, b; int color, life, age; float width; }
    /** 2.4.0: impacto 3D. Cada rayo: direccion unitaria, largo, ancho; las rayitas llevan ademas su punto de salida */
    private static final class Impact { Vec3 c; int color, life, age; boolean muzzle; final List<Vec3[]> spikes = new ArrayList<>(); final List<float[]> sz = new ArrayList<>();
        final List<Vec3[]> dashes = new ArrayList<>(); }
    private static final List<Impact> IMPACTS = new ArrayList<>();
    /** 3.1.0: aura animada pegada a una entidad; emisor de nieve debajo de una entidad */
    private static final class Aura { int ent, color, life, age; float size; String tex; }
    private static final class Emit { int ent, life, age; }
    private static final List<Aura> AURAS = new ArrayList<>();
    /** DPB 1.0: anillo de fuego de Set of Fools (uno a la vez): paneles de llama estirados sobre el suelo de cada tramo */
    private static final class FireRing { double x, y, z; float r, h; int color, life, age; int[] ground; }
    private static FireRing fireRing;
    private static final int RING_SEGS = 320;
    /** DPB 1.0, The Final Roar: luz que sale del dragon, temblor de camara y espiral de pilares (RoarSpiral) con el pilar central */
    private static final class Rays { int ent, color, life, age; }
    private static final List<Rays> RAYS = new ArrayList<>();
    private static float shakeAmp; private static int shakeLife, shakeAge, shakeMode;
    private static final class Spiral { double x, y, z, top; int color, life, age; long start; float r; }
    private static Spiral spiral;
    /** zonas de impacto: circulo (hz 0) o rectangulo; se rellenan hasta el impacto y parpadean al final */
    private static final class Zone { double x, y, z; float r, hz; int color, life, age; }
    private static final List<Zone> ZONES = new ArrayList<>();
    /** marcos de luz (cajas o planos); se refrescan desde el datapack: uno nuevo en el mismo sitio sustituye al anterior */
    private static final class Frame { double x0, y0, z0, x1, y1, z1; int color, life, age; }
    private static final List<Frame> FRAMES = new ArrayList<>();
    /** rayos de neon: tramos (x0,y0,z0,x1,y1,z1,ancho) precalculados */
    private static final class Bolt { final List<double[]> segs = new ArrayList<>(); int color, life, age; double x, y, z; }
    private static final List<Bolt> BOLTS = new ArrayList<>();
    /** aros giratorios (discos de obsidiana, ruedas del eye dash) */
    private static final class Spin { int ent, color, life, age, mode; float r, yaw; double x, y, z, ox, oy, oz; }
    private static final List<Spin> SPINS = new ArrayList<>();
    /** haces de luz (VIRTUE-V) */
    private static final class LightBeam { int ent, color, life, age; float w, below, above; }
    private static final List<LightBeam> LIGHTBEAMS = new ArrayList<>();
    /** aura del dragon: modo 1 liberado (rosa), 2 Prime (grande + estela); boost = ticks de destello */
    private static final class DAura { int ent, mode, life, age, boost, boostMax; final java.util.ArrayDeque<Vec3> pts = new java.util.ArrayDeque<>(); }
    private static final List<DAura> DAURAS = new ArrayList<>();
    /** laseres de punteria (torres): final actual (ex) que persigue al objetivo (tx) */
    private static final class Laser { int ent, color, life, age; float w; double ex, ey, ez, ox, oy, oz, tx, ty, tz; boolean init; }
    private static final List<Laser> LASERS = new ArrayList<>();
    /** inscripciones de aparicion en el suelo */
    private static final class Sigil { double x, y, z; float r; int color, life, age, seed; }
    private static final List<Sigil> SIGILS = new ArrayList<>();
    /** Ender Grid: una oleada a la vez */
    private static final class Grid { double o1, o2, top, floor; int variant, hold, fall, color, age; boolean last; }
    /** huellas de ENDER GRID en el suelo (una por oleada): fijas "hold" ticks y luego se apagan en "fade" */
    private static final class Print { List<float[]> segs; int color, hold, fade, age; }
    private static final List<Print> PRINTS = new ArrayList<>();
    private static Grid grid;
    /** jaula de la Chaos Prison */
    private static final class Cage { int ent, color, life, age; float half, lift, spin; }
    private static Cage cage;
    private static final int[] PILLAR_COLS = {0xFFFFFF, 0xFFB8F2, 0xE04CFF, 0x8E24FF, 0xC7A6FF};
    private static final List<Emit> EMITS = new ArrayList<>();
    /** k: 0 brillo, 1 anillo horizontal, 2 humo, 3 chispa (raya en la direccion de la velocidad), 4 destello, 5 casquillo,
     *  2.5.0: 6 rayita fija (de x,y,z a +e), 7 destello plano en el suelo, 8 bolita; delay = ticks sin dibujar al principio */
    private static final class P {
        int k, color, life, age, delay; double x, y, z, vx, vy, vz, ex, ey, ez; float size, grav, drag, spin, rot;
    }

    public static void handle(VfxPayload p) {
        switch (p.kind()) {
            case VfxPayload.TRAIL -> {
                TRAILS.removeIf(t -> t.ent == p.ent());
                Trail t = new Trail();
                t.ent = p.ent(); t.color = p.color(); t.width = p.size(); t.len = Math.max(2, p.life()); t.orb = p.speed();
                TRAILS.add(t);
            }
            case VfxPayload.UNTRAIL -> TRAILS.forEach(t -> { if (t.ent == p.ent()) t.dead = true; });
            case VfxPayload.BEAM -> {
                Beam b = new Beam();
                b.a = new Vec3(p.x(), p.y(), p.z()); b.b = new Vec3(p.x2(), p.y2(), p.z2());
                b.color = p.color(); b.width = p.size(); b.life = Math.max(1, p.life());
                BEAMS.add(b);
            }
            case VfxPayload.IMPACT -> {
                // rayos en cono contra la direccion del disparo (hacia el tirador)
                Impact im = new Impact();
                im.c = new Vec3(p.x(), p.y(), p.z()); im.color = p.color(); im.life = Math.max(2, p.life());
                Vec3 d = new Vec3(p.x2(), p.y2(), p.z2());
                d = d.lengthSqr() < 1e-6 ? new Vec3(0, 0, -1) : d.normalize().scale(-1);
                Vec3 ref = Math.abs(d.y) > 0.95 ? new Vec3(1, 0, 0) : new Vec3(0, 1, 0);
                Vec3 r = d.cross(ref).normalize(), u = r.cross(d).normalize();
                float s = p.size();
                int n = 9;
                for (int i = 0; i < n; i++) {
                    double a = (i + RND.nextDouble() * 0.6) * Math.PI * 2 / n, sp = Math.toRadians(45 + RND.nextDouble() * 30);   // 2.6.0: cono abierto (de frente = estrella)
                    Vec3 dir = d.scale(Math.cos(sp)).add(r.scale(Math.sin(sp) * Math.cos(a))).add(u.scale(Math.sin(sp) * Math.sin(a))).normalize();
                    im.spikes.add(new Vec3[]{dir});
                    im.sz.add(new float[]{s * (0.55f + RND.nextFloat() * 0.45f), s * (0.11f + RND.nextFloat() * 0.06f)});
                }
                for (int i = 0; i < 10; i++) {
                    double a = RND.nextDouble() * Math.PI * 2, sp = Math.toRadians(20 + RND.nextDouble() * 55);
                    Vec3 dir = d.scale(Math.cos(sp)).add(r.scale(Math.sin(sp) * Math.cos(a))).add(u.scale(Math.sin(sp) * Math.sin(a))).normalize();
                    im.dashes.add(new Vec3[]{dir, new Vec3(s * (0.35 + RND.nextDouble() * 0.3), s * (0.5 + RND.nextDouble() * 0.5), 0)});
                }
                if (IMPACTS.size() < 200) IMPACTS.add(im);
                flash(p.x(), p.y(), p.z(), 0xFFFFFF, s * 0.5f, 5);
            }
            case VfxPayload.MUZZLE -> {
                // 2.5.0: fogonazo: lenguas de fuego cortas en cono hacia delante
                Impact im = new Impact();
                im.muzzle = true; im.c = new Vec3(p.x(), p.y(), p.z()); im.color = p.color(); im.life = Math.max(2, p.life());
                Vec3 d = new Vec3(p.x2(), p.y2(), p.z2());
                d = d.lengthSqr() < 1e-6 ? new Vec3(0, 0, 1) : d.normalize();
                Vec3 ref = Math.abs(d.y) > 0.95 ? new Vec3(1, 0, 0) : new Vec3(0, 1, 0);
                Vec3 r = d.cross(ref).normalize(), u = r.cross(d).normalize();
                float s = p.size();
                for (int i = 0; i < 7; i++) {
                    double a = (i + RND.nextDouble() * 0.7) * Math.PI * 2 / 7, sp = Math.toRadians(i == 0 ? 0 : 10 + RND.nextDouble() * 28);
                    Vec3 dir = d.scale(Math.cos(sp)).add(r.scale(Math.sin(sp) * Math.cos(a))).add(u.scale(Math.sin(sp) * Math.sin(a))).normalize();
                    im.spikes.add(new Vec3[]{dir});
                    float ln = i == 0 ? s * 1.3f : s * (0.5f + RND.nextFloat() * 0.5f);
                    im.sz.add(new float[]{ln, s * (0.22f + RND.nextFloat() * 0.1f)});
                }
                IMPACTS.add(im);
                flash(p.x() + d.x * s * 0.3, p.y() + d.y * s * 0.3, p.z() + d.z * s * 0.3, p.color(), s * 1.6f, 4);
                flash(p.x(), p.y(), p.z(), 0xFFFFFF, s * 0.7f, 3);
            }
            case VfxPayload.FIRERING -> {
                FireRing fr = fireRing != null && Math.abs(fireRing.r - p.size()) < 0.01f ? fireRing : new FireRing();
                fr.x = p.x(); fr.y = p.y(); fr.z = p.z(); fr.r = p.size(); fr.h = p.size2(); fr.color = p.color();
                fr.life = fr.age + Math.max(2, p.life());
                fr.ground = null;   // el suelo se vuelve a medir (cambia con el jardin)
                fireRing = fr;
            }
            case VfxPayload.DEATHRAYS -> {
                Rays r = new Rays();
                r.ent = p.ent(); r.color = p.color(); r.life = Math.max(2, p.life());
                RAYS.removeIf(o -> o.ent == r.ent);
                RAYS.add(r);
            }
            case VfxPayload.ZONE -> {
                Zone zn = new Zone();
                zn.x = p.x(); zn.y = p.y(); zn.z = p.z(); zn.r = p.size(); zn.hz = p.size2(); zn.color = p.color(); zn.life = Math.max(2, p.life());
                if (ZONES.size() < 256) ZONES.add(zn);
            }
            case VfxPayload.SIGIL -> {
                Sigil sg = new Sigil();
                sg.x = p.x(); sg.y = p.y(); sg.z = p.z(); sg.r = p.size(); sg.color = p.color(); sg.life = Math.max(10, p.life()); sg.seed = RND.nextInt();
                if (SIGILS.size() < 32) SIGILS.add(sg);
            }
            case VfxPayload.LASER -> {
                Laser lz = null;
                for (Laser o : LASERS) if (o.ent == p.ent()) lz = o;
                if (lz == null) { if (LASERS.size() >= 12) return; lz = new Laser(); lz.ent = p.ent(); LASERS.add(lz); }
                lz.tx = p.x2(); lz.ty = p.y2(); lz.tz = p.z2(); lz.color = p.color(); lz.w = p.size(); lz.life = lz.age + Math.max(2, p.life());
                if (!lz.init) { lz.ex = lz.ox = lz.tx; lz.ey = lz.oy = lz.ty; lz.ez = lz.oz = lz.tz; lz.init = true; }
            }
            case VfxPayload.DRAGONAURA -> {
                DAura da = null;
                for (DAura o : DAURAS) if (o.ent == p.ent()) da = o;
                if (da == null) { if (DAURAS.size() >= 4) return; da = new DAura(); da.ent = p.ent(); DAURAS.add(da); }
                if (p.count() == 3) { da.boost = da.boostMax = Math.max(4, p.life()); }
                else { da.mode = p.count(); da.life = da.age + p.life(); }
            }
            case VfxPayload.LIGHTBEAM -> {
                LightBeam lb = new LightBeam();
                lb.ent = p.ent(); lb.color = p.color(); lb.w = p.size(); lb.below = (float) p.y(); lb.above = (float) p.y2(); lb.life = Math.max(4, p.life());
                if (LIGHTBEAMS.size() < 8) LIGHTBEAMS.add(lb);
                Minecraft mc = Minecraft.getInstance();
                Entity en = mc.level == null ? null : mc.level.getEntity(p.ent());
                if (en != null && mc.player != null) {
                    double d = Math.sqrt(Mth.square(mc.player.getX() - en.getX()) + Mth.square(mc.player.getZ() - en.getZ()));
                    float amp = (float) Math.max(0, 1 - d / 40) * 3.2f;
                    if (amp > shakeAmp * (shakeLife > 0 ? 1 : 0)) { shakeAmp = amp; shakeLife = 26; shakeAge = 0; shakeMode = 0; }
                }
                for (int i = 0; en != null && i < 30; i++) {
                    double a = RND.nextDouble() * Math.PI * 2;
                    P q = add(3, en.getX(), en.getY() + 0.2, en.getZ(), i % 3 == 0 ? 0xFFFFFF : lb.color, 0.09f + RND.nextFloat() * 0.07f, 14 + RND.nextInt(12));
                    q.vx = Math.cos(a) * (0.3 + RND.nextDouble() * 0.4); q.vz = Math.sin(a) * (0.3 + RND.nextDouble() * 0.4); q.vy = 0.1 + RND.nextDouble() * 0.3; q.drag = 0.88f;
                }
            }
            case VfxPayload.SPIN -> {
                Spin sp = null;
                for (Spin o : SPINS) if (o.ent == p.ent()) sp = o;
                if (sp == null) { if (SPINS.size() >= 16) return; sp = new Spin(); sp.ent = p.ent(); sp.x = p.x(); sp.y = p.y(); sp.z = p.z(); SPINS.add(sp); }
                sp.ox = sp.x; sp.oy = sp.y; sp.oz = sp.z; sp.x = p.x(); sp.y = p.y(); sp.z = p.z();
                sp.mode = (int) p.x2(); sp.yaw = (float) Math.toRadians(p.y2() + 90); sp.r = p.size(); sp.color = p.color(); sp.life = sp.age + Math.max(2, p.life());
            }
            case VfxPayload.BOLT -> {
                if (BOLTS.size() < 24) BOLTS.add(boltMake(p.x(), p.y(), p.z(), p.size(), p.color(), p.life(), p.count()));
            }
            case VfxPayload.FRAME -> {
                Frame fr = new Frame();
                fr.x0 = p.x(); fr.y0 = p.y(); fr.z0 = p.z(); fr.x1 = p.x2(); fr.y1 = p.y2(); fr.z1 = p.z2(); fr.color = p.color(); fr.life = Math.max(2, p.life());
                FRAMES.removeIf(o -> o.x0 == fr.x0 && o.y0 == fr.y0 && o.z0 == fr.z0 && o.x1 == fr.x1 && o.y1 == fr.y1 && o.z1 == fr.z1);
                if (FRAMES.size() < 32) FRAMES.add(fr);
            }
            case VfxPayload.GRID -> {
                if (p.size2() <= 0) { grid = null; return; }
                Grid g = new Grid();
                g.o1 = p.x(); g.top = p.y(); g.o2 = p.z(); g.floor = p.y2(); g.variant = p.count(); g.hold = (int) p.size(); g.fall = (int) p.size2(); g.color = p.color(); g.last = p.speed() > 0;
                grid = g;
            }
            case VfxPayload.MUSIC_FADE -> MusicLoops.fade(p.tex(), p.life());
            case VfxPayload.CAGE -> {
                if (p.life() <= 0) { cage = null; return; }
                Cage c = cage != null && cage.ent == p.ent() ? cage : new Cage();
                c.ent = p.ent(); c.half = p.size(); c.lift = (float) p.y(); c.spin = (float) p.x2(); c.color = p.color(); c.life = c.age + p.life();
                cage = c;
            }
            case VfxPayload.GARDEN_MUSIC -> GardenMusic.set(p.size() > 0);
            case VfxPayload.SHAKE -> { shakeAmp = p.size(); shakeLife = Math.max(1, p.life()); shakeAge = 0; shakeMode = p.count(); }
            case VfxPayload.CINEMA -> Cinema.start(p.ent(), p.life());
            case VfxPayload.SPIRAL -> {
                if (p.size() <= 0) { spiral = null; return; }
                Spiral sp = spiral != null ? spiral : new Spiral();
                sp.x = p.x(); sp.y = p.y(); sp.z = p.z(); sp.top = p.y2(); sp.color = p.color(); sp.r = p.size();
                sp.start = p.count(); sp.life = sp.age + p.life();
                spiral = sp;
            }
            case VfxPayload.COMET -> {
                TRAILS.removeIf(t -> t.ent == p.ent());
                Trail t = new Trail();
                t.ent = p.ent(); t.color = p.color(); t.width = p.size(); t.len = Math.max(2, p.life()); t.orb = p.size(); t.comet = true;
                TRAILS.add(t);
            }
            case VfxPayload.BLASTWAVE -> blastwave(p.x(), p.y(), p.z(), p.size());
            case VfxPayload.AURA -> {
                AURAS.removeIf(a -> a.ent == p.ent());
                Aura a = new Aura(); a.ent = p.ent(); a.color = p.color(); a.size = p.size(); a.life = Math.max(1, p.life()); a.tex = p.tex();
                AURAS.add(a);
            }
            case VfxPayload.SNOWFALL -> {
                EMITS.removeIf(a -> a.ent == p.ent());
                Emit a = new Emit(); a.ent = p.ent(); a.life = Math.max(1, p.life());
                EMITS.add(a);
            }
            case VfxPayload.SONIC -> {
                TRAILS.removeIf(t -> t.ent == p.ent());
                Trail t = new Trail();
                t.ent = p.ent(); t.color = p.color(); t.width = 0.09f; t.len = Math.max(2, p.life()); t.orb = p.size(); t.sonic = true;
                TRAILS.add(t);
            }
            case VfxPayload.SONICBURST -> {   // estrella cian doble + 5 ondas + rayitas + marcas sueltas (todo pixelado, grande)
                float s = p.size(); double x = p.x(), y = p.y(), z = p.z();
                add(17, x, y, z, 0x4FF0E0, s * 2.8f, 11);
                add(17, x, y, z, 0xFFFFFF, s * 1.4f, 6);
                for (int i = 0; i < 5; i++) { P q = add(18, x, y, z, i % 2 == 1 ? 0x9FFFF4 : 0x1FB5A8, s * (2.6f + i * 1.5f), 14 + i * 2); q.delay = i * 2; q.life += q.delay; }
                for (int i = 0; i < 24; i++) {
                    P q = add(11, x, y, z, i % 3 == 0 ? 0xFFFFFF : 0x4FF0E0, 0.07f, 8 + RND.nextInt(6));
                    Vec3 d = new Vec3(RND.nextGaussian(), RND.nextGaussian(), RND.nextGaussian()).normalize().scale(s * 0.55 * (0.6 + RND.nextDouble()));
                    q.vx = d.x; q.vy = d.y; q.vz = d.z; q.grav = 0; q.drag = 0.85f;
                }
                for (int i = 0; i < 16; i++) {
                    P q = add(8, x, y, z, 0x1FB5A8, 0.09f, 12 + RND.nextInt(8));
                    Vec3 d = new Vec3(RND.nextGaussian(), RND.nextGaussian(), RND.nextGaussian()).normalize().scale(s * 0.32);
                    q.vx = d.x; q.vy = d.y; q.vz = d.z; q.grav = 0; q.drag = 0.8f;
                }
            }
            case VfxPayload.SNOW -> {   // 3.0.0: nieve del ice breeze: bolitas que caen despacio a lo largo del rayo
                int[] sc = {0xFFFFFF, 0xDFF4FF, 0xA8DCFF};
                for (int i = 0; i < p.count(); i++) {
                    double t = RND.nextDouble();
                    P q = add(15, p.x() + (p.x2() - p.x()) * t + RND.nextGaussian() * 0.12, p.y() + (p.y2() - p.y()) * t + RND.nextGaussian() * 0.12,
                            p.z() + (p.z2() - p.z()) * t + RND.nextGaussian() * 0.12, sc[RND.nextInt(3)], 0.06f + RND.nextFloat() * 0.06f,
                            (int) (p.life() * (0.7 + RND.nextDouble() * 0.6)));
                    q.vx = RND.nextGaussian() * 0.006; q.vz = RND.nextGaussian() * 0.006; q.vy = -0.01 - RND.nextDouble() * 0.015;
                    q.grav = 0.0015f; q.drag = 0.96f; q.delay = RND.nextInt(4); q.life += q.delay;
                }
            }
            case VfxPayload.FLASH -> flash(p.x(), p.y(), p.z(), p.color(), p.size(), p.life());
            case VfxPayload.RING -> ring(p.x(), p.y(), p.z(), p.color(), p.size(), p.life());
            case VfxPayload.SMOKE -> smoke(p.x(), p.y(), p.z(), p.color(), p.size(), p.count(), p.life());
            case VfxPayload.SPARKS -> sparks(p.x(), p.y(), p.z(), p.color(), p.count(), p.speed(), p.life());
            case VfxPayload.BURST -> {
                float s = p.size();
                flash(p.x(), p.y(), p.z(), 0xFFFFFF, s * 1.2f, 8);
                flash(p.x(), p.y(), p.z(), p.color(), s * 2.2f, 14);
                ring(p.x(), p.y() + 0.2, p.z(), p.color(), s * 2.6f, 16);
                smoke(p.x(), p.y(), p.z(), 0x2A2522, s * 0.9f, (int) Mth.clamp(s * 4, 8, 60), 50);
                sparks(p.x(), p.y(), p.z(), p.color(), (int) Mth.clamp(s * 8, 12, 120), s * 0.09f, 26);
            }
            case VfxPayload.SHELLS -> {
                for (int i = 0; i < Math.max(1, p.count()); i++) {
                    P q = add(5, p.x(), p.y(), p.z(), p.color(), 0.32f, p.life() + RND.nextInt(10));
                    double a = RND.nextDouble() * Math.PI * 2, h = p.speed() * (0.4 + RND.nextDouble() * 0.6);
                    q.vx = Math.cos(a) * h; q.vz = Math.sin(a) * h; q.vy = p.speed() * (0.8 + RND.nextDouble() * 0.6);
                    q.grav = 0.05f; q.drag = 0.98f; q.spin = (RND.nextFloat() - 0.5f) * 1.2f; q.rot = RND.nextFloat() * 6.28f;
                }
            }
            case VfxPayload.SPRITE -> {
                Sprite sp = new Sprite();
                sp.x = p.x(); sp.y = p.y(); sp.z = p.z(); sp.dx = p.x2(); sp.dy = p.y2(); sp.dz = p.z2(); sp.color = p.color(); sp.s0 = p.size(); sp.s1 = p.size2();
                sp.life = Math.max(1, p.life()); sp.frames = Math.max(1, p.count()); sp.mode = (int) p.speed(); sp.tex = p.tex();
                sp.rot = RND.nextFloat() * 6.28f;
                if (SPRITES.size() < 500 && !sp.tex.isEmpty()) SPRITES.add(sp);
            }
            default -> {}
        }
    }

    /** imagen propia animada (tira vertical de fotogramas): crece de s0 a s1 (circ out) y se desvanece al final */
    private static final class Sprite { double x, y, z, dx, dy, dz; int color, life, age, frames, mode; float s0, s1, rot; String tex; }
    private static final List<Sprite> SPRITES = new ArrayList<>();
    private static final java.util.Map<String, RenderType> SPRITE_TYPES = new java.util.HashMap<>();

    private static RenderType spriteType(String tex, boolean alpha) { return spriteType(tex, alpha, false); }
    /** 3.1.0: blur = filtro suave (texturas sin pixelar: aura, nieve) */
    private static RenderType spriteType(String tex, boolean alpha, boolean blur) {
        return SPRITE_TYPES.computeIfAbsent(tex + (alpha ? "#a" : "#add") + (blur ? "#b" : ""), k -> RenderType.create("dpb_ai_sp_" + k.replace('#', '_'),
                DefaultVertexFormat.POSITION_TEX_COLOR, VertexFormat.Mode.QUADS, 1 << 14, false, false,
                RenderType.CompositeState.builder()
                        .setShaderState(SHADER)
                        .setTextureState(new RenderStateShard.TextureStateShard(ResourceLocation.fromNamespaceAndPath(Dpb.VFX_NAMESPACE, "textures/vfx/" + tex + ".png"), blur, false))
                        .setTransparencyState(alpha ? RenderStateShard.TRANSLUCENT_TRANSPARENCY : RenderStateShard.LIGHTNING_TRANSPARENCY)
                        .setCullState(RenderStateShard.NO_CULL)
                        .setWriteMaskState(RenderStateShard.COLOR_WRITE)
                        .setLightmapState(RenderStateShard.NO_LIGHTMAP)
                        .createCompositeState(false)));
    }

    private static P add(int k, double x, double y, double z, int color, float size, int life) {
        P q = new P();
        q.k = k; q.x = x; q.y = y; q.z = z; q.color = color; q.size = size; q.life = Math.max(1, life); q.drag = 0.9f;
        if (PARTS.size() < 4000) PARTS.add(q);
        return q;
    }
    private static void flash(double x, double y, double z, int c, float s, int life) { add(4, x, y, z, c, s, life); }
    private static void ring(double x, double y, double z, int c, float s, int life) { add(1, x, y, z, c, s, life); }
    private static void smoke(double x, double y, double z, int c, float s, int n, int life) {
        for (int i = 0; i < n; i++) {
            P q = add(2, x, y, z, c, s * (0.6f + RND.nextFloat() * 0.6f), life + RND.nextInt(Math.max(1, life / 2)));
            double a = RND.nextDouble() * Math.PI * 2, sp = s * 0.05 * (0.4 + RND.nextDouble());
            q.vx = Math.cos(a) * sp; q.vz = Math.sin(a) * sp; q.vy = s * 0.02 * (0.5 + RND.nextDouble());
            q.drag = 0.92f; q.spin = (RND.nextFloat() - 0.5f) * 0.08f; q.rot = RND.nextFloat() * 6.28f;
        }
    }
    private static void sparks(double x, double y, double z, int c, int n, float sp, int life) {
        for (int i = 0; i < n; i++) {
            P q = add(3, x, y, z, c, 0.12f + RND.nextFloat() * 0.1f, life / 2 + RND.nextInt(Math.max(1, life)));
            Vec3 d = new Vec3(RND.nextGaussian(), Math.abs(RND.nextGaussian()) * 0.9 + 0.2, RND.nextGaussian()).normalize().scale(sp * (0.5 + RND.nextDouble()));
            q.vx = d.x; q.vy = d.y; q.vz = d.z; q.grav = 0.03f; q.drag = 0.94f;
        }
    }

    /** 2.5.0: explosion en ondas (referencia del usuario): destello plano blanco, 3 ondas blanca/amarilla/naranja escalonadas,
     *  bolitas que se abren, nubes de humo negro que suben, rayitas amarillas despedidas y llamitas en el suelo (sprite flame) */
    private static void blastwave(double x, double y, double z, float s) {
        P g = add(7, x, y + 0.05, z, 0xFFFFFF, s * 0.9f, 12);
        add(13, x, y + 0.6, z, 0xFFF2C0, s * 1.2f, 6);   // 2.8.0: destello = disco pixelado
        int[] cols = {0xFFFFFF, 0xFFE84A, 0xFF8A1A};
        for (int i = 0; i < 6; i++) { P q = add(9, x, y + 0.1 + i * 0.02, z, cols[i % 3], s * (1.3f + i * 0.35f), 20 + i * 3); q.delay = i * 3; q.life += q.delay; }   // 3.0.0: 6 ondas cuadradas
        for (int i = 0; i < 40; i++) {
            P q = add(8, x, y + 0.15 + RND.nextDouble() * 0.4, z, cols[RND.nextInt(3)], 0.09f + RND.nextFloat() * 0.07f, 18 + RND.nextInt(16));
            double a = RND.nextDouble() * Math.PI * 2, h = s * (0.08 + RND.nextDouble() * 0.14);
            q.vx = Math.cos(a) * h; q.vz = Math.sin(a) * h; q.vy = RND.nextDouble() * 0.05; q.drag = 0.88f; q.delay = RND.nextInt(6); q.life += q.delay;
        }
        for (int i = 0; i < 7; i++) {
            double a = RND.nextDouble() * Math.PI * 2, r = s * RND.nextDouble() * 0.5;
            P q = add(2, x + Math.cos(a) * r, y + 1.0 + RND.nextDouble() * 0.8, z + Math.sin(a) * r, 0x0A0808, s * (1.6f + RND.nextFloat() * 0.9f), 45 + RND.nextInt(20));   // 2.7.0: x1.8
            q.vx = Math.cos(a) * 0.03; q.vz = Math.sin(a) * 0.03; q.vy = 0.05 + RND.nextDouble() * 0.04; q.drag = 0.95f;
            q.spin = (RND.nextFloat() - 0.5f) * 0.06f; q.rot = RND.nextFloat() * 6.28f;
        }
        for (int i = 0; i < 28; i++) {   // 2.7.0: el doble y mas lejos; 2.8.0: cadenas de cuadraditos (k 11)
            P q = add(11, x, y + 0.5, z, 0xFFE84A, 0.09f, 15 + RND.nextInt(30));
            Vec3 d = new Vec3(RND.nextGaussian(), Math.abs(RND.nextGaussian()) * 0.9 + 0.2, RND.nextGaussian()).normalize().scale(s * 0.22f * (0.5 + RND.nextDouble()));
            q.vx = d.x; q.vy = d.y; q.vz = d.z; q.grav = 0.03f; q.drag = 0.94f;
        }
        for (int i = 0; i < 26; i++) {   // 2.7.0: brasas pixeladas que suben y caen rebotando
            P q = add(10, x, y + 0.3, z, cols[RND.nextInt(3)], 0.1f + RND.nextFloat() * 0.08f, 40 + RND.nextInt(30));
            double a = RND.nextDouble() * Math.PI * 2, h = 0.08 + RND.nextDouble() * 0.2;
            q.vx = Math.cos(a) * h; q.vz = Math.sin(a) * h; q.vy = 0.3 + RND.nextDouble() * 0.35;
            q.grav = 0.04f; q.drag = 0.97f; q.delay = RND.nextInt(3);
        }
        int nf = 4 + RND.nextInt(3);
        for (int i = 0; i < nf; i++) {
            double a = (i + RND.nextDouble() * 0.6) * Math.PI * 2 / nf, r = s * (0.5 + RND.nextDouble() * 0.6);
            Sprite sp = new Sprite();
            float fs = 0.35f + RND.nextFloat() * 0.25f;   // 2.7.0: mas pequenas
            sp.x = x + Math.cos(a) * r; sp.y = y + fs * 0.45; sp.z = z + Math.sin(a) * r; sp.color = 0xFFFFFF; sp.s0 = fs * 0.6f; sp.s1 = fs;
            sp.life = 34 + RND.nextInt(16); sp.frames = 8; sp.mode = 6; sp.tex = "flame";
            if (SPRITES.size() < 500) SPRITES.add(sp);
        }
    }

    // ---------- tick ----------
    private static void onTick(ClientTickEvent.Post e) {
        Minecraft mc = Minecraft.getInstance();
        if (mc.level != lastLevel) { fireRing = null; spiral = null; RAYS.clear(); ZONES.clear(); FRAMES.clear(); BOLTS.clear(); SPINS.clear(); LIGHTBEAMS.clear(); DAURAS.clear(); LASERS.clear(); SIGILS.clear(); grid = null; PRINTS.clear(); cage = null; shakeLife = 0; AURAS.clear(); EMITS.clear(); TRAILS.clear(); BEAMS.clear(); PARTS.clear(); SPRITES.clear(); IMPACTS.clear(); lastLevel = mc.level; }
        if (mc.level == null || mc.isPaused()) return;
        for (Iterator<Trail> it = TRAILS.iterator(); it.hasNext(); ) {
            Trail t = it.next();
            Entity en = t.dead ? null : mc.level.getEntity(t.ent);
            // el paquete puede llegar antes que la entidad: espera hasta 2 s
            if (en == null && !t.dead && !t.seen && ++t.miss < 40) continue;
            if (en == null || !en.isAlive()) {
                t.dead = true;
                t.pts.pollLast(); t.pts.pollLast();
                if (t.pts.isEmpty()) it.remove();
                continue;
            }
            t.seen = true;
            t.pts.addFirst(center(en, 1f));
            while (t.pts.size() > t.len) t.pts.pollLast();
            if (t.sonic && t.pts.size() >= 2 && (++t.tk % 2) == 0) {   // onda sculk cada 2 ticks (grande + interior clara), de frente al recorrido
                Vec3 h = t.pts.peekFirst(), mv = h.subtract(t.pts.stream().skip(1).findFirst().get());
                if (mv.lengthSqr() > 0.0025) {
                    Vec3 d = mv.normalize();
                    P q = add(16, h.x, h.y, h.z, 0x1FB5A8, t.orb * 4.4f, 20);
                    q.ex = d.x; q.ey = d.y; q.ez = d.z; q.drag = 1f;
                    P q2 = add(16, h.x, h.y, h.z, 0x9FFFF4, t.orb * 2.6f, 12);
                    q2.ex = d.x; q2.ey = d.y; q2.ez = d.z; q2.drag = 1f;
                }
            }
            if (t.comet && t.pts.size() >= 2) {
                // 2.5.0: humo negro cada 2 ticks y rayitas finas paralelas al recorrido
                Vec3 h = t.pts.peekFirst(), b = t.pts.stream().skip(1).findFirst().get(), mv = h.subtract(b);
                double sp = mv.length();
                if (sp > 0.05) {
                    Vec3 d = mv.scale(1 / sp), ref = Math.abs(d.y) > 0.95 ? new Vec3(1, 0, 0) : new Vec3(0, 1, 0);
                    Vec3 r = d.cross(ref).normalize(), u = r.cross(d).normalize();
                    if ((++t.tk & 1) == 0) {
                        Vec3 c = b.subtract(d.scale(t.orb * 7));   // 2.8.0: mas atras de la cola de la gota
                        P q = add(2, c.x, c.y, c.z, 0x0A0808, t.orb * (1.8f + RND.nextFloat() * 0.9f), 24 + RND.nextInt(12));   // 2.7.0: x1.8
                        q.vx = 0; q.vy = 0.01; q.vz = 0; q.drag = 0.9f; q.spin = (RND.nextFloat() - 0.5f) * 0.05f; q.rot = RND.nextFloat() * 6.28f;
                    }
                    for (int i = 0; i < 2; i++) {
                        double a = RND.nextDouble() * Math.PI * 2, rr = t.orb * (0.7 + RND.nextDouble() * 0.9), back = RND.nextDouble() * sp;
                        Vec3 c = b.subtract(d.scale(back)).add(r.scale(Math.cos(a) * rr)).add(u.scale(Math.sin(a) * rr));
                        double ln = 0.4 + RND.nextDouble() * 0.6;
                        P q = add(6, c.x, c.y, c.z, 0xFF9A2A, 0.05f, 6 + RND.nextInt(6));
                        q.ex = d.x * ln; q.ey = d.y * ln; q.ez = d.z * ln; q.drag = 1f;
                    }
                }
            }
        }
        for (Aura au : AURAS) {   // brasas que suben desde el aura de fuego
            Entity en = mc.level.getEntity(au.ent);
            if (en == null || !au.tex.startsWith("flame") || (au.age & 1) != 0) continue;
            Vec3 c = center(en, 1f);
            double a = RND.nextDouble() * Math.PI * 2, r = au.size * (0.2 + RND.nextDouble() * 0.25);
            P q = add(3, c.x + Math.cos(a) * r, c.y - au.size * 0.3, c.z + Math.sin(a) * r, RND.nextBoolean() ? 0xFF7A1A : 0xFFD04A, 0.06f + RND.nextFloat() * 0.05f, 12 + RND.nextInt(8));
            q.vy = 0.08 + RND.nextDouble() * 0.06; q.vx = Math.cos(a) * 0.02; q.vz = Math.sin(a) * 0.02; q.drag = 0.94f;
        }
        AURAS.removeIf(a -> ++a.age >= a.life || mc.level.getEntity(a.ent) == null);
        if (fireRing != null && ++fireRing.age >= fireRing.life) fireRing = null;
        RAYS.removeIf(r -> ++r.age >= r.life || mc.level.getEntity(r.ent) == null);
        if (shakeLife > 0 && ++shakeAge >= shakeLife) shakeLife = 0;
        if (spiral != null && ++spiral.age >= spiral.life) spiral = null;
        ZONES.removeIf(z -> ++z.age >= z.life + 6);
        FRAMES.removeIf(f -> ++f.age >= f.life);
        BOLTS.removeIf(b -> ++b.age >= b.life);
        SPINS.removeIf(sp -> ++sp.age >= sp.life);
        LIGHTBEAMS.removeIf(lb -> ++lb.age >= lb.life || mc.level.getEntity(lb.ent) == null);
        DAURAS.removeIf(da -> dragonAuraTick(mc, da));
        SIGILS.removeIf(sg -> {
            if (++sg.age >= sg.life) return true;
            if (sg.age < sg.life - 10 && (sg.age & 1) == 0) {
                double a = RND.nextDouble() * Math.PI * 2, r = sg.r * (0.3 + RND.nextDouble() * 0.7);
                P q = add(3, sg.x + Math.cos(a) * r, sg.y + 0.1, sg.z + Math.sin(a) * r, RND.nextInt(3) == 0 ? 0xFFFFFF : sg.color, 0.07f, 14 + RND.nextInt(8));
                q.vy = 0.06 + RND.nextDouble() * 0.05; q.drag = 0.95f;
            }
            return false;
        });
        LASERS.removeIf(lz -> {
            if (++lz.age >= lz.life || mc.level.getEntity(lz.ent) == null) return true;
            lz.ox = lz.ex; lz.oy = lz.ey; lz.oz = lz.ez;
            lz.ex += (lz.tx - lz.ex) * 0.22; lz.ey += (lz.ty - lz.ey) * 0.22; lz.ez += (lz.tz - lz.ez) * 0.22;
            if ((lz.age & 1) == 0) {
                P q = add(3, lz.ex, lz.ey, lz.ez, lz.age % 4 == 0 ? 0xFFFFFF : lz.color, 0.07f, 8);
                q.vx = RND.nextGaussian() * 0.06; q.vy = 0.05 + RND.nextDouble() * 0.06; q.vz = RND.nextGaussian() * 0.06; q.drag = 0.9f;
            }
            return false;
        });
        for (Spin sp : SPINS) spinTick(mc, sp);
        if (cage != null && (++cage.age >= cage.life || mc.level.getEntity(cage.ent) == null)) cage = null;
        if (grid != null && ++grid.age == grid.hold + grid.fall + 1) gridLand(mc, grid);
        if (grid != null && grid.age > grid.hold + grid.fall + 3) grid = null;
        PRINTS.removeIf(pr -> ++pr.age >= pr.hold + pr.fade);
        if (fireRing != null) ringTick(mc, fireRing);
        for (Iterator<Emit> it = EMITS.iterator(); it.hasNext(); ) {   // 3.1.0: nevada debajo de la entidad
            Emit em = it.next();
            Entity en = mc.level.getEntity(em.ent);
            if (++em.age >= em.life || en == null || !en.isAlive()) { it.remove(); continue; }
            for (int i = 0; i < 2; i++) {
                double a = RND.nextDouble() * Math.PI * 2, r = Math.sqrt(RND.nextDouble()) * 0.35;
                P q = add(15, en.getX() + Math.cos(a) * r, en.getY() + 0.1, en.getZ() + Math.sin(a) * r, RND.nextInt(3) == 0 ? 0xCDEBFF : 0xFFFFFF,
                        0.05f + RND.nextFloat() * 0.05f, 30 + RND.nextInt(20));
                q.vx = RND.nextGaussian() * 0.005; q.vz = RND.nextGaussian() * 0.005; q.vy = -0.02 - RND.nextDouble() * 0.02; q.grav = 0.001f; q.drag = 0.97f;
            }
        }
        BEAMS.removeIf(b -> ++b.age >= b.life);
        IMPACTS.removeIf(b -> ++b.age >= b.life);
        SPRITES.removeIf(sp -> ++sp.age >= sp.life);
        for (Iterator<P> it = PARTS.iterator(); it.hasNext(); ) {
            P q = it.next();
            if (++q.age >= q.life) { it.remove(); continue; }
            if (q.k == 5 || (q.k == 10 && q.age >= q.delay)) { shellMove(mc, q); continue; }   // 2.7.0: brasas (k 10) con la fisica de los casquillos
            if (q.age < q.delay) continue;
            q.x += q.vx; q.y += q.vy; q.z += q.vz;
            q.vx *= q.drag; q.vy = q.vy * q.drag - q.grav; q.vz *= q.drag;
            q.rot += q.spin;
        }
    }

    /** casquillo: gravedad, rebote en la cara de arriba de los bloques (45 %) y rozamiento; quieto cuando ya casi no bota */
    private static void shellMove(Minecraft mc, P q) {
        q.vy -= q.grav;
        double nx = q.x + q.vx, ny = q.y + q.vy, nz = q.z + q.vz;
        net.minecraft.core.BlockPos bp = net.minecraft.core.BlockPos.containing(nx, ny, nz);
        var shape = mc.level.getBlockState(bp).getCollisionShape(mc.level, bp);
        if (!shape.isEmpty()) {
            double top = bp.getY() + shape.max(net.minecraft.core.Direction.Axis.Y);
            if (q.vy < 0 && q.y >= top - 0.05) {          // cae encima: rebota
                ny = top + 0.01;
                q.vy = Math.abs(q.vy) < 0.12 ? 0 : -q.vy * 0.45;
                q.vx *= 0.55; q.vz *= 0.55; q.spin *= 0.5f;
                if (q.vy == 0) { q.grav = 0; q.spin = 0; q.vx *= 0.5; q.vz *= 0.5; }
            } else {                                      // pared: rebota de lado
                nx = q.x; nz = q.z; q.vx *= -0.4; q.vz *= -0.4;
            }
        } else if (q.grav == 0) {
            q.grav = 0.05f;                               // se quedo sin suelo
        }
        q.x = nx; q.y = ny; q.z = nz;
        q.vx *= q.drag; q.vz *= q.drag;
        q.rot += q.spin;
    }

    private static Vec3 center(Entity e, float pt) { return e.getPosition(pt).add(0, e.getBbHeight() * 0.5, 0); }

    // ---------- dibujo ----------
    private static void onRender(RenderLevelStageEvent e) {
        if (e.getStage() != RenderLevelStageEvent.Stage.AFTER_PARTICLES) return;
        if (TRAILS.isEmpty() && BEAMS.isEmpty() && PARTS.isEmpty() && SPRITES.isEmpty() && IMPACTS.isEmpty() && fireRing == null && RAYS.isEmpty() && spiral == null && ZONES.isEmpty() && FRAMES.isEmpty() && BOLTS.isEmpty() && SPINS.isEmpty() && LIGHTBEAMS.isEmpty() && DAURAS.isEmpty() && LASERS.isEmpty() && SIGILS.isEmpty() && grid == null && PRINTS.isEmpty() && cage == null) return;
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) return;
        Camera cam = e.getCamera();
        Vec3 cp = cam.getPosition();
        float pt = e.getPartialTick().getGameTimeDeltaPartialTick(false);
        Matrix4f m = e.getPoseStack() != null ? e.getPoseStack().last().pose() : new Matrix4f();
        MultiBufferSource.BufferSource bs = mc.renderBuffers().bufferSource();
        Vector3f left = cam.getLeftVector(), up = cam.getUpVector();

        // estelas y rayos
        VertexConsumer vc = bs.getBuffer(T_TRAIL);
        for (Trail t : TRAILS) {
            List<Vec3> pts = new ArrayList<>(t.pts.size() + 1);
            Entity en = t.dead ? null : mc.level.getEntity(t.ent);
            if (en != null) pts.add(center(en, pt));
            pts.addAll(t.pts);
            float fade = t.dead ? 0.6f : 1f;
            if (t.comet) continue;   // 2.6.0: la gota la dibuja la textura drop (abajo)
            if (t.sonic) { ribbon(vc, m, cp, pts, t.width, 0xFFFFFF, fade * 0.9f, true); continue; }   // 3.1.0: linea blanca
            ribbon(vc, m, cp, pts, t.width, t.color, fade, true);
            ribbon(vc, m, cp, pts, t.width * 0.4f, mix(t.color, 0xFFFFFF, 0.75f), fade, true);
        }
        for (Beam b : BEAMS) {
            float f = (b.age + pt) / b.life, a = 1f - f, w = b.width * (1f - f * f);
            List<Vec3> pts = List.of(b.a, b.b);
            ribbon(vc, m, cp, pts, w, b.color, a, false);
            ribbon(vc, m, cp, pts, w * 0.35f, mix(b.color, 0xFFFFFF, 0.8f), a, false);
        }
        for (P q : PARTS) if (q.k == 3) spark(vc, m, cp, q, pt);
        for (P q : PARTS) {   // 2.9.0: ondas de BLAST = cuadrados perfectos de linea fina (alineados con los bloques) que se expanden
            if (q.k != 9 || q.age < q.delay) continue;
            float f = (q.age - q.delay + pt) / (q.life - q.delay);
            double r = q.size * (0.12 + 0.88 * Math.sqrt(1 - (1 - f) * (1 - f))), ex = 0.035;
            float al = (1f - f) * (1f - f * 0.3f);
            double[][] cs = {{-1, -1}, {1, -1}, {1, 1}, {-1, 1}};
            for (int j = 0; j < 4; j++) {
                double[] c0 = cs[j], c1 = cs[(j + 1) % 4];
                double dx = (c1[0] - c0[0]) * 0.5, dz = (c1[1] - c0[1]) * 0.5;   // direccion del lado (unidad)
                Vec3 p0 = new Vec3(q.x + c0[0] * r - dx * ex, q.y, q.z + c0[1] * r - dz * ex);
                Vec3 p1 = new Vec3(q.x + c1[0] * r + dx * ex, q.y, q.z + c1[1] * r + dz * ex);
                ribbon(vc, m, cp, List.of(p0, p1), 0.07f, q.color, al, false);
            }
        }
        for (P q : PARTS) {   // 2.5.0: rayitas fijas de la estela del cometa
            if (q.k != 6) continue;
            float f = (q.age + pt) / q.life;
            Vec3 a0 = new Vec3(q.x, q.y, q.z);
            ribbon(vc, m, cp, List.of(a0, a0.add(q.ex, q.ey, q.ez)), q.size, q.color, 1f - f, false);
        }
        // 2.4.0: impactos 3D (cintas que miran a la camara alrededor de su eje: se ven desde cualquier lado)
        for (Impact im : IMPACTS) {
            float f = Math.min(1f, (im.age + pt) / im.life);
            float grow = 1f - (float) Math.pow(1 - Math.min(1f, f / 0.3f), 3);           // salen de la punta
            float hol = f < 0.45f ? 0f : (float) Math.pow((f - 0.45f) / 0.55f, 1.5);      // se vacian desde la punta
            float a = f < 0.7f ? 1f : 1f - (f - 0.7f) / 0.3f;
            for (int i = 0; i < im.spikes.size(); i++) {
                Vec3 dir = im.spikes.get(i)[0]; float len = im.sz.get(i)[0] * grow, w = im.sz.get(i)[1] * (1f - hol * 0.6f);
                if (len < 0.02f) continue;
                Vec3 p0 = im.c.add(dir.scale(len * hol)), p1 = im.c.add(dir.scale(len));
                if (im.muzzle) {   // 2.5.0: fogonazo naranja / amarillo / blanco
                    float g2 = 1f - (float) Math.pow(1 - Math.min(1f, f / 0.2f), 3), aa = f < 0.35f ? 1f : 1f - (f - 0.35f) / 0.65f;
                    Vec3 q1 = im.c.add(dir.scale(im.sz.get(i)[0] * g2));
                    float ww = im.sz.get(i)[1];
                    ribbon(vc, m, cp, List.of(im.c, im.c.lerp(q1, 0.4), q1), ww * 2.4f, im.color, aa, true);
                    ribbon(vc, m, cp, List.of(im.c, im.c.lerp(q1, 0.4), q1), ww * 1.3f, 0xFFE84A, aa, true);
                    ribbon(vc, m, cp, List.of(im.c, im.c.lerp(q1, 0.4), q1), ww * 0.5f, 0xFFFFFF, aa, true);
                    continue;
                }
                ribbon(vc, m, cp, List.of(p0, p0.lerp(p1, 0.35), p1), w * 2f, im.color, a, true);
                ribbon(vc, m, cp, List.of(p0, p0.lerp(p1, 0.35), p1), w * 0.8f, mix(im.color, 0xFFFFFF, 0.7f), a, true);
            }
            if (f > 0.1f) for (Vec3[] ds : im.dashes) {
                Vec3 dir = ds[0]; double st = ds[1].x + ds[1].y * f, ln = ds[1].y * 0.35 * (1 - f * 0.5);
                Vec3 p0 = im.c.add(dir.scale(st)), p1 = im.c.add(dir.scale(st + ln));
                ribbon(vc, m, cp, List.of(p0, p1), 0.06f, mix(im.color, 0xFFFFFF, 0.3f), a, false);
            }
        }

        // orbes, destellos
        vc = bs.getBuffer(T_GLOW);
        for (Trail t : TRAILS) {
            if (t.orb <= 0 || t.dead) continue;
            Entity en = mc.level.getEntity(t.ent);
            if (en == null) continue;
            Vec3 c = center(en, pt).subtract(cp);
            float pulse = 1f + 0.08f * Mth.sin((mc.level.getGameTime() + pt) * 0.6f);
            if (t.comet || t.sonic) continue;
            billboard(vc, m, c, left, up, t.orb * pulse, 0, t.color, 0.9f);
            billboard(vc, m, c, left, up, t.orb * 0.45f * pulse, 0, 0xFFFFFF, 0.9f);
        }
        for (P q : PARTS) {
            if (q.k != 4 && q.k != 0) continue;
            float f = (q.age + pt) / q.life;
            float s = q.size * (float) Math.sqrt(1 - (1 - f) * (1 - f));   // circ out
            billboard(vc, m, pos(q, pt, cp), left, up, s, 0, q.color, 1f - f);
            billboard(vc, m, pos(q, pt, cp), left, up, s * 0.4f, 0, 0xFFFFFF, (1f - f) * 0.8f);
        }

        // anillos horizontales
        vc = bs.getBuffer(T_RING);
        for (P q : PARTS) {
            if (q.k != 1 || q.age < q.delay) continue;
            float f = (q.age - q.delay + pt) / (q.life - q.delay);
            float s = q.size * (float) Math.sqrt(1 - (1 - f) * (1 - f));
            flat(vc, m, pos(q, pt, cp), s, q.color, (1f - f) * (1f - f));
        }

        // humo (mezcla normal)
        vc = bs.getBuffer(T_SMOKE);
        for (P q : PARTS) {
            if (q.k != 2 || (q.color & 0xFFFFFF) < 0x303030) continue;   // 2.7.0: el humo negro va aparte (pixelado)
            float f = (q.age + pt) / q.life;
            float s = q.size * (0.5f + f);
            float a = f < 0.15f ? f / 0.15f : 1f - (f - 0.15f) / 0.85f;
            billboard(vc, m, pos(q, pt, cp), left, up, s, q.rot + q.spin * pt, q.color, (q.color & 0xFFFFFF) < 0x303030 ? Math.min(1f, a * 1.6f) : a * 0.75f);   // 2.6.0: humo negro opaco
        }
        // 2.7.0: humo negro con textura de nube pixelada (smoke_px, sin giro) y brasas (px)
        VertexConsumer pc = bs.getBuffer(spriteType("smoke_px", true));
        for (P q : PARTS) {
            if (q.k != 2 || (q.color & 0xFFFFFF) >= 0x303030) continue;
            float f = (q.age + pt) / q.life;
            float a = f < 0.12f ? f / 0.12f : 1f - (f - 0.12f) / 0.88f;
            billboardUV(pc, m, pos(q, pt, cp), left, up, q.size * (0.6f + f * 0.8f), q.color, Math.min(1f, a * 1.5f) * 0.25f);   // 2.8.0: 75 % menos opaco
        }
        VertexConsumer ec = bs.getBuffer(spriteType("px", false));
        for (P q : PARTS) {
            if (q.k != 10 || q.age < q.delay) continue;
            float f = (q.age + pt) / q.life;
            Vec3 c = q.grav == 0 && q.vy == 0 ? new Vec3(q.x - cp.x, q.y + 0.05 - cp.y, q.z - cp.z) : pos(q, pt, cp);
            billboardUV(ec, m, c, left, up, q.size, q.color, f < 0.7f ? 1f : 1f - (f - 0.7f) / 0.3f);
        }
        // 2.8.0: explosion pixelada: bolitas cuadradas (k 8), chispas en cadena (k 11); 2.9.0: las ondas (k 9) son cuadrados de linea fina (arriba)
        for (P q : PARTS) {
            if (q.age < q.delay) continue;
            float f = (q.age - q.delay + pt) / (q.life - q.delay);
            if (q.k == 8) {
                billboardUV(ec, m, pos(q, pt, cp), left, up, q.size * 1.2f, q.color, f < 0.6f ? 1f : 1f - (f - 0.6f) / 0.4f);
            } else if (q.k == 11) {
                Vec3 h = pos(q, pt, cp), dv = new Vec3(q.vx, q.vy, q.vz);
                double l = dv.length();
                if (l < 1e-4) continue;
                dv = dv.scale(0.1 / l);
                for (int j = 0; j < 4; j++) billboardUV(ec, m, h.subtract(dv.scale(j)), left, up, q.size, q.color, (1f - f) * (1f - j * 0.2f));
            }
        }
        VertexConsumer dk = bs.getBuffer(spriteType("disc_px", false));
        for (P q : PARTS) {   // 2.8.0: destellos de disco pixelado: plano en el suelo (k 7) y de frente (k 13)
            if (q.k != 7 && q.k != 13) continue;
            float f = (q.age + pt) / q.life;
            if (q.k == 7) {
                float sz = q.size * (0.6f + 0.4f * (float) Math.sqrt(f));
                flat(dk, m, pos(q, pt, cp), sz, q.color, (1f - f) * (1f - f));
                flat(dk, m, pos(q, pt, cp).add(0, 0.01, 0), sz * 0.6f, 0xFFFFFF, (1f - f));
            } else {
                billboardUV(dk, m, pos(q, pt, cp), left, up, q.size * (float) Math.sqrt(1 - (1 - f) * (1 - f)), q.color, 1f - f);
            }
        }
        // 3.1.0: nieve suave (k 15, sin pixelar)
        VertexConsumer snw = bs.getBuffer(spriteType("snow_dot", true, true));
        for (P q : PARTS) {
            if (q.k != 15 || q.age < q.delay) continue;
            float f = (q.age + pt) / q.life;
            billboardUV(snw, m, pos(q, pt, cp), left, up, q.size, q.color, f < 0.7f ? 0.95f : 0.95f * (1f - (f - 0.7f) / 0.3f));
        }
        // 3.1.0: SONIC: bola pixelada, estrella, ondas de cara a la camara (k 18) y ondas sculk de frente al recorrido (k 16)
        VertexConsumer so = bs.getBuffer(spriteType("sonic_orb", false));
        for (Trail t : TRAILS) {
            if (!t.sonic || t.dead) continue;
            Entity en = mc.level.getEntity(t.ent);
            if (en != null) billboardUV(so, m, center(en, pt).subtract(cp), left, up, t.orb * 2f, 0xFFFFFF, 1f);
        }
        VertexConsumer st = bs.getBuffer(spriteType("sonic_star", false));
        for (P q : PARTS) {
            if (q.k != 17) continue;
            float f = (q.age + pt) / q.life;
            billboardUV(st, m, pos(q, pt, cp), left, up, q.size * (0.5f + 0.5f * (float) Math.sqrt(f)), q.color, 1f - f * f);
        }
        VertexConsumer rp = bs.getBuffer(spriteType("ring_px", false));
        for (P q : PARTS) {
            if ((q.k != 16 && q.k != 18) || q.age < q.delay) continue;
            float f = (q.age - q.delay + pt) / (q.life - q.delay), a = (1f - f) * (1f - f * 0.4f);
            float sz = q.size * (0.35f + 0.65f * (float) Math.sqrt(1 - (1 - f) * (1 - f)));
            if (q.k == 18) { billboardUV(rp, m, pos(q, pt, cp), left, up, sz, q.color, a); continue; }
            Vec3 d = new Vec3(q.ex, q.ey, q.ez), ref = Math.abs(d.y) > 0.95 ? new Vec3(1, 0, 0) : new Vec3(0, 1, 0);
            Vec3 r = d.cross(ref).normalize(), u = r.cross(d).normalize();
            billboardUV(rp, m, pos(q, pt, cp), r.toVector3f(), u.toVector3f(), sz, q.color, a);
        }
        // 3.1.0: auras (de cara a la camara, ovaladas, fotogramas en tira vertical de 8)
        for (Aura au : AURAS) {
            Entity en = mc.level.getEntity(au.ent);
            if (en == null) continue;
            VertexConsumer av = bs.getBuffer(spriteType(au.tex, false, true));
            Vec3 c = center(en, pt).subtract(cp);
            float t = au.age + pt, a = Math.min(1f, t / 6f) * Math.min(1f, (au.life - t) / 6f);
            int fr = (int) (t / 2) % 8;
            float v0 = fr / 8f, v1 = (fr + 1) / 8f, w = au.size * 0.5f, h = au.size * 0.625f;
            v(av, m, c.x - left.x() * w - up.x() * h, c.y - left.y() * w - up.y() * h, c.z - left.z() * w - up.z() * h, 1, v1, au.color, a);
            v(av, m, c.x + left.x() * w - up.x() * h, c.y + left.y() * w - up.y() * h, c.z + left.z() * w - up.z() * h, 0, v1, au.color, a);
            v(av, m, c.x + left.x() * w + up.x() * h, c.y + left.y() * w + up.y() * h, c.z + left.z() * w + up.z() * h, 0, v0, au.color, a);
            v(av, m, c.x - left.x() * w + up.x() * h, c.y - left.y() * w + up.y() * h, c.z - left.z() * w + up.z() * h, 1, v0, au.color, a);
            if (!au.tex.startsWith("flame")) continue;
            // volumen: 3 planos verticales cruzados que giran despacio, con otro fotograma cada uno
            for (int k = 0; k < 3; k++) {
                double ang = t * 0.04 + k * Math.PI / 3;
                float lx = (float) Math.cos(ang) * w * 0.85f, lz = (float) Math.sin(ang) * w * 0.85f, hh = h * 1.05f;
                int f2 = (fr + 3 + k * 2) % 8; float u0 = f2 / 8f, u1 = (f2 + 1) / 8f, pa = a * 0.6f;
                v(av, m, c.x - lx, c.y - hh, c.z - lz, 1, u1, au.color, pa);
                v(av, m, c.x + lx, c.y - hh, c.z + lz, 0, u1, au.color, pa);
                v(av, m, c.x + lx, c.y + hh, c.z + lz, 0, u0, au.color, pa);
                v(av, m, c.x - lx, c.y + hh, c.z - lz, 1, u0, au.color, pa);
            }
        }
        // casquillos (rectangulo que gira en el plano de la camara)
        vc = bs.getBuffer(T_SHELL);
        for (P q : PARTS) {
            if (q.k != 5) continue;
            float f = (q.age + pt) / q.life;
            float a = f < 0.75f ? 1f : 1f - (f - 0.75f) / 0.25f;
            Vec3 c = q.grav == 0 && q.vy == 0 ? new Vec3(q.x - cp.x, q.y + 0.02 - cp.y, q.z - cp.z) : pos(q, pt, cp);
            float r = q.rot + q.spin * pt, hl = q.size * 0.5f, hw = q.size * 0.13f;
            float cs = Mth.cos(r), sn = Mth.sin(r);
            double lx = (left.x() * cs + up.x() * sn) * hl, ly = (left.y() * cs + up.y() * sn) * hl, lz = (left.z() * cs + up.z() * sn) * hl;
            double ux = (up.x() * cs - left.x() * sn) * hw, uy = (up.y() * cs - left.y() * sn) * hw, uz = (up.z() * cs - left.z() * sn) * hw;
            v(vc, m, c.x - lx - ux, c.y - ly - uy, c.z - lz - uz, 0, 1, q.color, a);
            v(vc, m, c.x + lx - ux, c.y + ly - uy, c.z + lz - uz, 1, 1, q.color, a);
            v(vc, m, c.x + lx + ux, c.y + ly + uy, c.z + lz + uz, 1, 0, q.color, a);
            v(vc, m, c.x - lx + ux, c.y - ly + uy, c.z - lz + uz, 0, 0, q.color, a);
        }
        // sprites (una textura por tipo)
        for (Sprite sp : SPRITES) {
            float f = Math.min(1f, (sp.age + pt) / sp.life);
            float sz = Mth.lerp((float) Math.sqrt(1 - (1 - f) * (1 - f)), sp.s0, sp.s1);
            float a = f < 0.6f ? 1f : 1f - (f - 0.6f) / 0.4f;
            int fr = Math.min(sp.frames - 1, (int) (f * sp.frames));
            float v0 = (float) fr / sp.frames, v1 = (float) (fr + 1) / sp.frames;
            VertexConsumer sc = bs.getBuffer(spriteType(sp.tex, sp.mode == 2 || sp.mode == 3 || sp.mode == 5));
            Vec3 c = new Vec3(sp.x - cp.x, sp.y - cp.y, sp.z - cp.z);
            float h = sz * 0.5f;
            if (sp.mode == 6) {
                // 2.6.0: llamita 3D = 3 planos verticales cruzados (como el fuego vanilla), base en el suelo
                for (int k = 0; k < 3; k++) {
                    float an = sp.rot + k * (float) Math.PI / 3;
                    double ax = Mth.cos(an) * h, az = Mth.sin(an) * h;
                    v(sc, m, c.x - ax, c.y - h, c.z - az, 0, v1, sp.color, a);
                    v(sc, m, c.x + ax, c.y - h, c.z + az, 1, v1, sp.color, a);
                    v(sc, m, c.x + ax, c.y + h, c.z + az, 1, v0, sp.color, a);
                    v(sc, m, c.x - ax, c.y + h, c.z - az, 0, v0, sp.color, a);
                }
            } else if (sp.mode == 4 || sp.mode == 5) {
                // 2.3.0: plano perpendicular a la direccion (dx,dy,dz), girado sp.rot; no mira a la camara
                Vec3 d = new Vec3(sp.dx, sp.dy, sp.dz);
                if (d.lengthSqr() < 1e-6) d = new Vec3(0, 0, 1);
                d = d.normalize();
                Vec3 ref = Math.abs(d.y) > 0.95 ? new Vec3(1, 0, 0) : new Vec3(0, 1, 0);
                Vec3 r = d.cross(ref).normalize(), u = r.cross(d).normalize();
                float cs = Mth.cos(sp.rot), sn = Mth.sin(sp.rot);
                Vec3 a1 = r.scale(cs).add(u.scale(sn)).scale(h), a2 = u.scale(cs).subtract(r.scale(sn)).scale(h);
                v(sc, m, c.x - a1.x - a2.x, c.y - a1.y - a2.y, c.z - a1.z - a2.z, 0, v1, sp.color, a);
                v(sc, m, c.x + a1.x - a2.x, c.y + a1.y - a2.y, c.z + a1.z - a2.z, 1, v1, sp.color, a);
                v(sc, m, c.x + a1.x + a2.x, c.y + a1.y + a2.y, c.z + a1.z + a2.z, 1, v0, sp.color, a);
                v(sc, m, c.x - a1.x + a2.x, c.y - a1.y + a2.y, c.z - a1.z + a2.z, 0, v0, sp.color, a);
            } else if (sp.mode == 1 || sp.mode == 3) {
                float cs = Mth.cos(sp.rot) * h, sn = Mth.sin(sp.rot) * h;
                v(sc, m, c.x - cs + sn, c.y, c.z - sn - cs, 0, v0, sp.color, a);
                v(sc, m, c.x + cs + sn, c.y, c.z + sn - cs, 1, v0, sp.color, a);
                v(sc, m, c.x + cs - sn, c.y, c.z + sn + cs, 1, v1, sp.color, a);
                v(sc, m, c.x - cs - sn, c.y, c.z - sn + cs, 0, v1, sp.color, a);
            } else {
                v(sc, m, c.x - left.x() * h - up.x() * h, c.y - left.y() * h - up.y() * h, c.z - left.z() * h - up.z() * h, 1, v1, sp.color, a);
                v(sc, m, c.x + left.x() * h - up.x() * h, c.y + left.y() * h - up.y() * h, c.z + left.z() * h - up.z() * h, 0, v1, sp.color, a);
                v(sc, m, c.x + left.x() * h + up.x() * h, c.y + left.y() * h + up.y() * h, c.z + left.z() * h + up.z() * h, 0, v0, sp.color, a);
                v(sc, m, c.x - left.x() * h + up.x() * h, c.y - left.y() * h + up.y() * h, c.z - left.z() * h + up.z() * h, 1, v0, sp.color, a);
            }
        }
        if (fireRing != null) ringDraw(bs, m, cp, fireRing, pt);
        if (!RAYS.isEmpty()) raysDraw(bs, m, cp, mc, pt);
        if (spiral != null) spiralDraw(bs, m, cp, mc, pt);
        if (!ZONES.isEmpty()) zonesDraw(bs, m, cp, pt);
        if (!FRAMES.isEmpty()) framesDraw(bs, m, cp, pt);
        if (!BOLTS.isEmpty()) boltsDraw(bs, m, cp, pt);
        if (!SPINS.isEmpty()) spinsDraw(bs, m, cp, mc, pt);
        if (!LIGHTBEAMS.isEmpty()) lightBeamsDraw(bs, m, cp, mc, pt);
        if (!DAURAS.isEmpty()) dragonAurasDraw(bs, m, cp, mc, left, up, pt);
        if (!LASERS.isEmpty()) lasersDraw(bs, m, cp, mc, pt);
        if (!SIGILS.isEmpty()) sigilsDraw(bs, m, cp, left, up, pt);
        if (grid != null) gridDraw(bs, m, cp, pt);
        if (!PRINTS.isEmpty()) printsDraw(bs, m, cp, pt);
        if (cage != null) cageDraw(bs, m, cp, mc, pt);
        // 2.6.0: proyectil cometa = una textura de gota (drop) a lo largo del movimiento, de cara a la camara alrededor del eje;
        // visto de frente se funde con la cabeza redonda (drop_head) para que no desaparezca
        bs.endBatch(spriteType("smoke_px", true));   // 2.8.0: el humo se dibuja antes: la gota queda encima
        bs.endBatch(T_SMOKE);
        for (Trail t : TRAILS) {
            if (!t.comet || t.dead || t.pts.size() < 2) continue;
            Entity en = mc.level.getEntity(t.ent);
            if (en == null) continue;
            Vec3 hd = center(en, pt), mv = t.pts.peekFirst().subtract(t.pts.stream().skip(1).findFirst().get());
            if (mv.lengthSqr() < 1e-6) continue;
            Vec3 d = mv.normalize(), c = hd.subtract(cp);
            double dl = c.length();
            float k = dl < 1e-4 ? 1f : (float) Math.abs(d.dot(c.scale(1 / dl)));
            float W = t.orb * 2.4f, L = W * 4f;   // 3.0.0: cola el doble de larga (textura 16x64)
            Vec3 side = d.cross(c);
            side = side.lengthSqr() < 1e-8 ? new Vec3(0, 1, 0) : side.normalize().scale(W * 0.5);
            Vec3 fr = c.add(d.scale(W * 0.5)), bk = fr.subtract(d.scale(L));
            float ad = Mth.clamp((1f - k) * 3f, 0f, 1f);
            VertexConsumer dc = bs.getBuffer(spriteType("drop", true));
            v(dc, m, fr.x - side.x, fr.y - side.y, fr.z - side.z, 0, 0, 0xFFFFFF, ad);
            v(dc, m, fr.x + side.x, fr.y + side.y, fr.z + side.z, 1, 0, 0xFFFFFF, ad);
            v(dc, m, bk.x + side.x, bk.y + side.y, bk.z + side.z, 1, 1, 0xFFFFFF, ad);
            v(dc, m, bk.x - side.x, bk.y - side.y, bk.z - side.z, 0, 1, 0xFFFFFF, ad);
            float ah = Mth.clamp((k - 0.55f) * 3f, 0f, 1f);
            if (ah > 0) billboardUV(bs.getBuffer(spriteType("drop_head", true)), m, c, left, up, W, 0xFFFFFF, ah);
        }
        bs.endBatch();
        bs.endBatch(T_TRAIL);
        bs.endBatch(T_GLOW);
        bs.endBatch(T_RING);
        bs.endBatch(T_SMOKE);
    }

    // ---------- The Final Roar ----------
    /** Temblor: giro de camara que se calma con el tiempo. */
    private static void onCamera(net.neoforged.neoforge.client.event.ViewportEvent.ComputeCameraAngles e) {
        if (shakeLife <= 0) return;
        float t = shakeAge + (float) e.getPartialTick(), f = Math.min(1f, t / shakeLife);
        // 0: fuerte y se calma | 1: crece hasta el final | 2: terremoto: lento, entra y sale suave
        float a = shakeMode == 1 ? shakeAmp * f * f : shakeMode == 2 ? shakeAmp * Mth.sin(f * Mth.PI) : shakeAmp * (1 - f) * (1 - f);
        float sp = shakeMode == 2 ? 0.35f : 1f;
        e.setPitch(e.getPitch() + Mth.sin(t * 2.3f * sp) * a);
        e.setYaw(e.getYaw() + Mth.sin(t * 1.7f * sp + 1.3f) * a);
        e.setRoll(e.getRoll() + Mth.sin(t * 3.1f * sp + 0.7f) * a * 0.8f);
    }

    /** Rayos de luz que salen del cuerpo, como cuando muere el dragon: crecen, giran despacio y se apagan al final. */
    private static void raysDraw(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, Minecraft mc, float pt) {
        VertexConsumer vc = bs.getBuffer(spriteType("px", false));
        for (Rays r : RAYS) {
            Entity en = mc.level.getEntity(r.ent);
            if (en == null) continue;
            Vec3 c = center(en, pt).subtract(cp);
            float t = r.age + pt, f = t / r.life, grow = Math.min(1f, f * 2.5f), fade = f > 0.8f ? (1 - f) / 0.2f : 1f;
            RandomSource rs = RandomSource.create(r.ent * 31L);
            for (int i = 0; i < 40; i++) {
                double yaw = rs.nextDouble() * Math.PI * 2 + t * 0.01 * (rs.nextDouble() - 0.5), pit = Math.asin(rs.nextDouble() * 2 - 1);
                Vec3 d = new Vec3(Math.cos(pit) * Math.cos(yaw), Math.sin(pit), Math.cos(pit) * Math.sin(yaw));
                double len = (6 + rs.nextDouble() * 14) * grow, w = (0.5 + rs.nextDouble() * 1.4) * grow;
                Vec3 tip = c.add(d.scale(len)), side = d.cross(tip);
                side = side.lengthSqr() < 1e-6 ? new Vec3(0, 1, 0) : side.normalize().scale(w);
                v(vc, m, c.x, c.y, c.z, 0.5f, 0.5f, 0xFFFFFF, fade);
                v(vc, m, tip.x + side.x, tip.y + side.y, tip.z + side.z, 0.5f, 0.5f, r.color, 0);
                v(vc, m, tip.x - side.x, tip.y - side.y, tip.z - side.z, 0.5f, 0.5f, r.color, 0);
                v(vc, m, c.x, c.y, c.z, 0.5f, 0.5f, 0xFFFFFF, fade);
            }
        }
    }

    /** Pilar vertical de cara a la camara (gira solo en vertical) con la textura de estela: brillante en el medio. */
    private static void pillar(VertexConsumer vc, Matrix4f m, double x, double y0, double y1, double z, double w, int col, float a) {
        Vec3 side = new Vec3(z, 0, -x);
        side = side.lengthSqr() < 1e-6 ? new Vec3(1, 0, 0) : side.normalize().scale(w * 0.5);
        v(vc, m, x - side.x, y0, z - side.z, 0, 0, col, a);
        v(vc, m, x + side.x, y0, z + side.z, 0, 1, col, a);
        v(vc, m, x + side.x, y1, z + side.z, 1, 1, col, a);
        v(vc, m, x - side.x, y1, z - side.z, 1, 0, col, a);
    }

    private static void spiralDraw(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, Minecraft mc, float pt) {
        Spiral sp = spiral;
        VertexConsumer vc = bs.getBuffer(T_TRAIL);
        float gt = sp.age + pt, fade = Math.min(1f, gt / 10f) * Math.min(1f, (sp.life - gt) / 10f);
        // pilar central donde flota el dragon
        double cx = sp.x - cp.x, cz = sp.z - cp.z;
        float pulse = 0.75f + 0.25f * Mth.sin(gt * 0.15f);
        pillar(vc, m, cx, sp.y - 3 - cp.y, sp.top + 14 - cp.y, cz, sp.r * 2, sp.color, 0.55f * pulse * fade);
        pillar(vc, m, cx, sp.y - 3 - cp.y, sp.top + 14 - cp.y, cz, sp.r * 0.7, 0xFFFFFF, 0.8f * fade);
        // espiral
        double t = mc.level.getGameTime() + pt - sp.start;
        double y0 = sp.y - 6 - cp.y, y1 = sp.y + 44 - cp.y;
        dpb.ai.dragon.RoarSpiral.forEach(t, (x, z, age, id) -> {
            double rr = Math.sqrt(x * x + z * z);
            float a = Math.min(1f, (float) age / 8f) * (float) Mth.clamp((dpb.ai.dragon.RoarSpiral.RMAX - rr) / 10, 0, 1) * fade;
            double px = sp.x + x - cp.x, pz = sp.z + z - cp.z;
            pillar(vc, m, px, y0, y1, pz, 1.6, PILLAR_COLS[Math.floorMod(id, PILLAR_COLS.length)], a);
            pillar(vc, m, px, y0, y1, pz, 0.5, 0xFFFFFF, a);
        });
    }

    // ---------- marcos de luz ----------
    /** Arista gruesa: dos cintas cruzadas (se ve desde cualquier lado), nucleo blanco y halo del color. */
    private static void edge(VertexConsumer vc, Matrix4f m, double ax, double ay, double az, double bx, double by, double bz, int col, float a, Vec3 cp) {
        edge(vc, m, ax, ay, az, bx, by, bz, col, a, cp, 1.0);
    }

    private static void edge(VertexConsumer vc, Matrix4f m, double ax, double ay, double az, double bx, double by, double bz, int col, float a, Vec3 cp, double ws) {
        Vec3 d = new Vec3(bx - ax, by - ay, bz - az);
        if (d.lengthSqr() < 1e-6) return;
        Vec3 n1 = Math.abs(d.y) > Math.abs(d.x) + Math.abs(d.z) ? new Vec3(1, 0, 0) : new Vec3(0, 1, 0);
        Vec3 n2 = d.normalize().cross(n1).normalize();
        ax -= cp.x; ay -= cp.y; az -= cp.z; bx -= cp.x; by -= cp.y; bz -= cp.z;
        for (int k = 0; k < 2; k++) {
            double w = (k == 0 ? 0.55 : 0.16) * ws;
            int c = k == 0 ? col : 0xFFFFFF;
            float al = k == 0 ? a * 0.45f : a;
            for (Vec3 n : new Vec3[]{n1, n2}) {
                double nx = n.x * w, ny = n.y * w, nz = n.z * w;
                v(vc, m, ax - nx, ay - ny, az - nz, 0.5f, 0.5f, c, al);
                v(vc, m, bx - nx, by - ny, bz - nz, 0.5f, 0.5f, c, al);
                v(vc, m, bx + nx, by + ny, bz + nz, 0.5f, 0.5f, c, al);
                v(vc, m, ax + nx, ay + ny, az + nz, 0.5f, 0.5f, c, al);
            }
        }
    }

    private static void framesDraw(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, float pt) {
        VertexConsumer vc = bs.getBuffer(spriteType("px", false));
        for (Frame f : FRAMES) {
            float t = f.age + pt, a = Math.min(1f, t / 6f) * Math.min(1f, (f.life - t) / 6f) * (0.8f + 0.2f * Mth.sin(t * 0.3f));
            if (a <= 0) continue;
            double[] xs = {f.x0, f.x1}, ys = {f.y0, f.y1}, zs = {f.z0, f.z1};
            for (double y : ys) for (double z : zs) edge(vc, m, f.x0, y, z, f.x1, y, z, f.color, a, cp);
            for (double x : xs) for (double z : zs) edge(vc, m, x, f.y0, z, x, f.y1, z, f.color, a, cp);
            for (double x : xs) for (double y : ys) edge(vc, m, x, y, f.z0, x, y, f.z1, f.color, a, cp);
        }
    }

    // ---------- Ender Grid ----------
    private static final double GRID_STEP = 5, GRID_WIN = 34;

    /** Altura del plano como grid/wave/height: quieto arriba y luego cae acelerando hasta el suelo. */
    private static double gridY(Grid g, float t) {
        if (t <= g.hold) return g.top;
        double k = Math.min(g.fall, t - g.hold), f2 = (double) g.fall * g.fall;
        return g.floor + (g.top - g.floor) * (f2 - k * k) / f2;
    }

    /** huella de cada oleada 1 s + 1 s de fundido; la ultima 2 s + 2 s */
    private static final int GRID_PRINT = 20, GRID_PRINT_LAST = 40;

    /** Coordenadas de la red: alineada (x, z) o girada 45 (u = (x+z)/r2, v = (x-z)/r2). Llama fn(xa, za, xb, zb) por linea. */
    private static void gridLines(Grid g, double camX, double camZ, double win, LineFn fn) {
        double r2 = Math.sqrt(0.5);
        double cu = g.variant == 1 ? (camX + camZ) * r2 : camX, cv = g.variant == 1 ? (camX - camZ) * r2 : camZ;
        for (int axis = 0; axis < 2; axis++) {
            double off = axis == 0 ? g.o1 : g.o2, c = axis == 0 ? cu : cv, o = axis == 0 ? cv : cu;
            double first = off + Math.ceil((c - win - off) / GRID_STEP) * GRID_STEP;
            for (double line = first; line <= c + win; line += GRID_STEP) {
                double half = Math.sqrt(Math.max(0, win * win - (line - c) * (line - c)));
                double ua = axis == 0 ? line : o - half, va = axis == 0 ? o - half : line;
                double ub = axis == 0 ? line : o + half, vb = axis == 0 ? o + half : line;
                if (g.variant == 1) fn.at((ua + va) * r2, (ua - va) * r2, (ub + vb) * r2, (ub - vb) * r2);
                else fn.at(ua, va, ub, vb);
            }
        }
    }

    @FunctionalInterface
    private interface LineFn { void at(double xa, double za, double xb, double zb); }

    /** Cinta horizontal de a a b a la altura y (halo del color y nucleo blanco). */
    private static void ribbon(VertexConsumer vc, Matrix4f m, Vec3 cp, double xa, double ya, double za, double xb, double yb, double zb, int color, float a, double scale) {
        double dx = xb - xa, dz = zb - za, len = Math.sqrt(dx * dx + dz * dz);
        if (len < 1e-6) return;
        double nx = -dz / len, nz = dx / len;
        for (int k = 0; k < 2; k++) {
            double w = (k == 0 ? 0.45 : 0.12) * scale;
            int col = k == 0 ? color : 0xFFFFFF;
            float al = k == 0 ? a * 0.5f : a;
            v(vc, m, xa - nx * w - cp.x, ya - cp.y, za - nz * w - cp.z, 0.5f, 0.5f, col, al);
            v(vc, m, xa + nx * w - cp.x, ya - cp.y, za + nz * w - cp.z, 0.5f, 0.5f, col, al);
            v(vc, m, xb + nx * w - cp.x, yb - cp.y, zb + nz * w - cp.z, 0.5f, 0.5f, col, al);
            v(vc, m, xb - nx * w - cp.x, yb - cp.y, zb - nz * w - cp.z, 0.5f, 0.5f, col, al);
        }
    }

    /**
     * Red de luz alrededor de la camara: quieta arriba late; al caer deja estelas cada vez mas tenues; al tocar el suelo
     * desaparece rapido y deja su huella (PRINTS: 1 s + 1 s de fundido; la ultima oleada 2 s + 2 s).
     */
    private static void gridDraw(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, float pt) {
        Grid g = grid;
        float t = g.age + pt, landT = g.hold + g.fall;
        VertexConsumer vc = bs.getBuffer(spriteType("px", false));
        if (t <= landT) {
            boolean falling = t > g.hold;
            float a = falling ? 0.6f + 0.4f * (t - g.hold) / g.fall : 0.45f + 0.15f * Mth.sin(t * 0.4f);
            int ghosts = falling ? 5 : 0;
            for (int k = ghosts; k >= 0; k--) {
                float tk = t - k * 1.5f;
                if (k > 0 && tk <= g.hold) continue;
                double y = gridY(g, tk) + 0.05;
                float ak = a * (float) Math.pow(0.5, k);
                int col = k == 0 ? g.color : mix(g.color, 0x6a00ff, Math.min(1f, k / 5f));
                gridLines(g, cp.x, cp.z, GRID_WIN, (xa, za, xb, zb) -> ribbon(vc, m, cp, xa, y, za, xb, y, zb, col, ak, 1.0));
            }
            return;
        }
        float since = t - landT;
        // el plano se apaga muy rapido (3 ticks) a ras de suelo
        if (since < 3) {
            double y = g.floor + 0.05;
            float a = 1f - since / 3f;
            gridLines(g, cp.x, cp.z, GRID_WIN, (xa, za, xb, zb) -> ribbon(vc, m, cp, xa, y, za, xb, y, zb, 0xFFFFFF, a, 1.4));
        }
    }

    /** Huellas de todas las oleadas: fijas y luego se desvanecen despacio. */
    private static void printsDraw(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, float pt) {
        VertexConsumer vc = bs.getBuffer(spriteType("px", false));
        for (Print pr : PRINTS) {
            float t = pr.age + pt;
            float a = (t < pr.hold ? 0.85f : Math.max(0f, 1f - (t - pr.hold) / pr.fade) * 0.85f) * (t < 4 ? 1.2f : 1f);
            if (a > 0) for (float[] sg : pr.segs) ribbon(vc, m, cp, sg[0], sg[1], sg[2], sg[3], sg[4], sg[5], pr.color, a, 0.8);
        }
    }

    /** Al tocar el suelo: calcula la huella (trozos de 0,5 bloques sobre el relieve) y suelta chispas en los cruces cercanos. */
    private static void gridLand(Minecraft mc, Grid g) {
        if (mc.level == null || mc.player == null) return;
        var lv = mc.level;
        double px = mc.player.getX(), pz = mc.player.getZ();
        List<float[]> print = new ArrayList<>();
        gridLines(g, px, pz, GRID_WIN, (xa, za, xb, zb) -> {
            double len = Math.hypot(xb - xa, zb - za);
            int n = Math.max(1, (int) (len / 0.5));
            double py = 0, lx = xa, lz = za;
            for (int i = 0; i <= n; i++) {
                double f = (double) i / n, x = Mth.lerp(f, xa, xb), z = Mth.lerp(f, za, zb);
                int h = lv.getHeight(net.minecraft.world.level.levelgen.Heightmap.Types.MOTION_BLOCKING, Mth.floor(x), Mth.floor(z));
                double y = h <= lv.getMinBuildHeight() + 1 ? Double.NaN : h + 0.03;
                if (i > 0 && !Double.isNaN(y) && !Double.isNaN(py) && Math.abs(y - py) < 1.6) print.add(new float[]{(float) lx, (float) py, (float) lz, (float) x, (float) y, (float) z});
                py = y; lx = x; lz = z;
            }
        });
        Print pr = new Print();
        pr.segs = print; pr.color = g.color; pr.hold = pr.fade = g.last ? GRID_PRINT_LAST : GRID_PRINT;
        if (PRINTS.size() < 8) PRINTS.add(pr);
        // chispas en los cruces a menos de 16 bloques
        double r2 = Math.sqrt(0.5);
        for (int i = -4; i <= 4; i++) for (int j = -4; j <= 4; j++) {
            double u = (g.variant == 1 ? (px + pz) * r2 : px), w = (g.variant == 1 ? (px - pz) * r2 : pz);
            double nu = g.o1 + Math.round((u - g.o1) / GRID_STEP + i) * GRID_STEP, nv = g.o2 + Math.round((w - g.o2) / GRID_STEP + j) * GRID_STEP;
            double x = g.variant == 1 ? (nu + nv) * r2 : nu, z = g.variant == 1 ? (nu - nv) * r2 : nv;
            int h = lv.getHeight(net.minecraft.world.level.levelgen.Heightmap.Types.MOTION_BLOCKING, Mth.floor(x), Mth.floor(z));
            if (h <= lv.getMinBuildHeight() + 1) continue;
            lv.addParticle(net.minecraft.core.particles.ParticleTypes.END_ROD, x, h + 0.1, z, 0, 0.12, 0);
            lv.addParticle(net.minecraft.core.particles.ParticleTypes.ELECTRIC_SPARK, x, h + 0.2, z, (lv.random.nextDouble() - 0.5) * 0.4, 0.25, (lv.random.nextDouble() - 0.5) * 0.4);
            lv.addParticle(net.minecraft.core.particles.ParticleTypes.FLASH, x, h + 0.3, z, 0, 0, 0);
        }
    }

    // ---------- inscripcion de aparicion (raid) ----------
    /** Glifos de 3x3 pixeles (bit i = celda i, de arriba a la izquierda). */
    private static final int[] GLYPHS = {0b010111010, 0b101010101, 0b111101111, 0b110011110, 0b011110011, 0b100111001, 0b001111100, 0b111010010};

    private static void pixel(VertexConsumer vc, Matrix4f m, double cx, double cy, double cz, double h, int col, float a) {
        flat(vc, m, cx - h, cz - h, cx + h, cz - h, cx + h, cz + h, cx - h, cz + h, cy, col, a);
    }

    /**
     * Circulo magico pixelado en el suelo: anillo exterior e interior, 6 glifos que giran despacio entre ellos y un resplandor
     * (aura) que sube del centro; aparece en 4 ticks, late y se apaga en los ultimos 12.
     */
    private static void sigilsDraw(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, Vector3f left, Vector3f up, float pt) {
        VertexConsumer vc = bs.getBuffer(spriteType("px", false));
        for (Sigil sg : SIGILS) {
            float t = sg.age + pt, a = Math.min(1f, t / 4f) * Math.min(1f, (sg.life - t) / 12f);
            if (a <= 0) continue;
            float pulse = 0.75f + 0.25f * Mth.sin(t * 0.5f);
            double px = Math.max(0.12, sg.r / 11), h = px * 0.5, y = sg.y + 0.06 - cp.y, ri = sg.r * 0.64;
            int n = (int) Math.ceil(sg.r / px) + 1;
            for (int i = -n; i < n; i++)
                for (int j = -n; j < n; j++) {
                    double ux = (i + 0.5) * px, uz = (j + 0.5) * px, d = Math.sqrt(ux * ux + uz * uz);
                    if (Math.abs(d - sg.r) < px * 0.55 || Math.abs(d - ri) < px * 0.5)
                        pixel(vc, m, sg.x + ux - cp.x, y, sg.z + uz - cp.z, h, sg.color, a * pulse);
                }
            double gr = (sg.r + ri) * 0.5, rot = t * 0.03;
            for (int k = 0; k < 6; k++) {
                int g = GLYPHS[Math.floorMod(sg.seed + k * 3, GLYPHS.length)];
                double ang = rot + k * Math.PI / 3, gx = sg.x + Math.cos(ang) * gr, gz = sg.z + Math.sin(ang) * gr;
                gx = Math.floor(gx / px) * px + h; gz = Math.floor(gz / px) * px + h;   // pegado a la rejilla de pixeles
                for (int b = 0; b < 9; b++)
                    if ((g >> (8 - b) & 1) == 1)
                        pixel(vc, m, gx + (b % 3 - 1) * px - cp.x, y + 0.002, gz + (b / 3 - 1) * px - cp.z, h, mix(sg.color, 0xFFFFFF, 0.5f), a);
            }
            // aura: columna de luz corta que sube del centro y resplandor
            edge(vc, m, sg.x, sg.y, sg.z, sg.x, sg.y + 2.6, sg.z, sg.color, a * 0.35f * pulse, cp, sg.r * 1.1);
            edge(vc, m, sg.x, sg.y, sg.z, sg.x, sg.y + 1.8, sg.z, 0xFFFFFF, a * 0.4f * pulse, cp, sg.r * 0.35);
        }
    }

    // ---------- laser de punteria (torres) ----------
    /** Halo azul, cuerpo y nucleo blanco que tiembla un poco, y un circulo pixelado en el suelo donde va a impactar. */
    private static void lasersDraw(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, Minecraft mc, float pt) {
        VertexConsumer vc = bs.getBuffer(spriteType("px", false));
        for (Laser lz : LASERS) {
            Entity en = mc.level.getEntity(lz.ent);
            if (en == null) continue;
            float t = lz.age + pt, a = Math.min(1f, t / 4f) * Math.min(1f, (lz.life - t) / 2f);
            if (a <= 0) continue;
            Vec3 s = center(en, pt);
            double ex = Mth.lerp(pt, lz.ox, lz.ex), ey = Mth.lerp(pt, lz.oy, lz.ey), ez = Mth.lerp(pt, lz.oz, lz.ez);
            float fl = 0.85f + 0.15f * Mth.sin(t * 2.1f);
            edge(vc, m, s.x, s.y, s.z, ex, ey, ez, lz.color, a * 0.3f, cp, lz.w * 4.0 * fl);
            edge(vc, m, s.x, s.y, s.z, ex, ey, ez, lz.color, a * 0.85f, cp, lz.w * 1.6);
            edge(vc, m, s.x, s.y, s.z, ex, ey, ez, 0xFFFFFF, a, cp, lz.w * 0.55 * fl);
            // zona de impacto: circulo pixelado en el suelo (borde que late + relleno a cuadros)
            double px = 0.25, r = 1.4, gy = ey - 0.55 - cp.y, h = px * 0.5;
            float ea = a * (0.7f + 0.3f * Mth.sin(t * 0.6f));
            for (int i = -7; i < 7; i++)
                for (int j = -7; j < 7; j++) {
                    double ux = (i + 0.5) * px, uz = (j + 0.5) * px, d = Math.sqrt(ux * ux + uz * uz);
                    double cx = ex + ux - cp.x, cz = ez + uz - cp.z;
                    if (Math.abs(d - r) < px * 0.55) flat(vc, m, cx - h, cz - h, cx + h, cz - h, cx + h, cz + h, cx - h, cz + h, gy, lz.color, ea);
                    else if (d < r) flat(vc, m, cx - h, cz - h, cx + h, cz - h, cx + h, cz + h, cx - h, cz + h, gy - 0.01, lz.color, a * (((i + j) & 1) == 0 ? 0.3f : 0.18f));
                }
        }
    }

    // ---------- aura del dragon ----------
    private static final int DA_FREED = 0xFFB8E4, DA_PRIME = 0xD45CFF, DA_CORE = 0xFFE6F6;

    /** Guarda la estela y suelta chispas; devuelve true cuando hay que quitarla. */
    private static boolean dragonAuraTick(Minecraft mc, DAura da) {
        Entity en = mc.level.getEntity(da.ent);
        if (en == null || (++da.age >= da.life && da.boost <= 0)) return true;
        if (da.boost > 0) da.boost--;
        Entity[] parts = parts(en);
        Vec3 c = parts.length > 2 ? partCenter(parts[2], 1f) : center(en, 1f);   // partes: cabeza, cuello, cuerpo, cola x3, alas x2
        da.pts.addFirst(c);
        int keep = da.mode == 2 ? 18 : 2;
        while (da.pts.size() > keep) da.pts.pollLast();
        boolean b = da.boost > 0;
        int col = da.mode == 2 ? DA_PRIME : DA_FREED;
        for (int i = 0; i < (b ? 6 : da.mode == 2 ? 3 : 2); i++) {
            Entity pa = parts[RND.nextInt(parts.length)];
            Vec3 pc = partCenter(pa, 1f);
            Vec3 d = new Vec3(RND.nextGaussian(), RND.nextGaussian() * 0.6, RND.nextGaussian()).normalize().scale(pa.getBbWidth() * (0.5 + RND.nextDouble() * 0.4));
            P q = add(3, pc.x + d.x, pc.y + d.y, pc.z + d.z, RND.nextInt(3) == 0 ? DA_CORE : col, 0.08f + RND.nextFloat() * 0.08f, 14 + RND.nextInt(10));
            q.vx = d.x * 0.02; q.vy = 0.03 + d.y * 0.02; q.vz = d.z * 0.02; q.drag = 0.92f;
        }
        return false;
    }

    /** Partes del modelo del dragon (o la entidad sola). */
    private static Entity[] parts(Entity e) {
        return e instanceof net.minecraft.world.entity.boss.enderdragon.EnderDragon dr ? dr.getSubEntities() : new Entity[]{e};
    }

    /** Centro de una parte del dragon (o de la entidad) interpolado. */
    private static Vec3 partCenter(Entity e, float pt) {
        return new Vec3(Mth.lerp(pt, e.xo, e.getX()), Mth.lerp(pt, e.yo, e.getY()) + e.getBbHeight() * 0.5, Mth.lerp(pt, e.zo, e.getZ()));
    }

    /** Resplandor por cada parte del modelo (2 capas que laten) + estela de cintas en Prime; el boost lo agranda y aviva. */
    private static void dragonAurasDraw(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, Minecraft mc, Vector3f left, Vector3f up, float pt) {
        VertexConsumer gv = bs.getBuffer(spriteType("glow", false));
        for (DAura da : DAURAS) {
            Entity en = mc.level.getEntity(da.ent);
            if (en == null) continue;
            float t = da.age + pt;
            float a = Math.min(1f, t / 10f) * Math.min(1f, (da.life - t) / 8f + (da.boost > 0 ? 1f : 0f));
            if (a <= 0) continue;
            float bo = da.boost > 0 ? (float) Math.sin(Math.PI * (da.boost - pt) / da.boostMax) : 0f;
            bo = Math.max(0f, bo);
            boolean pr = da.mode == 2;
            int col = pr ? DA_PRIME : DA_FREED;
            float pulse = 0.85f + 0.15f * Mth.sin(t * 0.25f);
            float k = (pr ? 2.6f : 2.0f) * pulse * (1f + bo * 0.6f);
            // un resplandor por parte del modelo (cabeza, cuello, cuerpo, cola, alas): sigue su forma y su animacion
            for (Entity pa : parts(en)) {
                Vec3 c = partCenter(pa, pt).subtract(cp);
                float s = Math.max(pa.getBbWidth(), pa.getBbHeight()) * k;
                billboardUV(gv, m, c, left, up, s, col, Math.min(1f, a * (pr ? 0.26f : 0.2f) * (1f + bo * 1.4f)));
                billboardUV(gv, m, c, left, up, s * 0.5f, DA_CORE, Math.min(1f, a * (pr ? 0.2f : 0.14f) * (1f + bo * 1.6f)));
            }
        }
        VertexConsumer vc = bs.getBuffer(spriteType("px", false));
        for (DAura da : DAURAS) {
            if (da.mode != 2 || da.pts.size() < 3) continue;
            float bo = da.boost > 0 ? 1.6f : 1f;
            Vec3 prev = null; int i = 0, n = da.pts.size();
            for (Vec3 q : da.pts) {
                if (prev != null) {
                    float f = 1f - i / (float) n;
                    edge(vc, m, prev.x, prev.y, prev.z, q.x, q.y, q.z, DA_PRIME, 0.45f * f * bo, cp, 3.2 * f * bo);
                    edge(vc, m, prev.x, prev.y, prev.z, q.x, q.y, q.z, DA_CORE, 0.5f * f * bo, cp, 1.1 * f * bo);
                }
                prev = q; i++;
            }
        }
    }

    // ---------- haz de luz (VIRTUE-V) ----------
    /** 4 capas aditivas (halo ancho de color, cuerpo, nucleo blanco, hilo blanco) que laten; al nacer un destello mas ancho. */
    private static void lightBeamsDraw(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, Minecraft mc, float pt) {
        VertexConsumer vc = bs.getBuffer(spriteType("px", false));
        for (LightBeam lb : LIGHTBEAMS) {
            Entity en = mc.level.getEntity(lb.ent);
            if (en == null) continue;
            float t = lb.age + pt;
            float a = Math.min(1f, t / 3f) * Math.min(1f, (lb.life - t) / 8f);
            if (a <= 0) continue;
            Vec3 c = en.getPosition(pt);
            float burst = Math.max(0f, 1f - t / 10f);
            float pulse = 0.85f + 0.15f * Mth.sin(t * 0.9f);
            double y0 = c.y - lb.below, y1 = c.y + lb.above;
            double w = lb.w * (1 + burst * 1.5);
            edge(vc, m, c.x, y0, c.z, c.x, y1, c.z, lb.color, a * 0.35f * pulse, cp, w * 5.0);
            edge(vc, m, c.x, y0, c.z, c.x, y1, c.z, lb.color, a * 0.8f * pulse, cp, w * 2.4);
            edge(vc, m, c.x, y0, c.z, c.x, y1, c.z, mix(lb.color, 0xFFFFFF, 0.75f), a, cp, w * 1.2);
            edge(vc, m, c.x, y0, c.z, c.x, y1, c.z, 0xFFFFFF, a, cp, w * 0.45);
            // anillos que bajan por el haz
            for (int k = 0; k < 3; k++) {
                double yy = y1 - ((t * 1.6 + k * (lb.above + lb.below) / 3) % (lb.above + lb.below));
                double rr = w * 1.6;
                for (int i = 0; i < 16; i++) {
                    double a0 = i * Math.PI / 8, a1 = (i + 1) * Math.PI / 8;
                    edge(vc, m, c.x + Math.cos(a0) * rr, yy, c.z + Math.sin(a0) * rr, c.x + Math.cos(a1) * rr, yy, c.z + Math.sin(a1) * rr, lb.color, a * 0.7f, cp, 0.35);
                }
            }
        }
    }

    // ---------- aros giratorios ----------
    /** Chispas: en el disco salen tangentes del borde; en la rueda, del punto que toca el suelo hacia atras. */
    private static void spinTick(Minecraft mc, Spin sp) {
        Vec3 en = new Vec3(sp.x, sp.y, sp.z);
        if (sp.mode >= 2) { tornadoTick(sp, en); return; }
        double t = sp.age * 0.55;
        for (int k = 0; k < (sp.mode == 0 ? 4 : 3); k++) {
            if (sp.mode == 0) {
                double a = t + k * Math.PI / 2 + RND.nextDouble() * 0.4;
                double px = en.x + Math.cos(a) * sp.r, pz = en.z + Math.sin(a) * sp.r;
                P q = add(3, px, en.y, pz, RND.nextInt(3) == 0 ? 0xFFFFFF : sp.color, 0.05f + RND.nextFloat() * 0.05f, 8 + RND.nextInt(8));
                q.vx = -Math.sin(a) * 0.45 + RND.nextGaussian() * 0.04; q.vz = Math.cos(a) * 0.45 + RND.nextGaussian() * 0.04; q.vy = RND.nextGaussian() * 0.05; q.drag = 0.85f;
            } else {
                double fx = Math.cos(sp.yaw), fz = Math.sin(sp.yaw);
                P q = add(3, en.x, en.y - sp.r + 0.1, en.z, RND.nextInt(3) == 0 ? 0xFFE0FF : sp.color, 0.06f + RND.nextFloat() * 0.05f, 10 + RND.nextInt(10));
                q.vx = -fx * (0.3 + RND.nextDouble() * 0.3) + RND.nextGaussian() * 0.08; q.vz = -fz * (0.3 + RND.nextDouble() * 0.3) + RND.nextGaussian() * 0.08;
                q.vy = 0.2 + RND.nextDouble() * 0.25; q.drag = 0.9f;
            }
        }
    }

    /** Aro de 2 capas, 3 arcos brillantes que giran rapido con estela que se apaga detras, y radios tenues. */
    private static void spinsDraw(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, Minecraft mc, float pt) {
        VertexConsumer vc = bs.getBuffer(spriteType("px", false));
        for (Spin sp : SPINS) {
            if (sp.mode >= 2) { tornadoDraw(vc, m, cp, sp, pt); continue; }
            float t = sp.age + pt;
            float a = Math.min(1f, t / 6f) * Math.min(1f, (sp.life - t) / 4f);
            if (a <= 0) continue;
            Vec3 c = new Vec3(Mth.lerp(pt, sp.ox, sp.x), Mth.lerp(pt, sp.oy, sp.y), Mth.lerp(pt, sp.oz, sp.z));
            double ux, uy, uz, vx, vy, vz;
            if (sp.mode == 0) { ux = 1; uy = 0; uz = 0; vx = 0; vy = 0; vz = 1; }
            else { ux = Math.cos(sp.yaw); uy = 0; uz = Math.sin(sp.yaw); vx = 0; vy = 1; vz = 0; }
            int seg = 40;
            double r = sp.r, spin = t * (sp.mode == 0 ? 0.55 : -0.45);
            for (int i = 0; i < seg; i++) {
                double a0 = i * Math.PI * 2 / seg, a1 = (i + 1) * Math.PI * 2 / seg;
                double x0 = c.x + (Math.cos(a0) * ux + Math.sin(a0) * vx) * r, y0 = c.y + (Math.cos(a0) * uy + Math.sin(a0) * vy) * r, z0 = c.z + (Math.cos(a0) * uz + Math.sin(a0) * vz) * r;
                double x1 = c.x + (Math.cos(a1) * ux + Math.sin(a1) * vx) * r, y1 = c.y + (Math.cos(a1) * uy + Math.sin(a1) * vy) * r, z1 = c.z + (Math.cos(a1) * uz + Math.sin(a1) * vz) * r;
                // brillo: 3 arcos que giran, cada uno con estela (0..1 detras de su cabeza)
                double ph = ((a0 - spin) / (Math.PI * 2 / 3)) % 1.0;
                if (ph < 0) ph += 1;
                float glow = (float) Math.pow(ph, 3);
                edge(vc, m, x0, y0, z0, x1, y1, z1, sp.color, a * (0.25f + 0.75f * glow), cp, 0.35 + 0.5 * glow);
            }
            // radios tenues que giran (la rueda se ve rodar, el disco cortar)
            for (int k = 0; k < 6; k++) {
                double ak = spin + k * Math.PI / 3;
                double ex = c.x + (Math.cos(ak) * ux + Math.sin(ak) * vx) * r * 0.92, ey = c.y + (Math.cos(ak) * uy + Math.sin(ak) * vy) * r * 0.92, ez = c.z + (Math.cos(ak) * uz + Math.sin(ak) * vz) * r * 0.92;
                edge(vc, m, c.x, c.y, c.z, ex, ey, ez, mix(sp.color, 0xFFFFFF, 0.3f), a * 0.3f, cp, 0.25);
            }
        }
    }

    // ---------- tornado ----------
    private static final int TOR_H = 30;

    /** Escombros que suben girando por el embudo y polvo que entra desde el anillo de captura. */
    private static void tornadoTick(Spin sp, Vec3 c) {
        if (sp.mode == 3) {
            for (int i = 0; i < 2; i++) {
                double a = RND.nextDouble() * Math.PI * 2;
                P q = add(3, c.x + Math.cos(a) * sp.r, c.y + 0.1, c.z + Math.sin(a) * sp.r, sp.color, 0.07f, 12);
                q.vy = 0.05; q.drag = 0.9f;
            }
            return;
        }
        for (int i = 0; i < 4; i++) {
            double h = RND.nextDouble() * TOR_H, r = tornadoR(sp.r, h), a = RND.nextDouble() * Math.PI * 2;
            P q = add(3, c.x + Math.cos(a) * r, c.y + h, c.z + Math.sin(a) * r, RND.nextInt(4) == 0 ? sp.color : 0xE8E0F0, 0.06f + RND.nextFloat() * 0.06f, 16 + RND.nextInt(10));
            double tang = 0.45 + r * 0.04;
            q.vx = -Math.sin(a) * tang; q.vz = Math.cos(a) * tang; q.vy = 0.18; q.drag = 0.95f;
        }
        for (int i = 0; i < 3; i++) {
            double a = RND.nextDouble() * Math.PI * 2;
            P q = add(3, c.x + Math.cos(a) * sp.r, c.y + 0.2, c.z + Math.sin(a) * sp.r, 0xC8BFD0, 0.08f, 22);
            q.vx = -Math.cos(a) * 0.4 - Math.sin(a) * 0.25; q.vz = -Math.sin(a) * 0.4 + Math.cos(a) * 0.25; q.vy = 0.02; q.drag = 0.93f;
        }
    }

    private static double tornadoR(float base, double h) {
        return 1.6 + Math.pow(h / TOR_H, 1.6) * base * 0.8;
    }

    /** Embudo: 7 cintas helicoidales que suben girando (mas rapido abajo), anillo de captura en el suelo y nucleo palido. */
    private static void tornadoDraw(VertexConsumer vc, Matrix4f m, Vec3 cp, Spin sp, float pt) {
        float t = sp.age + pt;
        float a = Math.min(1f, t / 10f) * Math.min(1f, (sp.life - t) / 3f);
        if (a <= 0) return;
        Vec3 c = new Vec3(Mth.lerp(pt, sp.ox, sp.x), Mth.lerp(pt, sp.oy, sp.y), Mth.lerp(pt, sp.oz, sp.z));
        // anillo de captura: segmentos que giran despacio (aviso: parpadea)
        float ra = sp.mode == 3 ? a * (0.55f + 0.45f * Mth.sin(t * 0.6f)) : a * 0.6f;
        for (int i = 0; i < 48; i++) {
            if ((i + (int) (t / 3)) % 4 == 0) continue;
            double a0 = i * Math.PI / 24, a1 = (i + 1) * Math.PI / 24;
            edge(vc, m, c.x + Math.cos(a0) * sp.r, c.y + 0.08, c.z + Math.sin(a0) * sp.r, c.x + Math.cos(a1) * sp.r, c.y + 0.08, c.z + Math.sin(a1) * sp.r, sp.color, ra, cp, 0.5);
        }
        if (sp.mode == 3) return;
        int strands = 7, seg = 24;
        for (int k = 0; k < strands; k++) {
            double ph = k * Math.PI * 2 / strands;
            for (int i = 0; i < seg; i++) {
                double h0 = i * TOR_H / (double) seg, h1 = (i + 1) * TOR_H / (double) seg;
                double w0 = -t * 0.32 + ph + h0 * 0.22, w1 = -t * 0.32 + ph + h1 * 0.22;
                double r0 = tornadoR(sp.r, h0), r1 = tornadoR(sp.r, h1);
                float fa = a * (0.25f + 0.45f * (float) Math.sin(Math.PI * i / seg)) * (k % 2 == 0 ? 1f : 0.6f);
                int col = k % 3 == 0 ? sp.color : 0xDCD4E6;
                edge(vc, m, c.x + Math.cos(w0) * r0, c.y + h0, c.z + Math.sin(w0) * r0, c.x + Math.cos(w1) * r1, c.y + h1, c.z + Math.sin(w1) * r1, col, fa, cp, 0.6 + r0 * 0.08);
            }
        }
        edge(vc, m, c.x, c.y, c.z, c.x, c.y + TOR_H * 0.85, c.z, 0xF0E8FF, a * 0.25f, cp, 2.4);
    }

    // ---------- rayos de neon ----------
    /** Zigzag de tramos de 1,5-3 bloques desde arriba hasta el suelo, con 3-5 ramas que se apagan antes; chispas al tocar. */
    private static Bolt boltMake(double x, double y, double z, float h, int color, int life, int seed) {
        Bolt b = new Bolt();
        b.color = color; b.life = Math.max(6, life); b.x = x; b.y = y; b.z = z;
        java.util.Random r = new java.util.Random(seed);
        double cx = x + (r.nextDouble() - 0.5) * h * 0.3, cy = y + h, cz = z + (r.nextDouble() - 0.5) * h * 0.3;
        int n = Math.max(8, (int) (h / 2));
        for (int i = 1; i <= n; i++) {
            double f = i / (double) n;
            double nx = Mth.lerp(f, cx, x) + (i == n ? 0 : (r.nextDouble() - 0.5) * 2.4), ny = Mth.lerp(f, y + h, y), nz = Mth.lerp(f, cz, z) + (i == n ? 0 : (r.nextDouble() - 0.5) * 2.4);
            double[] prev = i == 1 ? new double[]{cx, cy, cz} : new double[]{b.segs.get(b.segs.size() - 1)[3], b.segs.get(b.segs.size() - 1)[4], b.segs.get(b.segs.size() - 1)[5]};
            b.segs.add(new double[]{prev[0], prev[1], prev[2], nx, ny, nz, 1.0});
            if (i > 1 && i < n - 1 && r.nextInt(4) == 0) {
                // rama: 3-6 tramos hacia fuera y abajo, mas fina
                double bx = nx, by = ny, bz = nz, dx = r.nextDouble() - 0.5, dz = r.nextDouble() - 0.5;
                int len = 3 + r.nextInt(4);
                for (int k = 0; k < len; k++) {
                    double ex = bx + dx * 2.2 + (r.nextDouble() - 0.5) * 1.2, ey = by - 1 - r.nextDouble() * 1.5, ez = bz + dz * 2.2 + (r.nextDouble() - 0.5) * 1.2;
                    b.segs.add(new double[]{bx, by, bz, ex, ey, ez, 0.5 * (1 - k / (double) len)});
                    bx = ex; by = ey; bz = ez;
                }
            }
        }
        var lv = Minecraft.getInstance().level;
        if (lv != null) {
            for (int i = 0; i < 18; i++) {
                double a = i / 18.0 * Math.PI * 2;
                P q = add(3, x, y + 0.2, z, i % 3 == 0 ? 0xFFFFFF : color, 0.08f + RND.nextFloat() * 0.06f, 12 + RND.nextInt(12));
                q.vx = Math.cos(a) * 0.35; q.vz = Math.sin(a) * 0.35; q.vy = 0.15 + RND.nextDouble() * 0.2; q.drag = 0.88f;
            }
            lv.addParticle(net.minecraft.core.particles.ParticleTypes.FLASH, x, y + 0.5, z, 0, 0, 0);
        }
        return b;
    }

    /** Nucleo blanco y halo de color (aditivo, sin luz del mundo = emisivo); parpadea los primeros ticks y se apaga. */
    private static void boltsDraw(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, float pt) {
        VertexConsumer vc = bs.getBuffer(spriteType("px", false));
        for (Bolt b : BOLTS) {
            float t = b.age + pt;
            float a = t < 4 ? (((int) t & 1) == 0 ? 1f : 0.45f) : Math.max(0f, 1f - (t - 4) / (b.life - 4));
            if (a <= 0) continue;
            for (double[] s : b.segs) {
                edge(vc, m, s[0], s[1], s[2], s[3], s[4], s[5], b.color, a, cp, 1.4 * s[6]);
                edge(vc, m, s[0], s[1], s[2], s[3], s[4], s[5], mix(b.color, 0xFFFFFF, 0.6f), a * 0.9f, cp, 0.45 * s[6]);
            }
            // destello plano en el suelo
            double rr = 1.5 + t * 0.35;
            for (int k = 0; k < 12; k++) {
                double a0 = k / 12.0 * Math.PI * 2, a1 = (k + 1) / 12.0 * Math.PI * 2;
                edge(vc, m, b.x + Math.cos(a0) * rr, b.y + 0.05, b.z + Math.sin(a0) * rr, b.x + Math.cos(a1) * rr, b.y + 0.05, b.z + Math.sin(a1) * rr, b.color, a * 0.7f, cp, 0.5);
            }
        }
    }

    // ---------- jaula de la Chaos Prison ----------
    /**
     * Cubo que gira despacio alrededor del dragon: aristas gruesas, barrotes en las 4 caras laterales y rejilla arriba y
     * abajo, esquinas que laten y cadenas de energia de cada esquina hacia el centro. Todo geometria: sin particulas.
     */
    private static void cageDraw(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, Minecraft mc, float pt) {
        Cage c = cage;
        Entity en = mc.level.getEntity(c.ent);
        if (en == null) return;
        float t = c.age + pt;
        float a = Math.min(1f, t / 10f) * Math.min(1f, (c.life - t) / 6f);
        if (a <= 0) return;
        Vec3 ctr = en.getPosition(pt).add(0, c.lift, 0);
        double ang = Math.toRadians((mc.level.getGameTime() + pt) * c.spin), cs = Math.cos(ang), sn = Math.sin(ang), h = c.half;
        VertexConsumer vc = bs.getBuffer(spriteType("px", false));
        // punto local (x, y, z) del cubo -> mundo
        java.util.function.BiFunction<double[], Void, double[]> w = (q, unused) -> new double[]{ctr.x + q[0] * cs - q[2] * sn, ctr.y + q[1], ctr.z + q[0] * sn + q[2] * cs};
        double[][] corners = new double[8][];
        int n = 0;
        for (int ix = -1; ix <= 1; ix += 2) for (int iy = -1; iy <= 1; iy += 2) for (int iz = -1; iz <= 1; iz += 2) corners[n++] = w.apply(new double[]{ix * h, iy * h, iz * h}, null);
        float pulse = 0.8f + 0.2f * Mth.sin(t * 0.25f);
        // aristas: pares de esquinas que difieren en un solo eje
        for (int i = 0; i < 8; i++) for (int j = i + 1; j < 8; j++) {
            int diff = i ^ j;
            if (diff != 1 && diff != 2 && diff != 4) continue;
            double[] p = corners[i], q = corners[j];
            edge(vc, m, p[0], p[1], p[2], q[0], q[1], q[2], c.color, a * pulse, cp, 1.0);
        }
        // barrotes verticales en las 4 caras (5 por cara) y rejilla arriba y abajo
        int bars = 5;
        for (int face = 0; face < 4; face++) {
            for (int b = 1; b <= bars; b++) {
                double u = -h + 2 * h * b / (bars + 1);
                double[] lx = face == 0 ? new double[]{u, h} : face == 1 ? new double[]{u, -h} : face == 2 ? new double[]{h, u} : new double[]{-h, u};
                double[] p = w.apply(new double[]{lx[0], -h, lx[1]}, null), q = w.apply(new double[]{lx[0], h, lx[1]}, null);
                edge(vc, m, p[0], p[1], p[2], q[0], q[1], q[2], mix(c.color, 0xFFFFFF, 0.15f), a * 0.75f, cp, 0.45);
            }
        }
        for (int yy = -1; yy <= 1; yy += 2) {
            for (int b = 1; b <= bars; b++) {
                double u = -h + 2 * h * b / (bars + 1);
                double[] p = w.apply(new double[]{u, yy * h, -h}, null), q = w.apply(new double[]{u, yy * h, h}, null);
                edge(vc, m, p[0], p[1], p[2], q[0], q[1], q[2], c.color, a * 0.6f, cp, 0.4);
                p = w.apply(new double[]{-h, yy * h, u}, null); q = w.apply(new double[]{h, yy * h, u}, null);
                edge(vc, m, p[0], p[1], p[2], q[0], q[1], q[2], c.color, a * 0.6f, cp, 0.4);
            }
        }
        // esquinas que laten y cadenas de energia hacia el centro (tramos que avanzan)
        for (double[] p : corners) {
            double s = 0.9 + 0.3 * Mth.sin(t * 0.3f);
            edge(vc, m, p[0] - s, p[1], p[2], p[0] + s, p[1], p[2], 0xFFFFFF, a, cp, 1.3);
            edge(vc, m, p[0], p[1] - s, p[2], p[0], p[1] + s, p[2], 0xFFFFFF, a, cp, 1.3);
            for (int k = 0; k < 4; k++) {
                double f0 = ((t * 0.02 + k * 0.25) % 1.0) * 0.75, f1 = f0 + 0.08;
                edge(vc, m, Mth.lerp(f0, p[0], ctr.x), Mth.lerp(f0, p[1], ctr.y), Mth.lerp(f0, p[2], ctr.z),
                        Mth.lerp(f1, p[0], ctr.x), Mth.lerp(f1, p[1], ctr.y), Mth.lerp(f1, p[2], ctr.z), 0xE04CFF, a * (float) (1 - f0), cp, 0.5);
            }
        }
    }

    // ---------- zonas de impacto ----------
    private static void flat(VertexConsumer vc, Matrix4f m, double x0, double z0, double x1, double z1, double x2, double z2, double x3, double z3, double y, int col, float a) {
        v(vc, m, x0, y, z0, 0.5f, 0.5f, col, a);
        v(vc, m, x1, y, z1, 0.5f, 0.5f, col, a);
        v(vc, m, x2, y, z2, 0.5f, 0.5f, col, a);
        v(vc, m, x3, y, z3, 0.5f, 0.5f, col, a);
    }

    /** Borde brillante que late, relleno que crece del centro al borde hasta el impacto y destello final. */
    private static void zonesDraw(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, float pt) {
        VertexConsumer vc = bs.getBuffer(spriteType("px", false));
        for (Zone zn : ZONES) {
            float t = zn.age + pt, f = Mth.clamp(t / zn.life, 0, 1);
            float after = t > zn.life ? 1 - (t - zn.life) / 6f : 1;
            if (after <= 0) continue;
            float pulse = 0.65f + 0.35f * Mth.sin(t * (0.25f + f * 0.9f));
            float edgeA = (0.55f + 0.45f * f) * pulse * after, fillA = (0.10f + 0.30f * f) * after;
            if (t > zn.life) { edgeA = after; fillA = 0.6f * after; }
            int fillC = mix(zn.color, 0xFFFFFF, f * 0.25f);
            double cx = zn.x - cp.x, cy = zn.y + 0.06 - cp.y, cz = zn.z - cp.z, w = 0.16 + 0.08 * f;
            if (zn.hz <= 0) {
                // circulo pixelado: celdas cuadradas (unas 14 por radio) para el borde y el relleno que crece
                double px = Math.max(0.35, zn.r / 14), fr = zn.r * (t > zn.life ? 1 : f), h = px * 0.5;
                int n = (int) Math.ceil((zn.r + px) / px);
                for (int i = -n; i < n; i++)
                    for (int j = -n; j < n; j++) {
                        double ux = (i + 0.5) * px, uz = (j + 0.5) * px, d = Math.sqrt(ux * ux + uz * uz);
                        if (Math.abs(d - zn.r) < px * 0.55)
                            flat(vc, m, cx + ux - h, cz + uz - h, cx + ux + h, cz + uz - h, cx + ux + h, cz + uz + h, cx + ux - h, cz + uz + h, cy, zn.color, edgeA);
                        else if (d < fr && d < zn.r)
                            flat(vc, m, cx + ux - h, cz + uz - h, cx + ux + h, cz + uz - h, cx + ux + h, cz + uz + h, cx + ux - h, cz + uz + h, cy - 0.01, fillC,
                                    fillA * (((i + j) & 1) == 0 ? 1f : 0.7f));
                    }
            } else {
                double hx = zn.r, hz = zn.hz, fx = hx * (t > zn.life ? 1 : f), fz = hz * (t > zn.life ? 1 : f);
                flat(vc, m, cx - hx - w, cz - hz - w, cx + hx + w, cz - hz - w, cx + hx + w, cz - hz + w, cx - hx - w, cz - hz + w, cy, zn.color, edgeA);
                flat(vc, m, cx - hx - w, cz + hz - w, cx + hx + w, cz + hz - w, cx + hx + w, cz + hz + w, cx - hx - w, cz + hz + w, cy, zn.color, edgeA);
                flat(vc, m, cx - hx - w, cz - hz + w, cx - hx + w, cz - hz + w, cx - hx + w, cz + hz - w, cx - hx - w, cz + hz - w, cy, zn.color, edgeA);
                flat(vc, m, cx + hx - w, cz - hz + w, cx + hx + w, cz - hz + w, cx + hx + w, cz + hz - w, cx + hx - w, cz + hz - w, cy, zn.color, edgeA);
                flat(vc, m, cx - fx, cz - fz, cx + fx, cz - fz, cx + fx, cz + fz, cx - fx, cz + fz, cy - 0.01, fillC, fillA);
            }
        }
    }

    // ---------- anillo de fuego ----------
    /** Brasa del anillo de fuego (tambien la usan las grietas de lava morada): sube con un poco de deriva y se apaga. */
    public static void ember(double x, double y, double z, int color) {
        P q = add(3, x, y, z, RND.nextInt(3) == 0 ? 0xFFD6FF : color, 0.05f + RND.nextFloat() * 0.06f, 18 + RND.nextInt(22));
        q.vx = RND.nextGaussian() * 0.02; q.vz = RND.nextGaussian() * 0.02; q.vy = 0.1 + RND.nextDouble() * 0.12; q.drag = 0.96f;
    }

    /** Suelo bajo cada tramo (se mide al recibir el paquete) y brasas que suben cerca del jugador. */
    private static void ringTick(Minecraft mc, FireRing fr) {
        if (fr.ground == null) {
            fr.ground = new int[RING_SEGS];
            for (int i = 0; i < RING_SEGS; i++) {
                double a = i * Math.PI * 2 / RING_SEGS;
                int bx = Mth.floor(fr.x + Math.cos(a) * fr.r), bz = Mth.floor(fr.z + Math.sin(a) * fr.r);
                fr.ground[i] = mc.level.getHeight(net.minecraft.world.level.levelgen.Heightmap.Types.MOTION_BLOCKING_NO_LEAVES, bx, bz);
            }
        }
        if (mc.player == null) return;
        double pa = Math.atan2(mc.player.getZ() - fr.z, mc.player.getX() - fr.x);
        for (int k = 0; k < 5; k++) {
            double a = pa + (RND.nextDouble() - 0.5) * 1.4;
            int seg = Math.floorMod((int) Math.round(a / (Math.PI * 2) * RING_SEGS), RING_SEGS);
            if (fr.ground[seg] <= mc.level.getMinBuildHeight() + 1) continue;
            double rr = fr.r + (RND.nextDouble() - 0.5) * 1.6;
            P q = add(3, fr.x + Math.cos(a) * rr, fr.ground[seg] + RND.nextDouble() * fr.h * 0.6, fr.z + Math.sin(a) * rr,
                    RND.nextInt(3) == 0 ? 0xFFD6FF : fr.color, 0.06f + RND.nextFloat() * 0.06f, 20 + RND.nextInt(25));
            q.vx = RND.nextGaussian() * 0.02; q.vz = RND.nextGaussian() * 0.02; q.vy = 0.12 + RND.nextDouble() * 0.12; q.drag = 0.96f;
        }
    }

    /** Dos capas de paneles tangentes al anillo: atras alta y tenue, delante mas baja y brillante; cada tramo con su fotograma. */
    private static void ringDraw(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, FireRing fr, float pt) {
        if (fr.ground == null) return;
        float t = fr.age + pt;
        float fade = Math.min(1f, t / 20f) * Math.min(1f, (fr.life - t) / 20f);
        if (fade <= 0) return;
        VertexConsumer vc = bs.getBuffer(spriteType("fire_wall", false));
        int frames = 8, minY = Minecraft.getInstance().level.getMinBuildHeight() + 1;
        double step = Math.PI * 2 / RING_SEGS;
        for (int layer = 0; layer < 2; layer++) {
            float hMul = layer == 0 ? 1f : 0.62f, a = (layer == 0 ? 0.55f : 0.9f) * fade;
            int col = layer == 0 ? fr.color : mix(fr.color, 0xFFFFFF, 0.35f);
            double rr = fr.r + (layer == 0 ? 0.6 : -0.3);
            for (int i = 0; i < RING_SEGS; i++) {
                int g0 = fr.ground[i], g1 = fr.ground[(i + 1) % RING_SEGS];
                if (g0 <= minY || g1 <= minY) continue;   // sin suelo (vacio): no hay llamas
                double a0 = i * step, a1 = a0 + step;
                double x0 = fr.x + Math.cos(a0) * rr - cp.x, z0 = fr.z + Math.sin(a0) * rr - cp.z;
                double x1 = fr.x + Math.cos(a1) * rr - cp.x, z1 = fr.z + Math.sin(a1) * rr - cp.z;
                float flick = 0.8f + 0.2f * Mth.sin(t * 0.21f + i * 1.7f + layer);
                double h = fr.h * hMul * flick;
                int fi = Math.floorMod((int) (t / 2) + i * 3 + layer * 4, frames);
                float v0 = (float) fi / frames, v1 = (float) (fi + 1) / frames;
                float u0 = (i % 4) / 4f, u1 = u0 + 0.25f;
                double y0 = g0 - 0.3 - cp.y, y1 = g1 - 0.3 - cp.y;
                v(vc, m, x0, y0, z0, u0, v1, col, a);
                v(vc, m, x1, y1, z1, u1, v1, col, a);
                v(vc, m, x1, y1 + h, z1, u1, v0, col, a);
                v(vc, m, x0, y0 + h, z0, u0, v0, col, a);
            }
        }
    }

    private static Vec3 pos(P q, float pt, Vec3 cp) {
        return new Vec3(q.x + q.vx * pt - cp.x, q.y + q.vy * pt - cp.y, q.z + q.vz * pt - cp.z);
    }

    private static int mix(int a, int b, float t) {
        int r = (int) Mth.lerp(t, (a >> 16) & 255, (b >> 16) & 255);
        int g = (int) Mth.lerp(t, (a >> 8) & 255, (b >> 8) & 255);
        int bl = (int) Mth.lerp(t, a & 255, b & 255);
        return (r << 16) | (g << 8) | bl;
    }

    private static void v(VertexConsumer vc, Matrix4f m, double x, double y, double z, float u, float vv, int c, float a) {
        vc.addVertex(m, (float) x, (float) y, (float) z).setUv(u, vv)
          .setColor((c >> 16) & 255, (c >> 8) & 255, c & 255, (int) (Mth.clamp(a, 0f, 1f) * 255));
    }

    /** Cinta de cara a la camara por una lista de puntos (0 = cabeza). taper: ancho sqrt(f) y alpha cbrt como Fancy VFX. */
    private static void ribbon(VertexConsumer vc, Matrix4f m, Vec3 cp, List<Vec3> pts, float width, int c, float alpha, boolean taper) {
        int n = pts.size();
        if (n < 2) return;
        Vec3[] l = new Vec3[n], r = new Vec3[n];
        float[] al = new float[n];
        for (int i = 0; i < n; i++) {
            Vec3 p = pts.get(i).subtract(cp);
            Vec3 d = pts.get(Math.min(n - 1, i + 1)).subtract(pts.get(Math.max(0, i - 1)));
            Vec3 side = d.cross(p);
            double len = side.length();
            side = len < 1.0E-6 ? new Vec3(0, 1, 0) : side.scale(1 / len);
            float f = 1f - (float) i / (n - 1);
            float w = taper ? (float) Math.sqrt(f) * width : width;
            al[i] = taper ? (float) Math.cbrt(Math.max(0, f - 0.05)) * alpha : alpha;
            l[i] = p.add(side.scale(w * 0.5));
            r[i] = p.subtract(side.scale(w * 0.5));
        }
        for (int i = 0; i < n - 1; i++) {
            float u0 = (float) i / (n - 1), u1 = (float) (i + 1) / (n - 1);
            v(vc, m, l[i].x, l[i].y, l[i].z, u0, 0, c, al[i]);
            v(vc, m, r[i].x, r[i].y, r[i].z, u0, 1, c, al[i]);
            v(vc, m, r[i + 1].x, r[i + 1].y, r[i + 1].z, u1, 1, c, al[i + 1]);
            v(vc, m, l[i + 1].x, l[i + 1].y, l[i + 1].z, u1, 0, c, al[i + 1]);
        }
    }

    private static void spark(VertexConsumer vc, Matrix4f m, Vec3 cp, P q, float pt) {
        float f = (q.age + pt) / q.life;
        Vec3 h = new Vec3(q.x + q.vx * pt, q.y + q.vy * pt, q.z + q.vz * pt);
        Vec3 t = h.subtract(q.vx * 3, q.vy * 3, q.vz * 3);
        ribbon(vc, m, cp, List.of(h, t), q.size * (1 - f * 0.5f), mix(q.color, 0xFFFFFF, 0.4f), 1f - f, false);
    }

    private static void billboard(VertexConsumer vc, Matrix4f m, Vec3 c, Vector3f left, Vector3f up, float s, float rot, int col, float a) {
        float h = s * 0.5f, cs = Mth.cos(rot) * h, sn = Mth.sin(rot) * h;
        // ejes girados en el plano de la camara
        double lx = left.x() * cs + up.x() * sn, ly = left.y() * cs + up.y() * sn, lz = left.z() * cs + up.z() * sn;
        double ux = up.x() * cs - left.x() * sn, uy = up.y() * cs - left.y() * sn, uz = up.z() * cs - left.z() * sn;
        v(vc, m, c.x - lx - ux, c.y - ly - uy, c.z - lz - uz, 0, 1, col, a);
        v(vc, m, c.x + lx - ux, c.y + ly - uy, c.z + lz - uz, 1, 1, col, a);
        v(vc, m, c.x + lx + ux, c.y + ly + uy, c.z + lz + uz, 1, 0, col, a);
        v(vc, m, c.x - lx + ux, c.y - ly + uy, c.z - lz + uz, 0, 0, col, a);
    }

    private static void billboardUV(VertexConsumer vc, Matrix4f m, Vec3 c, Vector3f left, Vector3f up, float s, int col, float a) {
        float h = s * 0.5f;
        v(vc, m, c.x - left.x() * h - up.x() * h, c.y - left.y() * h - up.y() * h, c.z - left.z() * h - up.z() * h, 1, 1, col, a);
        v(vc, m, c.x + left.x() * h - up.x() * h, c.y + left.y() * h - up.y() * h, c.z + left.z() * h - up.z() * h, 0, 1, col, a);
        v(vc, m, c.x + left.x() * h + up.x() * h, c.y + left.y() * h + up.y() * h, c.z + left.z() * h + up.z() * h, 0, 0, col, a);
        v(vc, m, c.x - left.x() * h + up.x() * h, c.y - left.y() * h + up.y() * h, c.z - left.z() * h + up.z() * h, 1, 0, col, a);
    }

    private static void flat(VertexConsumer vc, Matrix4f m, Vec3 c, float s, int col, float a) {
        float h = s;
        v(vc, m, c.x - h, c.y, c.z - h, 0, 0, col, a);
        v(vc, m, c.x + h, c.y, c.z - h, 1, 0, col, a);
        v(vc, m, c.x + h, c.y, c.z + h, 1, 1, col, a);
        v(vc, m, c.x - h, c.y, c.z + h, 0, 1, col, a);
    }
}
