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
    /**
     * 1.0.2g: con un shaderpack de Iris (Complementary, Euphoria Patches, Astralex...) los efectos se dibujan con el
     * programa de particulas a luz maxima: el shaderpack los trata como particulas brillantes y les pone bloom. Sin
     * shaders se usa el de siempre. El formato PARTICLE (posicion, uv, color, luz) vale para los dos.
     */
    private static final RenderStateShard.ShaderStateShard SHADER = new RenderStateShard.ShaderStateShard(
            () -> shaderPack() ? GameRenderer.getParticleShader() : GameRenderer.getPositionTexColorShader());
    private static java.lang.reflect.Method irisInUse;
    private static Object irisApi;
    private static boolean irisChecked;

    /** 1.0.2g: hay un shaderpack de Iris en uso (por reflexion: Iris es opcional). */
    static boolean shaderPack() {
        if (!irisChecked) {
            irisChecked = true;
            try {
                Class<?> c = Class.forName("net.irisshaders.iris.api.v0.IrisApi");
                irisApi = c.getMethod("getInstance").invoke(null);
                irisInUse = c.getMethod("isShaderPackInUse");
            } catch (Throwable t) { irisApi = null; }
        }
        if (irisApi == null) return false;
        try { return (Boolean) irisInUse.invoke(irisApi); } catch (Throwable t) { return false; }
    }

    /** 1.0.2g: luz maxima en cada vertice (formato PARTICLE). */
    static final int FULL_LIGHT = 0xF000F0;
    private static final RenderType T_TRAIL = type("trail", RenderStateShard.LIGHTNING_TRANSPARENCY);
    private static final RenderType T_GLOW = type("glow", RenderStateShard.LIGHTNING_TRANSPARENCY);
    private static final RenderType T_RING = type("ring_px", RenderStateShard.LIGHTNING_TRANSPARENCY);
    private static final RenderType T_SMOKE = type("smoke", RenderStateShard.TRANSLUCENT_TRANSPARENCY);
    private static final RenderType T_SHELL = type("shell", RenderStateShard.TRANSLUCENT_TRANSPARENCY);

    private static final List<Trail> TRAILS = new ArrayList<>();
    private static final List<Beam> BEAMS = new ArrayList<>();
    private static final List<P> PARTS = new ArrayList<>();
    private static final List<P> PENDING = new ArrayList<>();
    private static boolean rendering;
    private static final RandomSource RND = RandomSource.create();
    private static ClientLevel lastLevel;

    private ClientVfx() {}

    private static RenderType type(String tex, RenderStateShard.TransparencyStateShard tr) {
        return RenderType.create("dpb_ai_" + tex, DefaultVertexFormat.PARTICLE, VertexFormat.Mode.QUADS, 1 << 16, false, false,
                RenderType.CompositeState.builder()
                        .setShaderState(SHADER)
                        .setTextureState(new RenderStateShard.TextureStateShard(ResourceLocation.fromNamespaceAndPath(Dpb.VFX_NAMESPACE, "textures/vfx/" + tex + ".png"), false, false))
                        .setTransparencyState(tr)
                        .setCullState(RenderStateShard.NO_CULL)
                        .setWriteMaskState(RenderStateShard.COLOR_WRITE)
                        .setLightmapState(RenderStateShard.LIGHTMAP)
                        .createCompositeState(false));
    }

    public static void init() {
        ClientHub.tick(ClientVfx::onTick);
        NeoForge.EVENT_BUS.addListener(ClientVfx::onCamera);
        ClientHub.render(ClientVfx::onRender);
        ClientHub.gui(ClientVfx::onGui);   // 1.0.5
    }

    /** 1.0.5: hasta que tick (del cliente) late el borde rojo del robo de vida. */
    private static int drainLeft, drainAge;

    /** 1.0.5: borde rojo que late (2 latidos por segundo, como un corazon) mientras te roban vida; se apaga en 10 ticks. */
    private static void onGui(net.neoforged.neoforge.client.event.RenderGuiEvent.Post e) {
        if (drainLeft <= 0) return;
        float t = drainAge + e.getPartialTick().getGameTimeDeltaPartialTick(false);
        float beat = (float) Math.pow(Math.abs(Mth.sin(t * (float) Math.PI / 10f)), 3);
        float a = (0.25f + 0.45f * beat) * Math.min(1f, drainLeft / 10f) * Math.min(1f, drainAge / 6f);
        var g = e.getGuiGraphics();
        int w = g.guiWidth(), h = g.guiHeight(), b = Math.max(12, Math.min(w, h) / 7), n = 10;
        for (int i = 0; i < n; i++) {   // franjas de fuera (opacas) a dentro (transparentes)
            int al = (int) (a * 255 * Math.pow(1 - i / (float) n, 2)), c = (al << 24) | 0xC00010;
            int x0 = b * i / n, x1 = b * (i + 1) / n;
            g.fill(x0, x0, w - x0, x1, c);                 // arriba
            g.fill(x0, h - x1, w - x0, h - x0, c);         // abajo
            g.fill(x0, x1, x1, h - x1, c);                 // izquierda
            g.fill(w - x1, x1, w - x0, h - x1, c);         // derecha
        }
    }

    // ---------- datos ----------
    private static final class Trail {
        int ent, color, len, miss, tk; float width, orb; boolean dead, seen, comet, sonic;
        final ArrayDeque<Vec3> pts = new ArrayDeque<>();
        Vec3 dir;   // 1.0.6: direccion suavizada (si dos posiciones llegan en el mismo tick, mv = 0 y la gota no se dibujaba: parpadeo)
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
    /** 1.0.2g: estela de fuego por el suelo (pilares sueltos de Chaos Prison): puntos x, suelo, z del camino, el primero el mas nuevo. */
    private static final class FTrail { int ent, life, age, col = -1; float size = 1, heat; Vec3 at;   // DPB mod 1.0.68: heat = laser grueso
         // DPB mod 1.0.66: at/col = rastro sin entidad (34 LASER)
        final java.util.ArrayDeque<double[]> pts = new java.util.ArrayDeque<>(); }
    private static final List<FTrail> FTRAILS = new ArrayList<>();
    /** 1.0.2h: pilares de luz que sustituyen a los beacons (siguen a su entidad; el servidor los renueva cada tick). */
    private static final class LPillar { int ent, color, life, age, tot; double lx, ly, lz, dx, dz; boolean has; Vec3 at, atO; }   // 1.0.5: tot = ticks desde que aparecio (fade in)   // 1.0.2j: at = posicion del servidor (si la entidad no esta en el cliente)
    private static final List<LPillar> LPILLARS = new ArrayList<>();
    /** 1.0.2h: onda de impacto de los dives (suelo + anillo vertical), distinta de la del Final Roar. */
    private static final class DWave { double x, y, z, maxR; float r; boolean big; int color, age, life; final it.unimi.dsi.fastutil.longs.Long2IntOpenHashMap gh = new it.unimi.dsi.fastutil.longs.Long2IntOpenHashMap(); }
    private static final List<DWave> DWAVES = new ArrayList<>();
    /** 1.0.2g: anillo de aviso pixelado en el suelo bajo una entidad. */
    private static final class GRing { int ent, life, age, color; float r; double x, z; int y = Integer.MIN_VALUE;  final it.unimi.dsi.fastutil.longs.Long2IntOpenHashMap gh = new it.unimi.dsi.fastutil.longs.Long2IntOpenHashMap(); }
    private static final List<GRing> GRINGS = new ArrayList<>();
    /** DPB 1.0: anillo de fuego de Set of Fools (uno a la vez): paneles de llama estirados sobre el suelo de cada tramo */
    private static final class FireRing { double x, y, z; float r, h; int color, life, age, nextFlare = 40; int[] ground; boolean remeasure;
        final List<double[]> flares = new ArrayList<>();
        int nextProm = 20; final List<double[]> proms = new ArrayList<>(); }   // DPB mod 1.0.34: protuberancias solares {angulo, medio arco, alto, edad, vida, inclinacion, erupcion, semilla}   // 1.0.22: remeasure (sin borrar el suelo: no parpadea) y llamaradas {a0, a1, edad, vida, giro}
    private static FireRing fireRing;
    private static final int RING_SEGS = 320;
    /** DPB 1.0, The Final Roar: luz que sale del dragon, temblor de camara y espiral de pilares (RoarSpiral) con el pilar central */
    private static final class Rays { int ent, color, life, age; }
    private static final List<Rays> RAYS = new ArrayList<>();
    private static float shakeAmp, bgShake; private static int shakeLife, shakeAge, shakeMode, bgShakeLife, bgShakeAge;
    private static final class Spiral { double x, y, z, top; int color, life, age; long start, rewind = -1; float r; }   // 1.0.2g: rewind = tick en que las espirales empiezan a volver atras
    private static Spiral spiral;
    /** zonas de impacto: circulo (hz 0) o rectangulo; se rellenan hasta el impacto y parpadean al final */
    private static final class Zone { double x, y, z; float r, hz; int color, life, age; }
    private static final List<Zone> ZONES = new ArrayList<>();
    /** marcos de luz (cajas o planos); se refrescan desde las funciones: uno nuevo en el mismo sitio sustituye al anterior */
    private static final class Frame { double x0, y0, z0, x1, y1, z1; int color, life, age; }
    private static final List<Frame> FRAMES = new ArrayList<>();
    /** rayos de neon: tramos (x0,y0,z0,x1,y1,z1,ancho) precalculados */
    private static final class Bolt { final List<double[]> segs = new ArrayList<>(); int color, life, age; double x, y, z; boolean line; }   // 1.0.4: line = mini rayo entre dos puntos (sin destello en el suelo)
    private static final List<Bolt> BOLTS = new ArrayList<>();
    /** aros giratorios (discos de obsidiana, ruedas del eye dash) */
    private static final class Spin { int ent, color, life, age, mode; float r, yaw, grow = 1, growO = 1; double x, y, z, ox, oy, oz; }   // 1.0.20: grow (rueda del eye dash)
    private static final List<Spin> SPINS = new ArrayList<>();
    /** haces de luz (VIRTUE-V) */
    private static final class LightBeam { int ent, color, life, age; float w, below, above; }
    private static final List<LightBeam> LIGHTBEAMS = new ArrayList<>();
    /** aura del dragon: modo 1 liberado (rosa), 2 Prime (grande + estela); boost = ticks de destello */
    /** 1.0.2g: estela del nucleo (pts) y de las puntas de las alas (wl, wr), en todos los modos. */
    private static final class DAura { int ent, mode, life, age, boost, boostMax; final java.util.ArrayDeque<Vec3> pts = new java.util.ArrayDeque<>(), wl = new java.util.ArrayDeque<>(), wr = new java.util.ArrayDeque<>(); }
    private static final List<DAura> DAURAS = new ArrayList<>();
    /** laseres de punteria (torres): final actual (ex) que persigue al objetivo (tx) */
    private static final class Laser { int ent, color, life, age; float w; double ex, ey, ez, ox, oy, oz, tx, ty, tz; boolean init; }
    private static final List<Laser> LASERS = new ArrayList<>();
    /** inscripciones de aparicion en el suelo */
    private static final class Sigil { double x, y, z; float r; int color, life, age, seed; }
    private static final List<Sigil> SIGILS = new ArrayList<>();
    /** Ender Grid: una oleada a la vez */
    private static final class Grid { double o1, o2, top, floor; int variant, hold, fall, color, age; boolean last; List<float[]> segs; }   // 1.0.5: segs = huella sobre el relieve (se calcula al empezar a caer)
    /** huellas de ENDER GRID en el suelo (una por oleada): fijas "hold" ticks y luego se apagan en "fade" */
    private static final class Print { List<float[]> segs; int color, hold, fade, age; }
    private static final List<Print> PRINTS = new ArrayList<>();
    private static Grid grid;
    /** jaula de la Chaos Prison */
    private static final class Cage { int ent, color, life, age; float half, lift, spin; }
    private static Cage cage;
    // DPB mod 1.0.30: sin blanco puro (con bloom se veia todo blanco): lavanda, rosa claro, violeta, ultravioleta, pervinca y azul claro
    private static final int[] PILLAR_COLS = {0xD9A0FF, 0xFF9CE6, 0xB26BFF, 0x8A55FF, 0x9FB2FF, 0x7E9CFF, 0xE6B6FF, 0xA77CFF};

    /** DPB mod 1.0.30: color del Final Roar que fluye suave por la paleta de los pilares (s cualquiera: es ciclico) / ejecutor: cliente */
    static int roarCol(float s) {
        float q = s - Mth.floor(s / PILLAR_COLS.length) * PILLAR_COLS.length;
        int i = (int) q;
        float f = q - i;
        return mix(PILLAR_COLS[i % PILLAR_COLS.length], PILLAR_COLS[(i + 1) % PILLAR_COLS.length], f * f * (3 - 2 * f));
    }

    /** DPB mod 1.0.30: posicion del dragon del Final Roar (encima del haz) o null si no hay haz / ejecutor: cliente (RoarFx) */
    static Vec3 roarCenter() { Spiral sp = spiral; return sp == null || sp.rewind >= 0 ? null : new Vec3(sp.x, sp.top + 2, sp.z); }
    private static final List<Emit> EMITS = new ArrayList<>();
    /** k: 0 brillo, 1 anillo horizontal, 2 humo, 3 chispa (raya en la direccion de la velocidad), 4 destello, 5 casquillo,
     *  2.5.0: 6 rayita fija (de x,y,z a +e), 7 destello plano en el suelo, 8 bolita; delay = ticks sin dibujar al principio */
    static final class P {   // 1.0.2g: visible para DeathCine
        int k, color, life, age, delay; double x, y, z, vx, vy, vz, ex, ey, ez; float size, grav, drag, spin, rot;
        boolean round;   // DPB mod 1.0.34: k 8/10/11 con sprite redondo (snow_dot) en vez del cuadrado pixelado (puff/shape)
    }

    /** 1.0.17: rutas del DEATHSTRIKE. */
    public static void debris(dpb.vfx.DebrisPayload p) { Debris.add(p); }
    /** DPB mod 1.0.27: borde de la isla que cae (Final Roar). */
    public static void isleFall(dpb.vfx.IsleFallPayload p) { IsleFall.add(p); }

    public static void route(dpb.vfx.RoutePayload p) { DeathVfx.route(p); }
    /** DPB mod 1.0.24: figura de /dpbvfx shape (la dibuja AttackFx.shape). Ejecutor: cliente. Forzar: /dpbvfx shape ... */
    public static void shape(dpb.vfx.ShapePayload p) { AttackFx.shape(p); }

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
                fr.remeasure = true;   // 1.0.22: el suelo se vuelve a medir sin borrarlo (antes ground = null: un fotograma sin llamas)
                fireRing = fr;
            }
            case VfxPayload.DEATHRAYS -> {
                // 1.0.2f: count 1 = mantener (The Final Roar suspendido): si ya esta, solo se alarga sin volver a crecer
                if (p.count() == 1) for (Rays o : RAYS) if (o.ent == p.ent()) { o.life = o.age + Math.max(2, p.life()); return; }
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
                sp.growO = sp.grow; sp.grow = (float) p.z2();   // 1.0.20
            }
            case VfxPayload.BOLT -> {
                if (p.speed() > 0) { if (BOLTS.size() < 400) BOLTS.add(boltLine(p.x(), p.y(), p.z(), p.x2(), p.y2(), p.z2(), p.color(), p.life(), p.count())); }   // 1.0.4
                else if (BOLTS.size() < 24) BOLTS.add(boltMake(p.x(), p.y(), p.z(), p.size(), p.color(), p.life(), p.count()));
            }
            case VfxPayload.FRAME -> {
                Frame fr = new Frame();
                fr.x0 = p.x(); fr.y0 = p.y(); fr.z0 = p.z(); fr.x1 = p.x2(); fr.y1 = p.y2(); fr.z1 = p.z2(); fr.color = p.color(); fr.life = Math.max(2, p.life());
                FRAMES.removeIf(o -> o.x0 == fr.x0 && o.y0 == fr.y0 && o.z0 == fr.z0 && o.x1 == fr.x1 && o.y1 == fr.y1 && o.z1 == fr.z1);
                if (FRAMES.size() < 32) FRAMES.add(fr);
            }
            case VfxPayload.GRID -> {
                if (p.size2() <= 0) { grid = null; return; }
                // 1.0.2i: si llega otra oleada antes de que caiga la anterior, la anterior deja igual su huella (antes se perdia)
                if (grid != null && grid.age <= grid.hold + grid.fall) gridLand(Minecraft.getInstance(), grid);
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
            // 1.0.2g: modo 3 = temblor ligero constante de fondo (no corta el temblor fuerte que este en marcha)
            case VfxPayload.SHAKE -> {
                if (p.count() == 3) { bgShake = p.size(); bgShakeLife = Math.max(1, p.life()); }
                else { shakeAmp = p.size(); shakeLife = Math.max(1, p.life()); shakeAge = 0; shakeMode = p.count(); }
            }
            case VfxPayload.CINEMA -> {
                if (p.count() == 1) Cinema.follow(p.ent(), new Vec3(p.x(), p.y(), p.z()), p.life(), (int) p.size(), p.size2(), p.speed());
                else if (p.count() == 2) Cinema.stopFollow();
                else Cinema.start(p.ent(), p.life());
            }
            case VfxPayload.FIGURE -> Intro.figure(p.ent(), new Vec3(p.x(), p.y(), p.z()), p.tex(), p.size(), p.count() == 1, p.life());
            case VfxPayload.EYE -> Intro.eye(p.ent(), new Vec3(p.x(), p.y(), p.z()), p.size(), p.life());
            case VfxPayload.SHOCKWAVE -> {
                // 1.0.2b: destello y onda de anillos concentricos (Intro.drawShock) hasta "size" bloques
                float r = p.size();
                flash(p.x(), p.y(), p.z(), 0xFFFFFF, 18, 8);
                flash(p.x(), p.y(), p.z(), 0xD060FF, 40, 16);
                Intro.shock(new Vec3(p.x(), p.y(), p.z()), r, p.life());
            }
            case VfxPayload.SPIRAL -> {
                if (p.size() <= 0) { spiral = null; LIFT.clear(); return; }
                Spiral sp = spiral != null ? spiral : new Spiral();
                sp.x = p.x(); sp.y = p.y(); sp.z = p.z(); sp.top = p.y2(); sp.color = p.color(); sp.r = p.size();
                sp.start = p.count(); sp.life = sp.age + p.life(); sp.rewind = (long) p.x2();
                spiral = sp;
            }
            case VfxPayload.BATTLEFX -> BattleFx.add(p);   // 1.0.15
            case VfxPayload.PUFF -> AttackFx.puff(p);       // DPB mod 1.0.23
            case VfxPayload.LINES -> AttackLines.add(p);    // DPB mod 1.0.28
            case VfxPayload.CINESKIP -> CineSkip.handle(p); // DPB mod 1.0.28: salto de cinematicas
            case VfxPayload.TOWERFX -> TowerFx.handle(p);   // DPB mod 1.0.35: torres de Chaos Prison
            case VfxPayload.ORBFX -> OrbFx.handle(p);         // DPB mod 1.0.42: orbes
            case VfxPayload.CPDEATH -> CpDeath.handle(p);     // DPB mod 1.0.44: muerte vanilla de Chaos Prison
            case VfxPayload.BOUNCING -> BouncingFx.handle(p);   // DPB mod 1.0.36: BILINEAR/TRILINEAR BOUNCING
            case VfxPayload.RAIDFX -> {
                if (p.count() == 4) BossOrbFx.handle(p);   // DPB mod 1.0.34: orbe del jefe de la raid
                else if (p.count() == 3) ChestFairy.handle(p.ent(), new Vec3(p.x(), p.y(), p.z()), p.life(), p.x2(), p.y2(), p.color() == 1);   // 1.0.20: + giro del laser   // 1.0.13: cofre de la raid
                else RaidFx.add(p.count(), new Vec3(p.x(), p.y(), p.z()), new Vec3(p.x2(), p.y2(), p.z2()), p.color(), p.size());   // 1.0.12
            }
            case VfxPayload.PSHOT -> PixelShots.shot(p.ent(), p.x(), p.y(), p.z(), 0, 0, 0, p.color(), p.size(), p.life());   // 1.0.5
            case VfxPayload.PHIT -> PixelShots.hit(p.x(), p.y(), p.z(), p.color(), p.size());                    // 1.0.5
            case VfxPayload.BLACKHOLE -> BlackHoles.sync(p.ent(), p.x(), p.y(), p.z(), p.life(), p.count());   // 1.0.6
            case VfxPayload.DSLINE -> DeathVfx.line(p.ent(), p.x(), p.y(), p.z(), p.x2(), p.y2(), p.z2(), p.tex(), p.size(), p.life());   // 1.0.6
            case VfxPayload.DSKANJI -> DeathVfx.kanji(p.x(), p.y(), p.z(), p.speed(), p.size(), p.life());
            case VfxPayload.DRAIN -> { if (drainLeft <= 0) drainAge = 0; drainLeft = Math.max(drainLeft, p.life()); }   // 1.0.5
            case VfxPayload.COMET -> {
                TRAILS.removeIf(t -> t.ent == p.ent());
                Trail t = new Trail();
                t.ent = p.ent(); t.color = p.color(); t.width = p.size(); t.len = Math.max(2, p.life()); t.orb = p.size(); t.comet = true;
                TRAILS.add(t);
            }
            case VfxPayload.BLASTWAVE -> blastwave(p.x(), p.y(), p.z(), p.size());
            case VfxPayload.FIRETRAIL -> {
                FTrail ft = null;
                for (FTrail o : FTRAILS) if (o.ent == p.ent()) ft = o;
                if (ft == null) { if (FTRAILS.size() >= 96) return; ft = new FTrail();   // 1.0.5: antes 16: solo los primeros laseres tenian fuego
                     ft.ent = p.ent(); FTRAILS.add(ft); }
                ft.life = ft.age + Math.max(2, p.life()); ft.size = Math.max(0.5f, p.size());
            }
            case VfxPayload.FOG -> {   // 1.0.3: count 2 = cielo limpio (skyclear)
                if (p.count() == 2) EndAtmosphere.clear(p.size() > 0.5f);
                else EndAtmosphere.fog(p.size(), p.life());
            }
            case VfxPayload.VFIG -> {   // 1.0.3: fotograma de las figuras de VIRTUE
                float[] pts = vfigData(p.tex());
                if (pts == null) return;
                VFigure vf = new VFigure();
                vf.pts = pts; vf.x = p.x(); vf.y = p.y(); vf.z = p.z(); vf.yaw = (float) p.x2(); vf.pitch = (float) p.y2();
                vf.life = Math.max(1, p.life()); vf.nf = p.count() != 0; vf.ground = p.tex().startsWith("ra") || p.tex().startsWith("cdrop");
                vf.eye = p.tex().startsWith("ea");   // 1.0.5: el ojo de VIRTUE-H lleva anillos y lineas animados
                if (vf.eye) for (int i = 0; i < pts.length; i += 7) if (pts[i] == 0) vf.rad = Math.max(vf.rad, (float) Math.sqrt(pts[i + 1] * pts[i + 1] + pts[i + 2] * pts[i + 2]));
                String key = p.tex().replaceAll("_.*", "") + Math.round(p.x()) + "," + Math.round(p.z());
                // 1.0.6: sin parpadeo: los fotogramas de espera llegan cada 3 ticks y vivian 2 (un tick vacio cada vez).
                // Ahora viven 6 y el anterior se funde con el nuevo (prev) en vez de desaparecer de golpe.
                vf.life = Math.max(6, vf.life);
                VFigure old = VFIGS.get(key);
                if (old != null) { vf.prev = old.pts; vf.prevNf = old.nf; vf.born = old.born; vf.rad = Math.max(vf.rad, old.rad); }
                else vf.born = mc().level == null ? 0 : mc().level.getGameTime();
                VFIGS.put(key, vf);
            }
            case VfxPayload.DIVEWAVE -> {   // 1.0.2h
                DWave w = new DWave();
                w.x = p.x(); w.y = p.y(); w.z = p.z(); w.r = Math.max(4f, p.size()); w.color = p.color(); w.life = Math.max(16, p.life());
                // 1.0.3: las ondas grandes (dives) no se paran: siguen a la misma velocidad hasta recorrer toda la isla
                w.big = w.r >= 14;
                if (w.big) {
                    w.maxR = Math.sqrt(w.x * w.x + w.z * w.z) + 145;
                    int t = 0;
                    while (dwRadius(w, t) < w.maxR && t < 600) t++;
                    w.life = t + 20;
                }
                if (DWAVES.size() < 12) DWAVES.add(w);
                for (int i = 0; i < 26; i++) {   // polvo pixelado que salta del centro
                    double a = RND.nextDouble() * Math.PI * 2, sp = 0.3 + RND.nextDouble() * 0.5;
                    P q = add(3, w.x, w.y + 0.3, w.z, i % 3 == 0 ? 0xFFFFFF : w.color, 0.1f + RND.nextFloat() * 0.08f, 12 + RND.nextInt(10));
                    q.vx = Math.cos(a) * sp; q.vz = Math.sin(a) * sp; q.vy = 0.2 + RND.nextDouble() * 0.4; q.grav = 0.04f; q.drag = 0.9f;
                }
            }
            case VfxPayload.PILLAR -> {   // 1.0.2h
                LPillar lp = null;
                for (LPillar o : LPILLARS) if (o.ent == p.ent()) { lp = o; break; }
                if (lp == null) { lp = new LPillar(); lp.ent = p.ent(); LPILLARS.add(lp); }
                lp.color = p.color(); lp.life = Math.max(3, p.life()); lp.age = 0;
                lp.atO = lp.at == null ? new Vec3(p.x(), p.y(), p.z()) : lp.at; lp.at = new Vec3(p.x(), p.y(), p.z());   // 1.0.2j
            }
            case VfxPayload.DEATHCINE -> DeathCine.start(p.ent(), new Vec3(p.x(), p.y(), p.z()), p.count(), p.color());   // 1.0.2h; 1.0.27: torres
            case VfxPayload.GROUNDRING -> {
                GRing g = null;
                for (GRing o : GRINGS) if (o.ent == p.ent()) g = o;
                if (g == null) { if (GRINGS.size() >= 24) return; g = new GRing(); g.ent = p.ent(); GRINGS.add(g); }
                g.life = g.age + Math.max(2, p.life()); g.color = p.color(); g.r = p.size();
                // 1.0.5: posicion del servidor (si la entidad no esta en el cliente, p. ej. un marcador)
                if (p.x() != 0 || p.z() != 0) {
                    if (g.y != Integer.MIN_VALUE && (Math.abs(g.x - p.x()) > 0.01 || Math.abs(g.z - p.z()) > 0.01)) g.gh.clear();
                    g.x = p.x(); g.z = p.z();
                    g.y = mc().level == null ? Integer.MIN_VALUE : mc().level.getHeight(net.minecraft.world.level.levelgen.Heightmap.Types.MOTION_BLOCKING_NO_LEAVES, Mth.floor(g.x), Mth.floor(g.z));
                }
            }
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
    /** 1.0.2i: textura cualquiera (p. ej. un item de otro mod) con transparencia normal y sin suavizar (pixel art). */
    static RenderType textureType(ResourceLocation tex) {
        return SPRITE_TYPES.computeIfAbsent("tex#" + tex, k -> RenderType.create("dpb_tex_" + tex.getNamespace() + "_" + tex.getPath().replace('/', '_').replace('.', '_'),
                DefaultVertexFormat.PARTICLE, VertexFormat.Mode.QUADS, 1 << 12, false, false,
                RenderType.CompositeState.builder()
                        .setShaderState(SHADER)
                        .setTextureState(new RenderStateShard.TextureStateShard(tex, false, false))
                        .setTransparencyState(RenderStateShard.TRANSLUCENT_TRANSPARENCY)
                        .setCullState(RenderStateShard.NO_CULL)
                        .setWriteMaskState(RenderStateShard.COLOR_WRITE)
                        .setLightmapState(RenderStateShard.LIGHTMAP)
                        .createCompositeState(false)));
    }

    static RenderType spriteType(String tex, boolean alpha, boolean blur) {
        return SPRITE_TYPES.computeIfAbsent(tex + (alpha ? "#a" : "#add") + (blur ? "#b" : ""), k -> RenderType.create("dpb_ai_sp_" + k.replace('#', '_'),
                DefaultVertexFormat.PARTICLE, VertexFormat.Mode.QUADS, 1 << 14, false, false,
                RenderType.CompositeState.builder()
                        .setShaderState(SHADER)
                        .setTextureState(new RenderStateShard.TextureStateShard(ResourceLocation.fromNamespaceAndPath(Dpb.VFX_NAMESPACE, "textures/vfx/" + tex + ".png"), blur, false))
                        .setTransparencyState(alpha ? RenderStateShard.TRANSLUCENT_TRANSPARENCY : RenderStateShard.LIGHTNING_TRANSPARENCY)
                        .setCullState(RenderStateShard.NO_CULL)
                        .setWriteMaskState(RenderStateShard.COLOR_WRITE)
                        .setLightmapState(RenderStateShard.LIGHTMAP)
                        .createCompositeState(false)));
    }

    static P add(int k, double x, double y, double z, int color, float size, int life) {
        P q = new P();
        q.k = k; q.x = x; q.y = y; q.z = z; q.color = color; q.size = size; q.life = Math.max(1, life); q.drag = 0.9f;
        // 1.0.2: lo que nace mientras se dibuja (auras, espirales...) espera en PENDING: anadir a PARTS mientras un for
        // la recorre tiraba el juego (ConcurrentModificationException en onRender)
        if (PARTS.size() + PENDING.size() < 4000) (rendering ? PENDING : PARTS).add(q);
        return q;
    }
    /** 1.0.2g: temblor de camara desde el cliente (muerte cinematografica); no baja uno mas fuerte en marcha. */
    static void shake(float amp, int life) {
        if (shakeLife > 0 && shakeAmp > amp) return;
        shakeAmp = amp; shakeLife = Math.max(1, life); shakeAge = 0; shakeMode = 0;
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
    private static net.minecraft.client.multiplayer.ClientLevel lastLevel2;   // 1.0.5
    private static void onTick(ClientTickEvent.Post e) {
        Minecraft mc = Minecraft.getInstance();
        if (mc.level != lastLevel) { fireRing = null; spiral = null; RAYS.clear(); ZONES.clear(); FRAMES.clear(); BOLTS.clear(); SPINS.clear(); LIGHTBEAMS.clear(); DAURAS.clear(); LASERS.clear(); FTRAILS.clear(); GRINGS.clear(); SIGILS.clear(); grid = null; PRINTS.clear(); cage = null; shakeLife = 0; bgShake = 0; LIFT.clear(); groundFaces = null; groundH = null; groundNext = null; groundRow = Integer.MIN_VALUE; AURAS.clear(); EMITS.clear(); TRAILS.clear(); BEAMS.clear(); PARTS.clear(); PENDING.clear(); SPRITES.clear(); IMPACTS.clear(); lastLevel = mc.level; }
        if (mc.level != lastLevel2) { PixelShots.clear(); BlackHoles.clear(); DeathVfx.clear(); drainLeft = 0; lastLevel2 = mc.level; }   // 1.0.5
        if (mc.level == null || mc.isPaused()) return;
        if (drainLeft > 0) { drainLeft--; drainAge++; }   // 1.0.5
        if (!PixelShots.empty()) PixelShots.tick(mc);    // 1.0.5
        if (!BlackHoles.empty()) BlackHoles.tick(mc);    // 1.0.6
        if (!DeathVfx.empty()) DeathVfx.tick();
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
            if (t.comet && t.pts.size() >= 2) {   // 1.0.6
                Vec3 mv0 = t.pts.peekFirst().subtract(t.pts.stream().skip(1).findFirst().get());
                if (mv0.lengthSqr() > 0.0025) {
                    Vec3 n = mv0.normalize();
                    t.dir = t.dir == null ? n : t.dir.scale(0.35).add(n.scale(0.65));
                    if (t.dir.lengthSqr() < 1e-4) t.dir = n; else t.dir = t.dir.normalize();
                }
            }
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
                        P q = add(2, c.x, c.y, c.z, t.color == 0xFF8A1A ? 0x0A0808 : 0x1C0A2A, Math.min(t.orb, 1.2f) * (1.8f + RND.nextFloat() * 0.9f)   /* 1.0.5: humo con tope (bolas grandes) */, 24 + RND.nextInt(12));   // 2.7.0: x1.8
                        q.vx = 0; q.vy = 0.01; q.vz = 0; q.drag = 0.9f; q.spin = (RND.nextFloat() - 0.5f) * 0.05f; q.rot = RND.nextFloat() * 6.28f;
                    }
                    for (int i = 0; i < 2; i++) {
                        double a = RND.nextDouble() * Math.PI * 2, rr = t.orb * (0.7 + RND.nextDouble() * 0.9), back = RND.nextDouble() * sp;
                        Vec3 c = b.subtract(d.scale(back)).add(r.scale(Math.cos(a) * rr)).add(u.scale(Math.sin(a) * rr));
                        double ln = 0.4 + RND.nextDouble() * 0.6;
                        P q = add(6, c.x, c.y, c.z, t.color == 0xFF8A1A ? 0xFF9A2A : mix(t.color, 0xFFFFFF, 0.3f), 0.05f, 6 + RND.nextInt(6));   // 1.0.5: morado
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
        FTRAILS.removeIf(ft -> fireTrailTick(mc, ft));
        LPILLARS.removeIf(lp -> lightPillarTick(mc, lp));
        VFIGS.values().removeIf(vf -> ++vf.age > vf.life);   // 1.0.3
        DWAVES.removeIf(w -> { diveWaveTick(mc, w); return ++w.age > w.life; });
        GRINGS.removeIf(g -> {
            Entity en = mc.level.getEntity(g.ent);
            if (en != null) { if (Math.abs(g.x - en.getX()) > 0.01 || Math.abs(g.z - en.getZ()) > 0.01) g.gh.clear(); g.x = en.getX(); g.z = en.getZ(); g.y = mc.level.getHeight(net.minecraft.world.level.levelgen.Heightmap.Types.MOTION_BLOCKING_NO_LEAVES, Mth.floor(g.x), Mth.floor(g.z)); }
            return ++g.age >= g.life + 4 || g.y == Integer.MIN_VALUE;
        });
        if (fireRing != null && ++fireRing.age >= fireRing.life) fireRing = null;
        raysTick(mc);   // 1.0.27
        RAYS.removeIf(r -> ++r.age >= r.life || mc.level.getEntity(r.ent) == null);
        if (shakeLife > 0 && ++shakeAge >= shakeLife) shakeLife = 0;
        bgShakeAge++;
        if (bgShakeLife > 0 && --bgShakeLife <= 0) bgShake = 0;
        if (spiral != null && ++spiral.age >= spiral.life) { spiral = null; LIFT.clear(); groundFaces = null; groundH = null; groundNext = null; }
        if (spiral != null) {
            liftTick(mc, spiral); liftPlayer(mc, spiral);
            // 1.0.2g: en The Final Roar no hay musica (ni la vanilla del dragon): solo explosiones
            mc.getMusicManager().stopPlaying();
            if ((mc.level.getGameTime() & 15) == 0) mc.getSoundManager().stop(null, net.minecraft.sounds.SoundSource.MUSIC);
        }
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
        if (grid != null && ++grid.age == grid.hold && mc.level != null && mc.player != null) grid.segs = gridPrint(mc, grid);   // 1.0.5
        if (grid != null && grid.age == grid.hold + grid.fall + 1) gridLand(mc, grid);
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
        rendering = true;
        try {
            render(e);
        } finally {
            VfxBuffers.flush();   // 1.0.2h: se dibuja ya (con shaders, antes de que pinten el cielo encima)
            rendering = false;
            if (!PENDING.isEmpty()) { PARTS.addAll(PENDING); PENDING.clear(); }
        }
    }

    private static void render(RenderLevelStageEvent e) {
        if (TRAILS.isEmpty() && BEAMS.isEmpty() && PARTS.isEmpty() && SPRITES.isEmpty() && IMPACTS.isEmpty() && fireRing == null && RAYS.isEmpty() && spiral == null && ZONES.isEmpty() && FRAMES.isEmpty() && BOLTS.isEmpty() && SPINS.isEmpty() && LIGHTBEAMS.isEmpty() && DAURAS.isEmpty() && LASERS.isEmpty() && SIGILS.isEmpty() && grid == null && PRINTS.isEmpty() && cage == null && FTRAILS.isEmpty() && GRINGS.isEmpty() && LPILLARS.isEmpty() && DWAVES.isEmpty() && VFIGS.isEmpty() && PixelShots.empty() && BlackHoles.empty() && DeathVfx.empty()) return;   // 1.0.5: + PixelShots
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) return;
        Camera cam = e.getCamera();
        Vec3 cp = cam.getPosition();
        float pt = e.getPartialTick().getGameTimeDeltaPartialTick(false);
        Matrix4f m = e.getPoseStack() != null ? e.getPoseStack().last().pose() : new Matrix4f();
        MultiBufferSource.BufferSource bs = VfxBuffers.get();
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
            if (q.k != 10 || q.age < q.delay || q.round) continue;
            float f = (q.age + pt) / q.life;
            Vec3 c = q.grav == 0 && q.vy == 0 ? new Vec3(q.x - cp.x, q.y + 0.05 - cp.y, q.z - cp.z) : pos(q, pt, cp);
            billboardUV(ec, m, c, left, up, q.size, q.color, f < 0.7f ? 1f : 1f - (f - 0.7f) / 0.3f);
        }
        // 2.8.0: explosion pixelada: bolitas cuadradas (k 8), chispas en cadena (k 11); 2.9.0: las ondas (k 9) son cuadrados de linea fina (arriba)
        for (P q : PARTS) {
            if (q.age < q.delay || q.round) continue;
            float f = (q.age - q.delay + pt) / (q.life - q.delay);
            if (q.k == 8) {
                billboardUV(ec, m, pos(q, pt, cp), left, up, q.size * 1.2f, q.color, f < 0.6f ? 1f : 1f - (f - 0.6f) / 0.4f);
            } else if (q.k == 21) {   // DPB mod 1.0.45: gota de lava rectangular, alargada en la direccion en que va (lavaDrop)
                Vec3 h = pos(q, pt, cp), dv = new Vec3(q.vx, q.vy, q.vz);
                double sp = dv.length();
                dv = sp < 1e-4 ? new Vec3(0, 1, 0) : dv.scale(1 / sp);
                double len = q.size * 2.2 + Math.min(0.9, sp * 2.5);
                float al = f < 0.6f ? 1f : 1f - (f - 0.6f) / 0.4f;
                Intro.ribbon(ec, m, h.subtract(dv.scale(len * 0.5)), h.add(dv.scale(len * 0.5)), q.size, q.color, al);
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
        // DPB mod 1.0.34: motas redondas (k 8, 10 y 11 con round): las de puff/shape, sin cuadrados / ejecutor: cliente / forzar: /dpbvfx puff glow ~ ~1 ~ 1 1 1 0.1 30 1 ff00ff
        VertexConsumer rd = bs.getBuffer(spriteType("snow_dot", true, true));
        for (P q : PARTS) {
            if (!q.round || q.age < q.delay || (q.k != 8 && q.k != 10 && q.k != 11)) continue;
            float f = (q.age - q.delay + pt) / Math.max(1, q.life - q.delay);
            Vec3 c = q.k == 10 && q.grav == 0 && q.vy == 0 ? new Vec3(q.x - cp.x, q.y + 0.05 - cp.y, q.z - cp.z) : pos(q, pt, cp);
            billboardUV(rd, m, c, left, up, q.size * 1.6f, q.color, f < 0.6f ? 1f : 1f - (f - 0.6f) / 0.4f);
            billboardUV(rd, m, c, left, up, q.size * 0.7f, mix(q.color, 0xFFFFFF, 0.6f), f < 0.6f ? 0.9f : 0.9f * (1f - (f - 0.6f) / 0.4f));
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
        // 1.0.5: destellos de 4 puntas (k 19) de los proyectiles pixelados: crecen, titilan y se apagan
        VertexConsumer s4 = bs.getBuffer(spriteType("spark4", false));
        for (P q : PARTS) {
            if (q.k != 19 || q.age < q.delay) continue;
            float f = (q.age - q.delay + pt) / Math.max(1, q.life - q.delay);
            float sz = q.size * (f < 0.3f ? f / 0.3f : 1f - (f - 0.3f) * 0.6f) * (0.85f + 0.15f * Mth.sin((q.age + pt) * 2.1f));
            billboard(s4, m, pos(q, pt, cp), left, up, sz, q.rot, q.color, f < 0.6f ? 1f : 1f - (f - 0.6f) / 0.4f);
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
        if (!FTRAILS.isEmpty()) fireTrailsDraw(bs, m, cp, mc, left, pt);
        if (!LPILLARS.isEmpty()) lightPillarsDraw(bs, m, cp, mc, pt);
        if (!DWAVES.isEmpty()) diveWavesDraw(bs, m, cp, mc, pt, left, up);
        if (!GRINGS.isEmpty()) groundRingsDraw(bs, m, cp, mc, pt);
        if (!LASERS.isEmpty()) lasersDraw(bs, m, cp, mc, pt);
        if (!SIGILS.isEmpty()) sigilsDraw(bs, m, cp, left, up, pt);
        if (!VFIGS.isEmpty()) vfigsDraw(bs, m, cp, mc, left, up);   // 1.0.3
        PixelShots.draw(bs, m, cp, pt, left, up);   // 1.0.5
        if (!BlackHoles.empty()) BlackHoles.draw(bs, m, cp, pt, left, up);   // 1.0.6
        if (!DeathVfx.empty()) DeathVfx.draw(bs, m, cp, pt, left, up);
        if (grid != null) gridDraw(bs, m, cp, pt);
        if (!PRINTS.isEmpty()) printsDraw(bs, m, cp, pt);
        if (cage != null) cageDraw(bs, m, cp, mc, pt);
        // 2.6.0: proyectil cometa = una textura de gota (drop) a lo largo del movimiento, de cara a la camara alrededor del eje;
        // visto de frente se funde con la cabeza redonda (drop_head) para que no desaparezca
        bs.endBatch(spriteType("smoke_px", true));   // 2.8.0: el humo se dibuja antes: la gota queda encima
        bs.endBatch(T_SMOKE);
        for (Trail t : TRAILS) {
            if (!t.comet || t.dead) continue;
            Entity en = mc.level.getEntity(t.ent);
            if (en == null) continue;
            Vec3 hd = center(en, pt), c = hd.subtract(cp);
            if (t.dir == null) {   // 1.0.6: aun sin direccion: solo la cabeza (antes no se dibujaba nada)
                billboardUV(bs.getBuffer(spriteType(t.color != 0xFF8A1A ? "drop_head_purple" : "drop_head", true)), m, c, left, up, t.orb * 2.4f, 0xFFFFFF, 1f);
                continue;
            }
            Vec3 d = t.dir;
            double dl = c.length();
            float k = dl < 1e-4 ? 1f : (float) Math.abs(d.dot(c.scale(1 / dl)));
            float W = t.orb * 2.4f, L = W * 4f;   // 3.0.0: cola el doble de larga (textura 16x64)
            Vec3 side = d.cross(c);
            side = side.lengthSqr() < 1e-8 ? new Vec3(0, 1, 0) : side.normalize().scale(W * 0.5);
            Vec3 fr = c.add(d.scale(W * 0.5)), bk = fr.subtract(d.scale(L));
            float ad = Mth.clamp((1f - k) * 3f, 0f, 1f);
            boolean pur = t.color != 0xFF8A1A;   // 1.0.5: gota morada (tools/recolor_drop.py)
            VertexConsumer dc = bs.getBuffer(spriteType(pur ? "drop_purple" : "drop", true));
            v(dc, m, fr.x - side.x, fr.y - side.y, fr.z - side.z, 0, 0, 0xFFFFFF, ad);
            v(dc, m, fr.x + side.x, fr.y + side.y, fr.z + side.z, 1, 0, 0xFFFFFF, ad);
            v(dc, m, bk.x + side.x, bk.y + side.y, bk.z + side.z, 1, 1, 0xFFFFFF, ad);
            v(dc, m, bk.x - side.x, bk.y - side.y, bk.z - side.z, 0, 1, 0xFFFFFF, ad);
            float ah = Mth.clamp((k - 0.55f) * 3f, 0f, 1f);
            if (ah > 0) billboardUV(bs.getBuffer(spriteType(pur ? "drop_head_purple" : "drop_head", true)), m, c, left, up, W, 0xFFFFFF, ah);
        }
        bs.endBatch();
        bs.endBatch(T_TRAIL);
        bs.endBatch(T_GLOW);
        bs.endBatch(T_RING);
        bs.endBatch(T_SMOKE);
    }

    // ---------- The Final Roar ----------
    /** Temblor: giro de camara que se calma con el tiempo. */
    // DPB mod 1.0.25: temblores de camara; nada si el repartidor (ClientHub) esta parado, asi no se queda temblando fuera del End / ejecutor: ComputeCameraAngles / forzar: /dpbvfx shake
    private static void onCamera(net.neoforged.neoforge.client.event.ViewportEvent.ComputeCameraAngles e) {
        if (!ClientHub.live()) return;
        if (bgShake > 0) {   // 1.0.2g: temblor de fondo
            float bt = bgShakeAge + (float) e.getPartialTick();
            e.setPitch(e.getPitch() + Mth.sin(bt * 1.9f) * bgShake);
            e.setYaw(e.getYaw() + Mth.sin(bt * 1.3f + 2.1f) * bgShake);
            e.setRoll(e.getRoll() + Mth.sin(bt * 2.7f + 0.4f) * bgShake * 0.7f);
        }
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
    /**
     * DPB mod 1.0.27: luz del Final Roar (y de DEATHRAYS) compatible con shaders: haces suaves de cara a la camara con la textura
     * glow (antes triangulos duros de px, que con un pack de Iris no se veian bien); con shaders se dibujan con transparencia normal
     * en vez de aditiva. Alrededor del dragon: nucleo que palpita, dos anillos inclinados que giran y arcos de energia que
     * chisporrotean; las motas que caen hacia el las suelta raysTick. Ejecutor: cliente / forzar: /dpb skip roar
     */
    private static void raysDraw(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, Minecraft mc, float pt) {
        boolean sp = shaderPack();
        float k = sp ? 0.7f : 1f;   // con shaders, transparencia normal: algo menos opaco para no tapar al dragon
        VertexConsumer vc = bs.getBuffer(spriteType("glow", sp, true));
        for (Rays r : RAYS) {
            Entity en = mc.level.getEntity(r.ent);
            if (en == null) continue;
            Vec3 c = center(en, pt).subtract(cp);
            float t = r.age + pt, grow = Math.min(1f, t / 48f), fade = Mth.clamp((r.life - t) / 10f, 0, 1);   // 1.0.27: se renueva cada 100 ticks sin atenuarse
            float gt = mc.level.getGameTime() + pt;
            RandomSource rs = RandomSource.create(r.ent * 31L);
            float spin = gt * 0.008f;
            int flashSeed = (int) (gt / 3);
            // haces: giran despacio, crecen y menguan, cambian de color y unos cuantos destellan en blanco cada 3 ticks
            for (int i = 0; i < 48; i++) {
                double yaw = rs.nextDouble() * Math.PI * 2 + spin * (0.6 + rs.nextDouble()), pit = Math.asin(rs.nextDouble() * 2 - 1) + Mth.sin(gt * 0.015f + i) * 0.3;
                Vec3 d = new Vec3(Math.cos(pit) * Math.cos(yaw), Math.sin(pit), Math.cos(pit) * Math.sin(yaw));
                double pulse = 0.65 + 0.35 * Mth.sin(gt * 0.12f + i * 1.3f);
                float len = (float) ((24 + rs.nextDouble() * 64) * grow * pulse), w = (float) ((2.2 + rs.nextDouble() * 3.6) * grow);
                boolean flash = Math.floorMod(Integer.rotateLeft(i * 0x9E3779B9 ^ flashSeed * 0x85EBCA6B, 13), 4) == 0;
                int col = flash ? 0xFFFFFF : PILLAR_COLS[Math.floorMod(i + (int) (gt * 0.15f), PILLAR_COLS.length)];
                float a = fade * k * (flash ? 0.95f : 0.6f);
                // en 4 tramos: ancho y brillo bajan hacia la punta (cono de luz suave)
                Vec3 prev = c.add(d.scale(1.5));
                for (int s = 1; s <= 4; s++) {
                    float u0 = (s - 1) / 4f, u1 = s / 4f;
                    Vec3 nx = c.add(d.scale(1.5 + len * u1 * (flash ? 1.2 : 1)));
                    Intro.ribbon(vc, m, prev, nx, w * (1 - u0 * 0.7f), col, a * (1 - u0 * 0.85f));
                    if (s <= 2) Intro.ribbon(vc, m, prev, nx, w * 0.3f * (1 - u0), 0xFFFFFF, a * (1 - u0));
                    prev = nx;
                }
            }
            // nucleo que palpita (tres capas) de cara a la camara
            Camera cam = mc.gameRenderer.getMainCamera();
            Vector3f l = cam.getLeftVector(), u = cam.getUpVector();
            float beat = 1 + 0.12f * Mth.sin(gt * 0.5f) + 0.06f * Mth.sin(gt * 1.7f);
            glowQuad(vc, m, c, l, u, 34 * grow * beat, 0x8E24FF, 0.35f * fade * k);
            glowQuad(vc, m, c, l, u, 18 * grow * beat, 0xE04CFF, 0.6f * fade * k);
            glowQuad(vc, m, c, l, u, 8 * grow * beat, 0xFFFFFF, 0.9f * fade * k);
            // DPB mod 1.0.30: aura del centro (al estilo del aura de los cristales del End con shaders, hecha aqui): motas suaves que giran
            // en una esfera que respira, un velo grande y haces verticales finos que dan vueltas, todo con la paleta de los pilares
            for (int i = 0; i < 18; i++) {
                float yy = 1 - 2 * (i + 0.5f) / 18f, rr = Mth.sqrt(1 - yy * yy), an = i * 2.399963f + gt * (0.02f + 0.01f * (i % 3));
                float rad = (9 + 2.5f * Mth.sin(gt * 0.05f + i)) * grow;
                Vec3 q = c.add(Mth.cos(an) * rr * rad, yy * rad * 0.8f, Mth.sin(an) * rr * rad);
                glowQuad(vc, m, q, l, u, (7 + 3 * Mth.sin(gt * 0.09f + i * 1.7f)) * grow, roarCol(gt * 0.01f + i * 0.45f), 0.28f * fade * k);
            }
            glowQuad(vc, m, c, l, u, 60 * grow * (1 + 0.08f * Mth.sin(gt * 0.07f)), roarCol(gt * 0.008f), 0.16f * fade * k);
            for (int i = 0; i < 6; i++) {
                float an = i * Mth.TWO_PI / 6 + gt * 0.012f, rad = 5 * grow;
                Vec3 b0 = c.add(Mth.cos(an) * rad, -26 * grow, Mth.sin(an) * rad), b1 = c.add(Mth.cos(an) * rad, 26 * grow, Mth.sin(an) * rad);
                Intro.ribbon(vc, m, b0, b1, 1.4f * grow, roarCol(gt * 0.01f + i), 0.22f * fade * k * (0.6f + 0.4f * Mth.sin(gt * 0.1f + i)));
            }
            // dos anillos inclinados que giran en sentidos contrarios
            for (int g = 0; g < 2; g++) {
                float tilt = g == 0 ? 0.5f : -0.7f, rot = gt * (g == 0 ? 0.035f : -0.05f), rad = (g == 0 ? 11 : 14) * grow;
                Vector3f ax = new Vector3f(Mth.cos(rot), 0, Mth.sin(rot)), ay = new Vector3f(-Mth.sin(rot), 0, Mth.cos(rot)).rotateAxis(tilt, ax.x, ax.y, ax.z);
                Vec3 last = null;
                for (int s = 0; s <= 40; s++) {
                    float an = s / 40f * Mth.TWO_PI;
                    Vec3 q = c.add(ax.x * Mth.cos(an) * rad + ay.x * Mth.sin(an) * rad, ax.y * Mth.cos(an) * rad + ay.y * Mth.sin(an) * rad, ax.z * Mth.cos(an) * rad + ay.z * Mth.sin(an) * rad);
                    if (last != null) Intro.ribbon(vc, m, last, q, 1.1f, g == 0 ? 0xFFB8F2 : 0xC7A6FF, 0.55f * fade * k * (0.6f + 0.4f * Mth.sin(an * 3 + gt * 0.2f)));
                    last = q;
                }
            }
            // arcos de energia: rayos quebrados que cambian cada 2 ticks
            RandomSource ra = RandomSource.create((long) (gt / 2) * 7919L + r.ent);
            for (int i = 0; i < 6; i++) {
                Vec3 dir = new Vec3(ra.nextGaussian(), ra.nextGaussian() * 0.7, ra.nextGaussian()).normalize();
                float reach = (7 + ra.nextFloat() * 10) * grow;
                Vec3 last = c;
                for (int s = 1; s <= 6; s++) {
                    Vec3 q = c.add(dir.scale(reach * s / 6f)).add((ra.nextFloat() - 0.5f) * 1.6f, (ra.nextFloat() - 0.5f) * 1.6f, (ra.nextFloat() - 0.5f) * 1.6f);
                    Intro.ribbon(vc, m, last, q, 0.9f, 0xE9B8FF, 0.7f * fade * k);
                    Intro.ribbon(vc, m, last, q, 0.25f, 0xFFFFFF, 0.95f * fade * k);
                    last = q;
                }
            }
        }
    }

    /** 1.0.27: cuadro con la textura glow de cara a la camara (relativo a la camara). */
    private static void glowQuad(VertexConsumer vc, Matrix4f m, Vec3 o, Vector3f l, Vector3f u, float s, int c, float a) {
        float h = s * 0.5f;
        v(vc, m, o.x + (l.x + u.x) * h, o.y + (l.y + u.y) * h, o.z + (l.z + u.z) * h, 0, 0, c, a);
        v(vc, m, o.x + (-l.x + u.x) * h, o.y + (-l.y + u.y) * h, o.z + (-l.z + u.z) * h, 1, 0, c, a);
        v(vc, m, o.x + (-l.x - u.x) * h, o.y + (-l.y - u.y) * h, o.z + (-l.z - u.z) * h, 1, 1, c, a);
        v(vc, m, o.x + (l.x - u.x) * h, o.y + (l.y - u.y) * h, o.z + (l.z - u.z) * h, 0, 1, c, a);
    }

    /** DPB mod 1.0.27: motas de luz que caen en espiral hacia el dragon del Final Roar y chispas que salen de el. */
    private static void raysTick(Minecraft mc) {
        for (Rays r : RAYS) {
            Entity en = mc.level.getEntity(r.ent);
            if (en == null) continue;
            Vec3 c = en.position().add(0, en.getBbHeight() * 0.5, 0);
            var rnd = mc.level.random;
            for (int i = 0; i < 3; i++) {
                double a = rnd.nextDouble() * Math.PI * 2, b = (rnd.nextDouble() - 0.5) * 1.6, d = 16 + rnd.nextDouble() * 10;
                Vec3 at = c.add(Math.cos(a) * Math.cos(b) * d, Math.sin(b) * d, Math.sin(a) * Math.cos(b) * d);
                Vec3 in = c.subtract(at).normalize(), tan = new Vec3(-Math.sin(a), 0, Math.cos(a));
                Vec3 v = in.scale(0.45).add(tan.scale(0.35));
                P q = add(3, at.x, at.y, at.z, rnd.nextInt(3) == 0 ? 0xFFFFFF : PILLAR_COLS[rnd.nextInt(PILLAR_COLS.length)], 0.22f, 34);
                q.vx = v.x; q.vy = v.y; q.vz = v.z; q.drag = 0.99f;
            }
            if ((mc.level.getGameTime() & 1) == 0) {
                Vec3 d = new Vec3(rnd.nextGaussian(), rnd.nextGaussian(), rnd.nextGaussian()).normalize().scale(0.6 + rnd.nextDouble() * 0.6);
                P q = add(3, c.x, c.y, c.z, 0xFFD8FF, 0.3f, 22);
                q.vx = d.x; q.vy = d.y; q.vz = d.z; q.drag = 0.9f;
            }
        }
    }

    /** Pilar vertical de cara a la camara (gira solo en vertical) con la textura de estela: brillante en el medio. */
    // ---------- onda de impacto de los dives (1.0.2h) ----------
    /** Colores de la cola arrastrada: del frente (claro) al final (oscuro), tonos del End. */
    private static int dwGround(Minecraft mc, DWave w, int x, int z) {
        long k = net.minecraft.core.BlockPos.asLong(x, 0, z);
        if (w.gh.containsKey(k)) return w.gh.get(k);
        int h = mc.level.getHeight(net.minecraft.world.level.levelgen.Heightmap.Types.MOTION_BLOCKING_NO_LEAVES, x, z);
        // 1.0.5: la onda grande sigue solo el terreno de la isla (ignora torres, fuente y adornos: baja hasta la end stone);
        // sin terreno debajo (fuera de la isla) no hay onda en esa columna (MIN_VALUE)
        if (w.big) h = terrainY(mc, x, h, z);
        else if (h < w.y - 10 || h > w.y + 10) h = (int) Math.round(w.y);
        w.gh.put(k, h);
        return h;
    }

    /** 1.0.5: altura del terreno natural (end stone, tierra, musgos) bajo (x, z) desde "top"; MIN_VALUE si no hay en 90 bloques. */
    private static int terrainY(Minecraft mc, int x, int top, int z) {
        net.minecraft.core.BlockPos.MutableBlockPos p = new net.minecraft.core.BlockPos.MutableBlockPos(x, top, z);
        int min = Math.max(mc.level.getMinBuildHeight() + 1, top - 90);
        for (int y = top; y > min; y--) {
            net.minecraft.world.level.block.state.BlockState st = mc.level.getBlockState(p.setY(y));
            if (st.isAir()) continue;
            if (st.is(net.minecraft.world.level.block.Blocks.END_STONE) || st.is(net.minecraft.tags.BlockTags.DIRT) || st.is(net.minecraft.tags.BlockTags.NYLIUM)
                    || st.is(net.minecraft.tags.BlockTags.SAND)) return y + 1;
            var id = net.minecraft.core.registries.BuiltInRegistries.BLOCK.getKey(st.getBlock());
            if ("betterend".equals(id.getNamespace()) && (id.getPath().contains("moss") || id.getPath().contains("grass") || id.getPath().contains("mycelium")
                    || id.getPath().contains("nylium") || id.getPath().contains("end_stone") || id.getPath().contains("sand"))) return y + 1;
        }
        return Integer.MIN_VALUE;
    }

    /** 1.0.2i: radio de la onda de dive en el tick t (misma velocidad que antes: frena al final). */
    private static double dwRadius(DWave w, float t) {
        // 1.0.3: onda grande: sale igual de rapida y luego sigue a 0,8 bloques/tick (sin frenar) por toda la isla
        if (w.big) return Math.min(w.maxR, 0.8 * t + 9.6 * (1 - Math.exp(-t / 8.0)));
        float e = Mth.clamp(t / (w.life * 0.75f), 0f, 1f);
        return w.r * (1 - (1 - e) * (1 - e) * (1 - e));
    }

    /** 1.0.2i: chispas que corren por el suelo sobre el frente de la onda (pocas). */
    private static void diveWaveTick(Minecraft mc, DWave w) {
        double r0 = dwRadius(w, w.age), r1 = dwRadius(w, w.age + 1);
        if (r1 - r0 < 0.05 || (!w.big && w.age > w.life * 0.75f)) return;
        for (int i = 0, n = 3 + (int) (r1 / 15); i < n; i++) {   // 1.0.3: mas chispas cuanto mas grande es el anillo
            double a = RND.nextDouble() * Math.PI * 2, cs = Math.cos(a), sn = Math.sin(a);
            double x = w.x + cs * r1, z = w.z + sn * r1;
            if (noGround(mc, w, x, z)) continue;   // 1.0.5
            P q = add(3, x, dwGround(mc, w, Mth.floor(x), Mth.floor(z)) + 0.15, z, RND.nextInt(3) == 0 ? 0xFFFFFF : RND.nextBoolean() ? 0xFF8CEC : w.color,
                    0.08f + RND.nextFloat() * 0.05f, 6 + RND.nextInt(5));
            q.vx = cs * (r1 - r0) * 1.1; q.vz = sn * (r1 - r0) * 1.1; q.vy = 0.02; q.drag = 0.97f;
        }
    }

    /**
     * 1.0.2i: onda expansiva de los dives al estilo de una shader (inspirada en las ondas del mod The Shooting Star, hecha
     * aqui con capas de luz): un frente blanco muy fino, un halo exterior rosa, un borde interior cian y un relleno
     * morado que se desvanece hacia dentro; todo pegado al relieve y emisivo.
     */
    private static void diveWavesDraw(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, Minecraft mc, float pt, Vector3f left, Vector3f up) {
        VertexConsumer vc = bs.getBuffer(spriteType("glow", false, true));
        for (DWave w : DWAVES) {
            float t = w.age + pt;
            double r = dwRadius(w, t);
            if (r < 0.5) continue;
            float fade = w.big ? Mth.clamp((w.life - t) / 20f, 0f, 1f) : Mth.clamp((w.life - t) / (w.life * 0.4f), 0f, 1f);
            int seg = Mth.clamp((int) (r * 3), 24, 480);   // 1.0.3: hasta 480 tramos (~2 bloques en el borde de la isla)
            //            r0 interior, r1 exterior, color, alfa, v del interior, v del exterior
            band(mc, vc, m, cp, w, r - Math.min(r, 7), r, seg, w.color, 0.32f * fade, 0f, 0.5f);       // relleno que se apaga hacia dentro
            band(mc, vc, m, cp, w, r - 1.4, r - 0.3, seg, 0x46E0FF, 0.55f * fade, 0f, 1f);          // borde interior cian
            band(mc, vc, m, cp, w, r - 0.2, r + 2.6, seg, 0xFF7AE8, 0.5f * fade, 0.5f, 1f);        // halo exterior rosa
            band(mc, vc, m, cp, w, r - 0.45, r + 0.45, seg, 0xFFFFFF, 0.95f * fade, 0f, 1f);       // frente blanco fino
        }
    }

    /** 1.0.2i: anillo plano entre r0 y r1 que sigue el suelo; la textura glow se lee de canto (v de vi a vo). */
    private static void band(Minecraft mc, VertexConsumer vc, Matrix4f m, Vec3 cp, DWave w, double r0, double r1, int seg, int col, float a, float vi, float vo) {
        if (a <= 0 || r1 <= 0) return;
        r0 = Math.max(0, r0);
        for (int i = 0; i < seg; i++) {
            double a0 = i * Math.PI * 2 / seg, a1 = (i + 1) * Math.PI * 2 / seg;
            double c0 = Math.cos(a0), s0 = Math.sin(a0), c1 = Math.cos(a1), s1 = Math.sin(a1);
            double xi0 = w.x + c0 * r0, zi0 = w.z + s0 * r0, xo0 = w.x + c0 * r1, zo0 = w.z + s0 * r1;
            double xi1 = w.x + c1 * r0, zi1 = w.z + s1 * r0, xo1 = w.x + c1 * r1, zo1 = w.z + s1 * r1;
            // 1.0.5: en el borde de la isla la onda desaparece (sin terreno no se dibuja el tramo)
            if (w.big && (noGround(mc, w, xi0, zi0) || noGround(mc, w, xi1, zi1) || noGround(mc, w, xo0, zo0) || noGround(mc, w, xo1, zo1))) continue;
            v(vc, m, xi0 - cp.x, gy(mc, w, xi0, zi0) - cp.y, zi0 - cp.z, 0.5f, vi, col, a);
            v(vc, m, xi1 - cp.x, gy(mc, w, xi1, zi1) - cp.y, zi1 - cp.z, 0.5f, vi, col, a);
            v(vc, m, xo1 - cp.x, gy(mc, w, xo1, zo1) - cp.y, zo1 - cp.z, 0.5f, vo, col, a);
            v(vc, m, xo0 - cp.x, gy(mc, w, xo0, zo0) - cp.y, zo0 - cp.z, 0.5f, vo, col, a);
        }
    }

    /** 1.0.5: la columna no tiene terreno (fuera de la isla). */
    private static boolean noGround(Minecraft mc, DWave w, double x, double z) { return dwGround(mc, w, Mth.floor(x), Mth.floor(z)) == Integer.MIN_VALUE; }

    private static double gy(Minecraft mc, DWave w, double x, double z) { return dwGround(mc, w, Mth.floor(x), Mth.floor(z)) + 0.07; }


    // ---------- 1.0.3: figuras de VIRTUE-H/V (antes particulas vanilla) ----------
    /** Un fotograma: puntos (modo 0 local ^, 1 suelo ~x ~z sobre el bloque, 2 mundo ~), posicion y giro del marcador. */
    private static final class VFigure { float[] pts, prev; double x, y, z; float yaw, pitch; int life, age; boolean nf, prevNf, ground, eye; float rad; long born; }   // 1.0.5: eye, rad / 1.0.6: prev, born
    private static final java.util.Map<String, VFigure> VFIGS = new java.util.HashMap<>();
    private static java.util.Map<String, float[]> vfigTable;

    /**
     * Puntos de una figura (dpb_vfig.txt del jar, tools/gen_vfig.py): por punto 7 floats = modo, x, y, z, color, tamano,
     * nf (1 = solo fuera de FURIOUS). Se lee una vez.
     */
    private static float[] vfigData(String name) {
        if (vfigTable == null) {
            vfigTable = new java.util.HashMap<>();
            try (var in = ClientVfx.class.getResourceAsStream("/dpb_vfig.txt")) {
                if (in != null) for (String ln : new String(in.readAllBytes(), java.nio.charset.StandardCharsets.UTF_8).split("\n")) {
                    int bar = ln.indexOf('|');
                    if (bar < 0) continue;
                    String[] ps = ln.substring(bar + 1).split(";");
                    float[] a = new float[ps.length * 7];
                    for (int i = 0; i < ps.length; i++) {
                        String[] q = ps[i].split(",");
                        a[i * 7] = q[0].charAt(0) == 'L' ? 0 : q[0].charAt(0) == 'G' ? 1 : 2;
                        for (int k = 1; k <= 3; k++) a[i * 7 + k] = Float.parseFloat(q[k]);
                        a[i * 7 + 4] = Float.intBitsToFloat(Integer.parseInt(q[4], 16));
                        a[i * 7 + 5] = Float.parseFloat(q[5]);
                        a[i * 7 + 6] = Float.parseFloat(q[6]);
                    }
                    vfigTable.put(ln.substring(0, bar), a);
                }
            } catch (java.io.IOException ignored) {}
        }
        return vfigTable.get(name);
    }

    /**
     * Pixeles emisivos (cuadrado + halo suave) en cada punto: los locales giran con el marcador como ^x ^y ^z de los
     * comandos; los de suelo van pegados al bloque de su columna (planos, siguen el relieve).
     */
    private static void vfigsDraw(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, Minecraft mc, Vector3f left, Vector3f up) {
        VertexConsumer px = bs.getBuffer(spriteType("px", false)), gl = bs.getBuffer(spriteType("glow", false, true));
        for (VFigure vf : VFIGS.values()) {
            double yr = Math.toRadians(vf.yaw + 90), pr = Math.toRadians(-vf.pitch), pr2 = Math.toRadians(-vf.pitch + 90);
            Vec3 fw = new Vec3(Math.cos(yr) * Math.cos(pr), Math.sin(pr), Math.sin(yr) * Math.cos(pr));
            Vec3 upv = new Vec3(Math.cos(yr) * Math.cos(pr2), Math.sin(pr2), Math.sin(yr) * Math.cos(pr2));
            Vec3 lf = fw.cross(upv).scale(-1);
            // 1.0.6: alpha fija (antes bajaba a 0.6 justo antes de cada fotograma nuevo: parpadeo); fundido solo al final
            float a = vf.age < vf.life - 3 ? 1f : Math.max(0f, (vf.life - vf.age) / 3f);
            float pt = mc.getTimer().getGameTimeDeltaPartialTick(false), blend = Math.min(1f, (vf.age + pt) / 3f);
            if (vf.prev != null && blend < 1f) vfigPoints(px, gl, m, cp, mc, vf, vf.prev, vf.prevNf, fw, upv, lf, left, up, a * (1f - blend) * 0.85f);
            vfigPoints(px, gl, m, cp, mc, vf, vf.pts, vf.nf, fw, upv, lf, left, up, vf.prev != null ? a * (0.35f + 0.65f * blend) : a);
            if (vf.eye && vf.rad > 0.5f) { eyeLines(px, gl, m, cp, mc, vf, fw, upv, lf, left, up, a); eyeExtras(bs, px, gl, m, cp, mc, vf, fw, upv, lf, left, up, a); }   // 1.0.5 / 1.0.6: extras
        }
    }

    /** 1.0.6: dibuja los puntos de un fotograma (antes dentro de vfigsDraw). */
    private static void vfigPoints(VertexConsumer px, VertexConsumer gl, Matrix4f m, Vec3 cp, Minecraft mc, VFigure vf, float[] q, boolean nf,
                                   Vec3 fw, Vec3 upv, Vec3 lf, Vector3f left, Vector3f up, float a) {
            if (a <= 0.01f) return;
            for (int i = 0; i < q.length; i += 7) {
                if (q[i + 6] > 0 && !nf) continue;
                int col = Float.floatToRawIntBits(q[i + 4]);
                float sz = 0.07f + q[i + 5] * 0.09f;
                if (q[i] == 1) {
                    double wx = vf.x + q[i + 1], wz = vf.z + q[i + 3];
                    int h = mc.level.getHeight(net.minecraft.world.level.levelgen.Heightmap.Types.MOTION_BLOCKING_NO_LEAVES, Mth.floor(wx), Mth.floor(wz));
                    double gy = h + 0.04 - cp.y, cx = wx - cp.x, cz = wz - cp.z;
                    flat(px, m, cx - sz, cz - sz, cx + sz, cz - sz, cx + sz, cz + sz, cx - sz, cz + sz, gy, col, a);
                    double g2 = sz * 3.2;
                    v(gl, m, cx - g2, gy + 0.01, cz - g2, 0, 0, col, 0.22f * a);
                    v(gl, m, cx - g2, gy + 0.01, cz + g2, 0, 1, col, 0.22f * a);
                    v(gl, m, cx + g2, gy + 0.01, cz + g2, 1, 1, col, 0.22f * a);
                    v(gl, m, cx + g2, gy + 0.01, cz - g2, 1, 0, col, 0.22f * a);
                } else {
                    Vec3 w = q[i] == 0
                            ? new Vec3(vf.x, vf.y, vf.z).add(fw.scale(q[i + 3])).add(upv.scale(q[i + 2])).add(lf.scale(q[i + 1]))
                            : new Vec3(vf.x + q[i + 1], vf.y + q[i + 2], vf.z + q[i + 3]);
                    Vec3 c = w.subtract(cp);
                    billboardUV(px, m, c, left, up, sz * 2, col, a);
                    billboardUV(gl, m, c, left, up, sz * 6, col, 0.2f * a);
                }
            }
    }

    /**
     * 1.0.5: lineas de pixeles animadas del ojo de VIRTUE-H en el plano (inclinado) de la figura: dos anillos discontinuos
     * que giran en sentidos contrarios, 8 radios que se cierran hacia el centro y la linea de mira hacia delante (hacia el
     * jugador) que avanza a trozos.
     */
    private static void eyeLines(VertexConsumer px, VertexConsumer gl, Matrix4f m, Vec3 cp, Minecraft mc, VFigure vf, Vec3 fw, Vec3 upv, Vec3 lf,
                                 Vector3f left, Vector3f up, float a) {
        float t = (mc.level.getGameTime() % 100000L) + mc.getTimer().getGameTimeDeltaPartialTick(false);   // 1.0.6: suave entre ticks
        Vec3 o = new Vec3(vf.x, vf.y, vf.z);
        float s = 0.11f;
        for (int ring = 0; ring < 2; ring++) {
            double r = vf.rad * (ring == 0 ? 1.18 : 0.82), rot = t * (ring == 0 ? 0.045 : -0.07);
            int n = Math.max(24, (int) (r * Math.PI * 2 / 0.32)), col = ring == 0 ? 0xFF4FD8 : 0xFFB0F4;
            for (int i = 0; i < n; i++) {
                if ((i / 3) % 2 == 1) continue;   // discontinuo: 3 pixeles si, 3 no
                double an = rot + i * Math.PI * 2 / n;
                Vec3 c = o.add(lf.scale(Math.cos(an) * r)).add(upv.scale(Math.sin(an) * r)).subtract(cp);
                billboardUV(px, m, c, left, up, s * 1.6f, col, a);
                if (i % 6 == 0) billboardUV(gl, m, c, left, up, s * 7, col, 0.18f * a);
            }
        }
        float ph = (t % 20) / 20f;   // radios: un pulso que va del anillo de fuera al centro cada segundo
        for (int k = 0; k < 8; k++) {
            double an = k * Math.PI / 4 + t * 0.02;
            Vec3 d = lf.scale(Math.cos(an)).add(upv.scale(Math.sin(an)));
            for (int j = 0; j < 4; j++) {
                double rr = vf.rad * (1.5 - 0.9 * ((ph + j * 0.08) % 1f));
                Vec3 c = o.add(d.scale(rr)).subtract(cp);
                billboardUV(px, m, c, left, up, s * (1.6f - j * 0.3f), 0xFFFFFF, a * (1f - j * 0.22f));
            }
        }
        double reach = 4 + (t % 30) / 30.0 * 14;   // linea de mira hacia el jugador, por trozos
        for (double d = 0.6; d < reach; d += 0.45) {
            if (((int) (d / 0.45) + (int) (t / 2)) % 4 == 0) continue;
            Vec3 c = o.add(fw.scale(d)).subtract(cp);
            billboardUV(px, m, c, left, up, s * 1.3f, 0xFF13F8, a * (float) (1 - d / (reach + 2)));
        }
    }

    /**
     * 1.0.6: mas formas alrededor del ojo, sin perder el estilo de pixeles: rombos (pixel girado 45) en una orbita
     * inclinada, cruces de 5 pixeles en los 4 puntos cardinales, estrellas de 4 puntas que titilan suave (seno, nunca
     * apagado/encendido), lineas de energia que se cierran hacia el centro (carga) y un brillo central que crece hasta
     * el disparo (3 s desde que aparece). Todo en el plano de la figura.
     */
    private static void eyeExtras(MultiBufferSource.BufferSource bs, VertexConsumer px, VertexConsumer gl, Matrix4f m, Vec3 cp, Minecraft mc, VFigure vf,
                                  Vec3 fw, Vec3 upv, Vec3 lf, Vector3f left, Vector3f up, float a) {
        float pt = mc.getTimer().getGameTimeDeltaPartialTick(false);
        float t = (mc.level.getGameTime() % 100000L) + pt;
        float since = Math.max(0f, mc.level.getGameTime() - vf.born + pt), charge = Math.min(1f, since / 60f);
        Vec3 o = new Vec3(vf.x, vf.y, vf.z);
        double R = vf.rad;
        // brillo central: crece con la carga y late
        float pulse = 0.75f + 0.25f * Mth.sin(t * 0.35f);
        billboardUV(gl, m, o.subtract(cp), left, up, (float) (R * (0.6 + 0.9 * charge)) * pulse, 0xFF6FE0, a * (0.25f + 0.35f * charge));
        billboardUV(gl, m, o.subtract(cp), left, up, (float) (R * 0.35) * pulse, 0xFFFFFF, a * (0.3f + 0.4f * charge));
        // rombos en orbita (12), tamano que respira
        for (int k = 0; k < 12; k++) {
            double an = k * Math.PI / 6 + t * 0.03, r = R * 1.42 + Math.sin(t * 0.1 + k) * 0.25;
            Vec3 c = o.add(lf.scale(Math.cos(an) * r)).add(upv.scale(Math.sin(an) * r)).subtract(cp);
            float ss = 0.22f + 0.08f * Mth.sin(t * 0.25f + k * 1.3f);
            billboard(px, m, c, left, up, ss, (float) Math.PI / 4, k % 2 == 0 ? 0xC68CFF : 0xFF72D8, a);
            billboard(px, m, c, left, up, ss * 0.45f, (float) Math.PI / 4, 0xFFFFFF, a);
            billboardUV(gl, m, c, left, up, ss * 4, 0xD833F2, 0.18f * a);
        }
        // cruces de pixeles en los 4 puntos cardinales (giran con el anillo exterior)
        double rotC = t * 0.045;
        for (int k = 0; k < 4; k++) {
            double an = rotC + k * Math.PI / 2, r = R * 1.62;
            Vec3 c0 = o.add(lf.scale(Math.cos(an) * r)).add(upv.scale(Math.sin(an) * r));
            Vec3 rd = lf.scale(Math.cos(an)).add(upv.scale(Math.sin(an))), tg = lf.scale(-Math.sin(an)).add(upv.scale(Math.cos(an)));
            for (int j = -2; j <= 2; j++) {
                billboardUV(px, m, c0.add(rd.scale(j * 0.16)).subtract(cp), left, up, 0.15f, 0xFFE5FF, a);
                if (j != 0) billboardUV(px, m, c0.add(tg.scale(j * 0.16)).subtract(cp), left, up, 0.15f, 0xFFE5FF, a);
            }
            billboardUV(gl, m, c0.subtract(cp), left, up, 1.4f, 0xFF4FD8, 0.25f * a);
        }
        // estrellas de 4 puntas que titilan (posiciones fijas por figura)
        VertexConsumer st = bs.getBuffer(spriteType("spark4", false));
        for (int k = 0; k < 10; k++) {
            int h = (int) (vf.born * 31 + k * 7919);
            double an = (h & 1023) / 1023.0 * Math.PI * 2, r = R * (0.5 + ((h >> 10) & 255) / 255.0 * 1.3);
            float tw = 0.5f + 0.5f * Mth.sin(t * 0.22f + k * 2.1f);
            Vec3 c = o.add(lf.scale(Math.cos(an) * r)).add(upv.scale(Math.sin(an) * r)).subtract(cp);
            billboard(st, m, c, left, up, 0.35f + 0.45f * tw, t * 0.05f + k, 0xFFD6F8, a * (0.35f + 0.65f * tw));
        }
        // lineas de energia que entran al centro (cada una va de fuera adentro en 20 ticks, desfasadas)
        VertexConsumer ln = bs.getBuffer(spriteType("px", false));
        int nl = 10 + (int) (charge * 8);
        for (int k = 0; k < nl; k++) {
            float ph = ((t + k * 37f / nl * 20f / 3f) % 20f) / 20f;
            double an = k * 2.399 + Math.floor((t + k * 37f / nl * 20f / 3f) / 20f) * 0.9;
            Vec3 d = lf.scale(Math.cos(an)).add(upv.scale(Math.sin(an)));
            double r0 = R * (2.4 - 2.0 * ph), r1 = r0 + R * 0.45 * (1 - ph * 0.6);
            Vec3 p0 = o.add(d.scale(r0)), p1 = o.add(d.scale(r1));
            float la = a * (float) Math.sin(ph * Math.PI) * (0.55f + 0.45f * charge);
            edge(ln, m, p0.x, p0.y, p0.z, p1.x, p1.y, p1.z, k % 3 == 0 ? 0xFFFFFF : 0xFF72D8, la, cp, 0.22);
            edge(gl, m, p0.x, p0.y, p0.z, p1.x, p1.y, p1.z, 0xD833F2, la * 0.35f, cp, 0.7);
        }
    }

    // ---------- pilares de luz de los beacons (1.0.2h) ----------
    /** Suelo bajo la entidad (o la propia altura si no hay suelo cerca). */
    private static double pillarGround(Minecraft mc, double x, double y, double z) {
        // 1.0.5: el corte va siempre en lo que hay debajo (tambien la fuente y su pincho); antes, con suelo a mas de 8 bloques
        // sobre la entidad, el haz se cortaba en el aire (techo invisible junto a la fuente)
        int h = mc.level.getHeight(net.minecraft.world.level.levelgen.Heightmap.Types.MOTION_BLOCKING_NO_LEAVES, Mth.floor(x), Mth.floor(z));
        return h > mc.level.getMinBuildHeight() + 1 && h <= y + 120 ? h : y;
    }

    /**
     * 1.0.2h: guarda hacia donde se mueve el pilar y suelta chispas de corte justo delante, en el suelo (como un laser
     * que va cortando): saltan hacia delante y arriba y caen; algunas blancas, el resto del color del pilar.
     */
    private static boolean lightPillarTick(Minecraft mc, LPillar lp) {
        Entity en = mc.level.getEntity(lp.ent);
        lp.tot++;   // 1.0.5
        if (++lp.age > lp.life) return true;
        if (en == null && (lp.at == null || lp.at.lengthSqr() == 0)) return lp.age > 2;
        Vec3 p = en != null ? en.position() : lp.at;   // 1.0.2j: sin la entidad en el cliente, con la posicion del servidor
        if (lp.has) {
            double dx = p.x - lp.lx, dz = p.z - lp.lz, d = Math.sqrt(dx * dx + dz * dz);
            if (d > 0.02) { lp.dx = dx / d; lp.dz = dz / d; }
            double g = pillarGround(mc, p.x, p.y, p.z);
            boolean moving = d > 0.02;
            int n = moving ? 5 : 2;
            // 1.0.2j: chispas pixeladas (cadena de pixeles, k 11) que saltan del corte hacia los lados y hacia atras (nunca hacia delante)
            for (int i = 0; i < n; i++) {
                double fx = p.x + lp.dx * 0.6, fz = p.z + lp.dz * 0.6;
                P q = add(11, fx + (RND.nextDouble() - 0.5) * 0.6, g + 0.1, fz + (RND.nextDouble() - 0.5) * 0.6,
                        RND.nextInt(3) == 0 ? 0xFFFFFF : RND.nextBoolean() ? 0xFFD0FF : lp.color, 0.09f + RND.nextFloat() * 0.06f, 8 + RND.nextInt(10));
                double sp = 0.22 + RND.nextDouble() * 0.3, side = (RND.nextBoolean() ? 1 : -1) * (0.6 + RND.nextDouble() * 0.6), back = 0.2 + RND.nextDouble() * 0.9;
                double ox = moving ? lp.dx : RND.nextGaussian(), oz = moving ? lp.dz : RND.nextGaussian();
                q.vx = (-ox * back - oz * side) * sp;
                q.vz = (-oz * back + ox * side) * sp;
                q.vy = 0.14 + RND.nextDouble() * 0.25; q.grav = 0.05f; q.drag = 0.93f;
            }
            // 1.0.2i: brasas moradas/rosas emisivas que suben detras del pilar (sustituyen al fuego vanilla naranja y azul)
            for (int i = 0; i < 4; i++) {
                double bx = p.x - lp.dx * (0.5 + RND.nextDouble() * 3) + (RND.nextDouble() - 0.5) * 1.6, bz = p.z - lp.dz * (0.5 + RND.nextDouble() * 3) + (RND.nextDouble() - 0.5) * 1.6;
                P q = add(0, bx, g + 0.2 + RND.nextDouble() * 0.6, bz, RND.nextInt(3) == 0 ? 0xFF9CF0 : RND.nextBoolean() ? 0xC060FF : 0xE070FF, 0.12f + RND.nextFloat() * 0.12f, 14 + RND.nextInt(14));
                q.vy = 0.05 + RND.nextDouble() * 0.07; q.vx = (RND.nextDouble() - 0.5) * 0.03; q.vz = (RND.nextDouble() - 0.5) * 0.03; q.drag = 0.96f;
            }
        }
        lp.lx = p.x; lp.ly = p.y; lp.lz = p.z; lp.has = true;
        return false;
    }

    /** 1.0.2h: haz de 500 bloques desde el suelo: halo ancho, cuerpo de color y nucleo blanco que late; brillo en el corte. */
    private static void lightPillarsDraw(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, Minecraft mc, float pt) {
        VertexConsumer vc = bs.getBuffer(T_TRAIL);
        float now = mc.level.getGameTime() + pt;
        for (LPillar lp : LPILLARS) {
            Vec3 c = lpPos(mc, lp, pt);   // 1.0.2j
            if (c == null) continue;
            float a = Math.min(1f, (lp.life - lp.age + 1 - pt) / 2f) * sm01((lp.tot + pt) / 20f);   // 1.0.5: fade in de 1 s
            if (a <= 0) continue;
            float pulse = 0.88f + 0.12f * Mth.sin(now * 0.3f + lp.ent);
            double g = pillarGround(mc, c.x, c.y, c.z);
            double x = c.x - cp.x, z = c.z - cp.z, y0 = g - 0.3 - cp.y, y1 = g + 500 - cp.y;
            // DPB mod 1.0.28: halo del color complementario y cuerpo del principal (pareja de Duo distinta por pilar, cambia despacio)
            float dx = now / 90f + (lp.ent & 15) * 0.7f;
            int ca = Duo.at(dx, 0), cb = Duo.at(dx, 1);
            pillar(vc, m, x, y0, y1, z, 4.2, cb, 0.26f * a * pulse);
            pillar(vc, m, x, y0, y1, z, 1.7, ca, 0.85f * a * pulse);
            pillar(vc, m, x, y0, y1, z, 0.55, 0xFFFFFF, a);
            beamDress(vc, m, x, g - cp.y, z, now + lp.ent * 7, ca, cb, a);
        }
        VertexConsumer gv = bs.getBuffer(spriteType("glow", false));
        for (LPillar lp : LPILLARS) {
            Vec3 c = lpPos(mc, lp, pt);   // 1.0.2j
            if (c == null) continue;
            double g = pillarGround(mc, c.x, c.y, c.z) + 0.06;
            float fl = (0.8f + 0.2f * Mth.sin(now * 1.7f + lp.ent)) * sm01((lp.tot + pt) / 20f);   // 1.0.5: fade in
            for (int k = 0; k < 2; k++) {   // charco de luz en el punto de corte (plano en el suelo)
                double r = (k == 0 ? 2.6 : 1.1) * fl, x = c.x - cp.x, z = c.z - cp.z, y = g - cp.y + k * 0.01;
                int col = k == 0 ? Duo.at(now / 90f + (lp.ent & 15) * 0.7f, 1) : 0xFFFFFF;   // 1.0.28
                float al = k == 0 ? 0.55f : 0.8f;
                v(gv, m, x - r, y, z - r, 0, 0, col, al);
                v(gv, m, x - r, y, z + r, 0, 1, col, al);
                v(gv, m, x + r, y, z + r, 1, 1, col, al);
                v(gv, m, x + r, y, z - r, 1, 0, col, al);
            }
        }
    }

    /**
     * DPB mod 1.0.43: adorno de los laseres que orbitan (capturas/beams recursos.png, rayo TE.png): dos cintas en espiral que
     * suben girando alrededor del haz (colores de la pareja Duo), anillos que nacen en el suelo y suben abriendose, y chispas
     * de luz que trepan por el nucleo. x/z relativos a la camara, y0 = suelo relativo / ejecutor: cliente (lightPillarsDraw) /
     * forzar: Chaos Prison (rayos de la jaula, /dpb attack cp/a<N>).
     */
    static void beamDress(VertexConsumer vc, Matrix4f m, double x, double y0, double z, float t, int ca, int cb, float a) {
        if (a <= 0) return;
        for (int k = 0; k < 2; k++) {                        // doble helice
            int col = k == 0 ? ca : cb;
            Vec3 prev = null;
            for (int i = 0; i <= 48; i++) {
                double h = i * 1.25, an = h * 0.32 - t * 0.35 + k * Math.PI, r = 1.25 + 0.35 * Math.sin(h * 0.15 + t * 0.1);
                Vec3 q = new Vec3(x + Math.cos(an) * r, y0 + h, z + Math.sin(an) * r);
                float fa = a * (1 - i / 48f);
                if (prev != null) {
                    Intro.ribbon(vc, m, prev, q, 0.55f, col, 0.75f * fa);
                    Intro.ribbon(vc, m, prev, q, 0.18f, 0xFFFFFF, 0.8f * fa);
                }
                prev = q;
            }
        }
        for (int k = 0; k < 3; k++) {                        // anillos que suben
            float q = ((t * 0.018f) + k / 3f) % 1f, h = 1 + q * 38, r = 1.4f + q * 2.6f, fa = a * (1 - q) * Math.min(1, q * 8);
            Vec3 prev = null;
            for (int i = 0; i <= 24; i++) {
                double an = i * Mth.TWO_PI / 24;
                Vec3 p = new Vec3(x + Math.cos(an) * r, y0 + h, z + Math.sin(an) * r);
                if (prev != null) Intro.ribbon(vc, m, prev, p, 0.35f, k == 1 ? cb : ca, 0.85f * fa);
                prev = p;
            }
        }
        for (int i = 0; i < 6; i++) {                        // chispas que trepan por el nucleo
            float q = ((t * (0.02f + i * 0.003f)) + i * 0.17f) % 1f;
            double h = q * 60, an = i * 1.7 + t * 0.05;
            Vec3 b = new Vec3(x + Math.cos(an) * 0.4, y0 + h, z + Math.sin(an) * 0.4);
            Intro.ribbon(vc, m, b, b.add(0, 2.4, 0), 0.22f, 0xFFFFFF, a * (1 - q));
        }
    }

    /** 1.0.2j: posicion del pilar: la entidad si el cliente la tiene; si no, la que mando el servidor (interpolada). */
    private static Vec3 lpPos(Minecraft mc, LPillar lp, float pt) {
        Entity en = mc.level.getEntity(lp.ent);
        if (en != null) return en.getPosition(pt);
        if (lp.at == null || lp.at.lengthSqr() == 0) return null;
        return lp.atO.lerp(lp.at, pt);
    }

    private static Minecraft mc() { return Minecraft.getInstance(); }

    /** 1.0.5: rampa suave 0..1. */
    private static float sm01(float x) { x = Mth.clamp(x, 0f, 1f); return x * x * (3 - 2 * x); }

    private static void pillar(VertexConsumer vc, Matrix4f m, double x, double y0, double y1, double z, double w, int col, float a) {
        Vec3 side = new Vec3(z, 0, -x);
        side = side.lengthSqr() < 1e-6 ? new Vec3(1, 0, 0) : side.normalize().scale(w * 0.5);
        v(vc, m, x - side.x, y0, z - side.z, 0, 0, col, a);
        v(vc, m, x + side.x, y0, z + side.z, 0, 1, col, a);
        v(vc, m, x + side.x, y1, z + side.z, 1, 1, col, a);
        v(vc, m, x - side.x, y1, z - side.z, 1, 0, col, a);
    }

    /** Tick de la espiral (1.0.2g): pasado el minuto (rewind) los pilares vuelven atras 6 veces mas rapido. */
    private static double spiralT(Spiral sp, double now) {
        return sp.rewind < 0 ? now - sp.start : (sp.rewind - sp.start) - (now - sp.rewind) * 6;
    }

    private static void spiralDraw(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, Minecraft mc, float pt) {
        Spiral sp = spiral;
        float gt = sp.age + pt, fade = Math.min(1f, gt / 10f) * Math.min(1f, (sp.life - gt) / 10f);
        double now = mc.level.getGameTime() + pt, t = spiralT(sp, now);
        groundDraw(bs, m, cp, mc, sp, (float) (now - sp.start), (float) now);
        VertexConsumer vc = bs.getBuffer(T_TRAIL);
        // 1.0.2g: haz de luz de elevacion: un solo haz suave del ancho del anillo (sin rayos dentro)
        double cx = sp.x - cp.x, cz = sp.z - cp.z, by = sp.y - 3 - cp.y, ty = sp.top + 320 - cp.y;
        float pulse = 0.85f + 0.15f * Mth.sin(gt * 0.2f);
        int bc = mix(sp.color, roarCol(gt * 0.015f), 0.5f);   // 1.0.30
        pillar(vc, m, cx, by, ty, cz, sp.r * 2.0, bc, 0.32f * pulse * fade);
        pillar(vc, m, cx, by, ty, cz, sp.r * 1.3, mix(bc, 0xFFFFFF, 0.3f), 0.22f * pulse * fade);
        // pilares de los patrones: 500 bloques mas altos
        double y0 = sp.y - 6 - cp.y, y1 = sp.y + 544 - cp.y;
        dpb.ai.dragon.RoarSpiral.forEach(t, (x, z, age, id) -> {
            double rr = Math.sqrt(x * x + z * z);
            float a = Math.min(1f, (float) age / 8f) * (float) Mth.clamp((dpb.ai.dragon.RoarSpiral.RMAX - rr) / 10, 0, 1) * fade;
            double px = sp.x + x - cp.x, pz = sp.z + z - cp.z;
            int col = roarCol(id * 0.618f * PILLAR_COLS.length + (float) now * 0.02f);   // 1.0.30: tonos variados que cambian despacio
            pillar(vc, m, px, y0, y1, pz, 1.6, col, a);
            pillar(vc, m, px, y0, y1, pz, 0.5, mix(col, 0xFFFFFF, 0.45f), a * 0.85f);
        });
        // aura de fuego morado: una cinta de fuego por pilar que sigue su camino (paralela al movimiento) y se apaga rapido
        // 1.0.2g: mas larga (12 tramos), mas alta (6 bloques) y mas intensa (dos capas)
        final int N = 12, STEP = 2;
        List<java.util.Map<Integer, double[]>> at = new ArrayList<>();
        for (int k = 0; k < N; k++) {
            java.util.Map<Integer, double[]> mp = new java.util.HashMap<>();
            dpb.ai.dragon.RoarSpiral.forEach(t - k * STEP * (sp.rewind < 0 ? 1 : -6), (x, z, age, id) -> mp.put(id, new double[]{sp.x + x, sp.z + z}));
            at.add(mp);
        }
        VertexConsumer fv = bs.getBuffer(spriteType("fire_wall", false));
        int fi = Math.floorMod((int) (now / 2), 8);
        float fv0 = fi / 8f, fv1 = (fi + 1) / 8f;
        for (var en : at.get(0).entrySet()) {
            double[] a = en.getValue();
            int ga = groundAt(Mth.floor(a[0]), Mth.floor(a[1]), (int) sp.y);
            for (int k = 0; k < N - 1; k++) {
                double[] b = at.get(k + 1).get(en.getKey());
                if (b == null) break;
                if ((a[0] - b[0]) * (a[0] - b[0]) + (a[1] - b[1]) * (a[1] - b[1]) > 400) break;   // salto: no es el mismo camino (1.0.5: 20 bloques; los patrones rapidos se quedaban sin fuego)
                int gb = groundAt(Mth.floor(b[0]), Mth.floor(b[1]), (int) sp.y);
                float h0 = 6f * (1 - 0.8f * k / N), h1 = 6f * (1 - 0.8f * (k + 1) / N);
                float a0 = fade * (1 - k / (float) N), a1 = fade * (1 - (k + 1) / (float) N);
                float u0 = k / (float) (N - 1), u1 = (k + 1) / (float) (N - 1);
                double ax = a[0] - cp.x, az = a[1] - cp.z, bx = b[0] - cp.x, bz = b[1] - cp.z, ya = ga - 0.25 - cp.y, yb = gb - 0.25 - cp.y;
                v(fv, m, ax, ya, az, u0, fv1, 0xB04CFF, a0);
                v(fv, m, bx, yb, bz, u1, fv1, 0xB04CFF, a1);
                v(fv, m, bx, yb + h1, bz, u1, fv0, 0xB04CFF, a1);
                v(fv, m, ax, ya + h0, az, u0, fv0, 0xB04CFF, a0);
                // segunda capa mas clara y baja: el fuego se ve mas denso
                v(fv, m, ax, ya, az, u0, fv1, 0xE89AFF, a0);
                v(fv, m, bx, yb, bz, u1, fv1, 0xE89AFF, a1);
                v(fv, m, bx, yb + h1 * 0.6, bz, u1, fv0, 0xE89AFF, a1);
                v(fv, m, ax, ya + h0 * 0.6, az, u0, fv0, 0xE89AFF, a0);
                a = b; ga = gb;
            }
        }
        liftDraw(bs, m, cp, mc, sp, pt, gt, fade);
    }

    /**
     * 1.0.2g: animacion del haz: anillos de luz que suben por dentro y las estrellas gemini pixeladas de las particulas
     * abducidas (de cara a la camara; las particulas de Minecraft las suelta liftTick).
     */
    private static void liftDraw(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, Minecraft mc, Spiral sp, float pt, float gt, float fade) {
        RenderType rt = spriteType("ring", false, true);
        VertexConsumer vc = bs.getBuffer(rt);
        for (int i = 0; i < 6; i++) {
            float ph = ((gt * 0.9f + i * 14f) % 84f) / 84f, y = (float) (sp.y - 2 + ph * 70);
            float a = Mth.sin(ph * Mth.PI) * 0.55f * fade, r = (float) sp.r * (1.0f - 0.15f * ph);
            double x = sp.x - cp.x, z = sp.z - cp.z, yy = y - cp.y;
            v(vc, m, x - r, yy, z - r, 0, 0, sp.color, a);
            v(vc, m, x + r, yy, z - r, 1, 0, sp.color, a);
            v(vc, m, x + r, yy, z + r, 1, 1, sp.color, a);
            v(vc, m, x - r, yy, z + r, 0, 1, sp.color, a);
        }
        bs.endBatch(rt);
        rt = spriteType("spark4", false, false);
        vc = bs.getBuffer(rt);
        var cam = mc.gameRenderer.getMainCamera();
        org.joml.Vector3f l = cam.getLeftVector(), u = cam.getUpVector();
        for (double[] q : LIFT) {
            float la = (float) Math.min(1, q[6] / 6) * fade;
            double x = q[0] + q[3] * pt - cp.x, y = q[1] + q[4] * pt - cp.y, z = q[2] + q[5] * pt - cp.z;
            float s = (float) (q[8] * (0.85 + 0.15 * Mth.sin((float) (gt * 0.5 + q[9]))));
            int c = q[7] > 0 ? 0xD9A0FF : 0xFFFFFF;
            v(vc, m, x + (l.x + u.x) * s, y + (l.y + u.y) * s, z + (l.z + u.z) * s, 0, 0, c, la);
            v(vc, m, x + (-l.x + u.x) * s, y + (-l.y + u.y) * s, z + (-l.z + u.z) * s, 1, 0, c, la);
            v(vc, m, x + (-l.x - u.x) * s, y + (-l.y - u.y) * s, z + (-l.z - u.z) * s, 1, 1, c, la);
            v(vc, m, x + (l.x - u.x) * s, y + (l.y - u.y) * s, z + (l.z - u.z) * s, 0, 1, c, la);
        }
        bs.endBatch(rt);
    }

    // ---------- 1.0.2g: particulas abducidas por el haz de elevacion ----------
    /** x, y, z, vx, vy, vz, edad, fase (0 = acercandose, 1 = subiendo) */
    private static final List<double[]> LIFT = new ArrayList<>();

    /**
     * 1.0.2g: dentro del anillo nacen estrellas que suben en helice; fuera, otras que se acercan en espiral (no en linea
     * recta, para no confundirse con los pilares) y al cruzar el anillo son abducidas hacia arriba. Cada una va soltando
     * particulas de Minecraft (end rod, portal, chispas) por donde pasa.
     * Campos: x, y, z, vx, vy, vz, edad, fase (0 acercandose, 1 subiendo), tamano, desfase, sentido del giro
     */
    /**
     * 1.0.2g: el jugador dentro del haz sube despacio hasta la altura del dragon y ahi flota; con WASD se mueve libre por
     * el aire (como volando lento), con salto sube y agachado baja. Antes lo hacia el servidor y no dejaba moverse.
     */
    private static void liftPlayer(Minecraft mc, Spiral sp) {
        var p = mc.player;
        if (p == null || p.isSpectator() || Cinema.any()) return;
        double r0 = dpb.ai.dragon.RoarSpiral.R0, top = sp.top + 0.3;
        if (Mth.square(p.getX() - sp.x) + Mth.square(p.getZ() - sp.z) > r0 * r0 || p.getY() > top + 3) return;
        var in = p.input;
        Vec3 v = p.getDeltaMovement();
        double vy;
        if (p.getY() < top - 0.4 && !in.shiftKeyDown) vy = Math.min(0.42, (top - p.getY()) * 0.06 + 0.14);
        else vy = in.shiftKeyDown ? -0.25 : in.jumping ? 0.25 : 0.0;
        float yaw = p.getYRot() * Mth.DEG_TO_RAD;
        double fw = in.forwardImpulse, st = in.leftImpulse;
        double tx = (-Mth.sin(yaw) * fw + Mth.cos(yaw) * st) * 0.45, tz = (Mth.cos(yaw) * fw + Mth.sin(yaw) * st) * 0.45;
        p.setDeltaMovement(v.x + (tx - v.x) * 0.3, vy, v.z + (tz - v.z) * 0.3);
        p.fallDistance = 0;
    }

    private static void liftTick(Minecraft mc, Spiral sp) {
        double r0 = dpb.ai.dragon.RoarSpiral.R0;
        if (LIFT.size() < 420) {
            for (int i = 0; i < 3; i++) {
                double a = RND.nextDouble() * Math.PI * 2, r = Math.sqrt(RND.nextDouble()) * r0;
                double x = sp.x + Math.cos(a) * r, z = sp.z + Math.sin(a) * r;
                LIFT.add(new double[]{x, groundAt(Mth.floor(x), Mth.floor(z), (int) sp.y) + 0.2, z, 0, 0.25 + RND.nextDouble() * 0.3, 0, 0, 1,
                        0.18 + RND.nextDouble() * 0.2, RND.nextDouble() * 6, 1});
            }
            for (int i = 0; i < 6; i++) {
                // DPB mod 1.0.30: nacen en lo mas de afuera de la isla (antes hasta 90 bloques del haz)
                double a = RND.nextDouble() * Math.PI * 2, r = Math.max(r0 + 4, 150 - Math.sqrt(RND.nextDouble()) * 55);
                double x = sp.x + Math.cos(a) * r, z = sp.z + Math.sin(a) * r;
                LIFT.add(new double[]{x, groundAt(Mth.floor(x), Mth.floor(z), (int) sp.y) + 0.5 + RND.nextDouble() * 2, z, 0, 0, 0, 0, 0,
                        0.22 + RND.nextDouble() * 0.25, RND.nextDouble() * 6, RND.nextBoolean() ? 1 : -1});
            }
        }
        var lv = mc.level;
        LIFT.removeIf(q -> {
            q[6]++;
            double dx = sp.x - q[0], dz = sp.z - q[2], d = Math.max(0.1, Math.sqrt(dx * dx + dz * dz));
            double tx = -dz / d * q[10], tz = dx / d * q[10];   // giro alrededor del haz
            if (q[7] == 0) {   // se acerca en espiral, cada vez mas rapido, con un vaiven
                double sp2 = Math.min(1.4, 0.1 + q[6] * 0.014);
                q[3] = dx / d * sp2 + tx * sp2 * 0.9; q[5] = dz / d * sp2 + tz * sp2 * 0.9;
                q[4] = 0.06 * Math.sin(q[6] * 0.35 + q[9]);
                if (d < r0) q[7] = 1;
            } else {           // abducida: sube en helice acelerando
                q[4] = Math.min(2.4, q[4] * 1.05 + 0.04);
                double w = 0.25 + 0.15 * Math.sin(q[9]);
                q[3] = tx * w + dx / d * 0.03; q[5] = tz * w + dz / d * 0.03;
            }
            q[0] += q[3]; q[1] += q[4]; q[2] += q[5];
            if (lv != null && (q[6] + (int) q[9]) % 3 == 0) {
                var pt = switch ((int) (q[9] * 10) % 3) { case 0 -> net.minecraft.core.particles.ParticleTypes.END_ROD; case 1 -> net.minecraft.core.particles.ParticleTypes.REVERSE_PORTAL; default -> net.minecraft.core.particles.ParticleTypes.ELECTRIC_SPARK; };
                lv.addParticle(pt, q[0], q[1], q[2], 0, q[7] > 0 ? 0.02 : 0, 0);
            }
            return q[1] > sp.top + 60 || q[6] > 400;
        });
    }

    // ---------- 1.0.2g: suelo de energia del Final Roar ----------
    /** Alturas del suelo alrededor del centro (cache, se rehace cada 5 s): para el fuego y las particulas. */
    private static final int GR = 152;   // DPB mod 1.0.30: hasta el borde de la isla (antes 84)
    private static int[] groundH;
    private static double groundX, groundZ;
    private static long groundBuilt = -999;
    /** Caras visibles de los bloques de verdad (dx, y, dz, cara): la energia recorre la superficie, tambien la de las torres. */
    private static it.unimi.dsi.fastutil.ints.IntArrayList groundFaces, groundNext;
    private static int groundRow = Integer.MIN_VALUE;   // fila que se esta recorriendo (MIN_VALUE = sin recorrido)

    private static int groundAt(int x, int z, int def) {
        if (groundH == null) return def;
        int dx = x - Mth.floor(groundX), dz = z - Mth.floor(groundZ);
        if (dx < -GR || dx > GR || dz < -GR || dz > GR) return def;
        int h = groundH[(dx + GR) * (2 * GR + 1) + dz + GR];
        return h == Integer.MIN_VALUE ? def : h;
    }

    private static boolean solid(ClientLevel l, net.minecraft.core.BlockPos.MutableBlockPos p) {
        var st = l.getBlockState(p);
        return !st.isAir() && st.isCollisionShapeFullBlock(l, p);
    }

    /** Recorre unas filas por fotograma (sin tirones) y apunta cada cara de bloque solido que da al aire. */
    private static void groundScan(ClientLevel l, int ox, int oz, int rows) {
        int n = 2 * GR + 1;
        var p = new net.minecraft.core.BlockPos.MutableBlockPos();
        for (int k = 0; k < rows && groundRow <= GR; k++, groundRow++) {
            int dx = groundRow;
            for (int dz = -GR; dz <= GR; dz++) {
                int h = groundH[(dx + GR) * n + dz + GR];
                if (h == Integer.MIN_VALUE) continue;
                int lo = h - 1;
                for (int[] o : new int[][]{{1, 0}, {-1, 0}, {0, 1}, {0, -1}}) {
                    int ax = dx + o[0], az = dz + o[1];
                    int hn = ax < -GR || ax > GR || az < -GR || az > GR ? h : groundH[(ax + GR) * n + az + GR];
                    if (hn != Integer.MIN_VALUE) lo = Math.min(lo, hn - 1);
                }
                lo = Math.max(lo, h - 48);
                int x = ox + dx, z = oz + dz;
                for (int y = h - 1; y >= lo; y--) {
                    p.set(x, y, z);
                    if (!solid(l, p)) continue;
                    p.set(x, y + 1, z); if (!solid(l, p)) add4(groundNext, dx, y, dz, 0);
                    p.set(x + 1, y, z); if (!solid(l, p)) add4(groundNext, dx, y, dz, 1);
                    p.set(x - 1, y, z); if (!solid(l, p)) add4(groundNext, dx, y, dz, 2);
                    p.set(x, y, z + 1); if (!solid(l, p)) add4(groundNext, dx, y, dz, 3);
                    p.set(x, y, z - 1); if (!solid(l, p)) add4(groundNext, dx, y, dz, 4);
                }
            }
        }
        if (groundRow > GR) { groundFaces = groundNext; groundNext = null; groundRow = Integer.MIN_VALUE; }
    }

    private static void add4(it.unimi.dsi.fastutil.ints.IntArrayList l, int a, int b, int c, int d) { l.add(a); l.add(b); l.add(c); l.add(d); }

    /**
     * Capa de energia morada pegada a las caras de los bloques (suelo, laderas y paredes de las torres). Nace en el anillo
     * brillante a R0 (borde del haz de elevacion, siempre marcado) y se extiende hacia fuera; dentro fluyen ondas y vetas.
     */
    private static void groundDraw(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, Minecraft mc, Spiral sp, float t, float time) {
        long now = mc.level.getGameTime();
        int n = 2 * GR + 1, ox = Mth.floor(sp.x), oz = Mth.floor(sp.z);
        // 1.0.30: se rehace cada 3 s (antes 10): los bordes que caen dejan de tener energia flotando
        if (groundH == null || groundX != sp.x || groundZ != sp.z || (groundNext == null && now - groundBuilt > 60)) {
            int minY = mc.level.getMinBuildHeight() + 2;
            if (groundX != sp.x || groundZ != sp.z) groundFaces = null;
            groundH = new int[n * n];
            groundX = sp.x; groundZ = sp.z; groundBuilt = now;
            for (int dx = -GR; dx <= GR; dx++) for (int dz = -GR; dz <= GR; dz++) {
                int h = dx * dx + dz * dz > GR * GR ? Integer.MIN_VALUE : mc.level.getHeight(net.minecraft.world.level.levelgen.Heightmap.Types.MOTION_BLOCKING, ox + dx, oz + dz);
                groundH[(dx + GR) * n + dz + GR] = h <= minY ? Integer.MIN_VALUE : h;
            }
            groundNext = new it.unimi.dsi.fastutil.ints.IntArrayList();
            groundRow = -GR;
        }
        if (groundNext != null) groundScan(mc.level, ox, oz, 20);   // 1.0.2g: arreglo del crash (groundNext null)
        float r0 = (float) dpb.ai.dragon.RoarSpiral.R0, front = Math.min(GR, r0 + t * 1.2f);
        float fade = Math.min(1f, (sp.life - sp.age) / 10f);
        VertexConsumer vc = bs.getBuffer(T_GLOW);
        // anillo del borde del haz: siempre marcado en el suelo (por donde salen los pilares)
        for (int i = 0; i < 96; i++) {
            double a0 = i * Math.PI * 2 / 96, a1 = (i + 1) * Math.PI * 2 / 96;
            for (int w = 0; w < 2; w++) {
                double ri = r0 - (w == 0 ? 0.9 : 0.25), ro = r0 + (w == 0 ? 0.9 : 0.25);
                int col = w == 0 ? 0xC060FF : 0xFFFFFF;
                float al = (w == 0 ? 0.6f : 0.95f) * fade * (0.8f + 0.2f * Mth.sin(time * 0.3f + i * 0.4f));
                int g0 = groundAt(Mth.floor(sp.x + Math.cos(a0) * r0), Mth.floor(sp.z + Math.sin(a0) * r0), (int) sp.y);
                int g1 = groundAt(Mth.floor(sp.x + Math.cos(a1) * r0), Mth.floor(sp.z + Math.sin(a1) * r0), (int) sp.y);
                double y0 = g0 + 0.06 - cp.y, y1 = g1 + 0.06 - cp.y;
                v(vc, m, sp.x + Math.cos(a0) * ri - cp.x, y0, sp.z + Math.sin(a0) * ri - cp.z, 0.5f, 0.5f, col, al);
                v(vc, m, sp.x + Math.cos(a1) * ri - cp.x, y1, sp.z + Math.sin(a1) * ri - cp.z, 0.5f, 0.5f, col, al);
                v(vc, m, sp.x + Math.cos(a1) * ro - cp.x, y1, sp.z + Math.sin(a1) * ro - cp.z, 0.5f, 0.5f, col, al);
                v(vc, m, sp.x + Math.cos(a0) * ro - cp.x, y0, sp.z + Math.sin(a0) * ro - cp.z, 0.5f, 0.5f, col, al);
            }
        }
        var faces = groundFaces;
        if (faces == null) return;
        for (int i = 0, sz = faces.size(); i < sz; i += 4) {
            int dx = faces.getInt(i), y = faces.getInt(i + 1), dz = faces.getInt(i + 2), fc = faces.getInt(i + 3);
            float d = Mth.sqrt(dx * dx + dz * dz);
            if (d > front + 1) continue;
            int x = ox + dx, z = oz + dz;
            // las paredes llevan la onda un poco por detras segun la altura: parece que la energia sube por ellas
            float dd = d + Math.max(0, y - (float) sp.y) * 0.35f;
            float vein = Mth.sin(x * 0.21f + z * 0.17f + y * 0.11f + time * 0.03f) + Mth.sin(x * 0.13f - z * 0.19f - time * 0.05f);
            float flow = 0.5f + 0.5f * Mth.sin(dd * 0.55f - time * 0.22f + vein * 1.3f);
            flow = flow * flow * flow;
            // DPB mod 1.0.30: mas intenso, sube durante el minuto y cambia de color con la paleta de los pilares
            float edgeF = Math.max(0f, 1f - (front - d) / 4f) * (front < GR ? 1f : 0f), grow = Math.min(1f, 0.6f + t / 1500f);
            float a = fade * grow * Math.min(1f, 0.2f + 0.55f * flow + 0.45f * edgeF) * Math.min(1f, (front + 1 - d)) * (fc == 0 ? 1f : 0.85f);
            if (a <= 0.01f) continue;
            int base = roarCol(time * 0.012f + d * 0.03f + vein * 0.4f);
            int col = mix(mix(base, 0x2A0A5A, 0.45f), mix(base, 0xFFFFFF, 0.35f), flow);
            double x0 = x - cp.x, y0 = y - cp.y, z0 = z - cp.z, e = 0.02;
            switch (fc) {
                case 0 -> { double yy = y0 + 1 + e; quad(vc, m, x0, yy, z0, x0 + 1, yy, z0, x0 + 1, yy, z0 + 1, x0, yy, z0 + 1, col, a); }
                case 1 -> { double xx = x0 + 1 + e; quad(vc, m, xx, y0, z0, xx, y0, z0 + 1, xx, y0 + 1, z0 + 1, xx, y0 + 1, z0, col, a); }
                case 2 -> { double xx = x0 - e; quad(vc, m, xx, y0, z0, xx, y0, z0 + 1, xx, y0 + 1, z0 + 1, xx, y0 + 1, z0, col, a); }
                case 3 -> { double zz = z0 + 1 + e; quad(vc, m, x0, y0, zz, x0 + 1, y0, zz, x0 + 1, y0 + 1, zz, x0, y0 + 1, zz, col, a); }
                default -> { double zz = z0 - e; quad(vc, m, x0, y0, zz, x0 + 1, y0, zz, x0 + 1, y0 + 1, zz, x0, y0 + 1, zz, col, a); }
            }
        }
    }

    private static void quad(VertexConsumer vc, Matrix4f m, double ax, double ay, double az, double bx, double by, double bz,
                             double cx, double cy, double cz, double dx, double dy, double dz, int col, float a) {
        v(vc, m, ax, ay, az, 0.5f, 0.5f, col, a); v(vc, m, bx, by, bz, 0.5f, 0.5f, col, a);
        v(vc, m, cx, cy, cz, 0.5f, 0.5f, col, a); v(vc, m, dx, dy, dz, 0.5f, 0.5f, col, a);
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
                // 1.0.5: la red que cae se va posando sobre el relieve (cada tramo no baja de su bloque): llega al suelo ya con la
                // forma de la huella, sin el plano plano que atravesaba el terreno y luego saltaba a la huella
                if (k == 0 && falling && g.segs != null) {
                    for (float[] sg : g.segs) ribbon(vc, m, cp, sg[0], Math.max(y, sg[1]), sg[2], sg[3], Math.max(y, sg[4]), sg[5], col, ak, 1.0);
                    continue;
                }
                gridLines(g, cp.x, cp.z, GRID_WIN, (xa, za, xb, zb) -> ribbon(vc, m, cp, xa, y, za, xb, y, zb, col, ak, 1.0));
            }
            return;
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

    /** Al tocar el suelo: deja la huella (la misma con la que ha caido) y suelta chispas en los cruces cercanos. */
    private static void gridLand(Minecraft mc, Grid g) {
        if (mc.level == null || mc.player == null) return;
        var lv = mc.level;
        double px = mc.player.getX(), pz = mc.player.getZ();
        List<float[]> print = g.segs != null ? g.segs : gridPrint(mc, g);   // 1.0.5
        Print pr = new Print();
        pr.segs = print; pr.color = g.color; pr.hold = pr.fade = g.last ? GRID_PRINT_LAST : GRID_PRINT;
        if (PRINTS.size() >= 16) PRINTS.remove(0);   // 1.0.2i: nunca se pierde la huella nueva
        PRINTS.add(pr);
        gridSparks(mc, g, px, pz);
    }

    /** 1.0.5: huella de la red sobre el relieve alrededor del jugador (trozos de 0,5 bloques; paredes en los escalones). */
    private static List<float[]> gridPrint(Minecraft mc, Grid g) {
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
                double y = h <= lv.getMinBuildHeight() + 1 ? Double.NaN : h + 0.06;
                // 1.0.2i: siempre encima de los bloques: en cada escalon la linea sube/baja por la pared (antes se cortaba o se hundia)
                if (i > 0 && !Double.isNaN(y) && !Double.isNaN(py)) {
                    if (Math.abs(y - py) < 0.01) print.add(new float[]{(float) lx, (float) py, (float) lz, (float) x, (float) y, (float) z});
                    else {
                        // borde del bloque entre los dos puntos: tramo plano en cada lado y una cinta vertical en la pared
                        double mx = (lx + x) * 0.5, mz = (lz + z) * 0.5, ex = (x - lx) * 0.02, ez = (z - lz) * 0.02;
                        print.add(new float[]{(float) lx, (float) py, (float) lz, (float) (mx - ex), (float) py, (float) (mz - ez)});
                        print.add(new float[]{(float) (mx - ex), (float) py, (float) (mz - ez), (float) (mx + ex), (float) y, (float) (mz + ez)});
                        print.add(new float[]{(float) (mx + ex), (float) y, (float) (mz + ez), (float) x, (float) y, (float) z});
                    }
                }
                py = y; lx = x; lz = z;
            }
        });
        return print;
    }

    /** Chispas en los cruces de la red a menos de 16 bloques del jugador. */
    private static void gridSparks(Minecraft mc, Grid g, double px, double pz) {
        var lv = mc.level;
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

    // ---------- 1.0.2g: estela de fuego por el suelo ----------
    /** Apunta donde pisa la entidad (un punto cada tick, 16 como maximo) y suelta alguna llama; true = quitarla. */
    private static boolean fireTrailTick(Minecraft mc, FTrail ft) {
        Entity en = mc.level.getEntity(ft.ent);
        // 1.0.5: sin la entidad en el cliente (lejos), el fuego sigue la posicion que manda el servidor para su pilar de luz
        Vec3 ep = CpLasers.trailFoot(ft.ent, 1f);   // DPB mod 1.0.68: el pie del laser primero (con la entidad el rastro iba adelantado)
        if (ep == null && en != null) ep = en.position();
        if (ep == null) for (LPillar lp : LPILLARS) if (lp.ent == ft.ent && lp.at != null && lp.at.lengthSqr() > 0) { ep = lp.at; break; }
        if (ep == null) ep = CpLasers.groundOf(ft.ent);   // DPB mod 1.0.59: desde 1.0.56 los rayos de la jaula ya no tienen pilar de luz
        if (ep == null) ep = ft.at;   // DPB mod 1.0.66: rastro puesto desde el cliente (trailAt)
        if (++ft.age >= ft.life + 16 || (ep == null && ft.pts.isEmpty())) return true;
        ft.heat = CpLasers.trailHeat(ft.ent);
        if (ep != null && ft.age < ft.life) {
            int g = (int) Math.round(pillarGround(mc, ep.x, ep.y, ep.z));
            ft.pts.addFirst(new double[]{ep.x, g, ep.z});
            // DPB mod 1.0.68: con el laser grueso deja pequenas llamaradas color fuego detras / ejecutor: cliente / forzar: -
            if (ft.heat > 0.5f && ft.age % 4 == 0 && ft.pts.size() > 3) {
                double[] q = ft.pts.toArray(new double[0][])[2 + RND.nextInt(Math.min(6, ft.pts.size() - 2))];
                AttackLines.flareAt(new Vec3(q[0] + RND.nextGaussian() * 0.4, q[1], q[2] + RND.nextGaussian() * 0.4), 1.6f + RND.nextFloat() * 1.4f, 0.5f + RND.nextFloat() * 0.3f, RND.nextBoolean() ? 0xFF7A1A : 0xFF5A00, 12 + RND.nextInt(8));
            }
            if (RND.nextInt(3) == 0) {   // DPB mod 1.0.58: brasa VFX morada en vez de la llama de alma vanilla / ejecutor: cliente / forzar: rayos de la jaula
                P q = add(0, ep.x + RND.nextGaussian() * 0.5, g + 0.2, ep.z + RND.nextGaussian() * 0.5, RND.nextBoolean() ? 0xC060FF : 0xFF9CF0, 0.12f, 16 + RND.nextInt(10));
                q.vy = 0.05; q.drag = 0.96f;
            }
        } else if (!ft.pts.isEmpty()) ft.pts.pollLast();   // al acabar se apaga de la cola hacia la cabeza
        while (ft.pts.size() > (int) (20 * ft.size)) ft.pts.pollLast();   // DPB mod 1.0.65: 28 -> 20 (rastro mas corto)   // 1.0.2g: mas larga con mas tamano; DPB mod 1.0.60: 16 -> 28 (rastro mas largo)
        return false;
    }

    // DPB mod 1.0.66: rastro de aura sin entidad: lo alarga y le pone el punto del suelo que sigue (key propia, negativa) /
    // ejecutor: cliente (CpLasers.onTick, 34 LASER) / forzar: /dpb attack cp/a34
    static void trailAt(int key, Vec3 p, int col, float size, int life) {
        FTrail ft = null;
        for (FTrail o : FTRAILS) if (o.ent == key) ft = o;
        if (ft == null) { if (FTRAILS.size() >= 96) return; ft = new FTrail(); ft.ent = key; FTRAILS.add(ft); }
        ft.at = p; ft.col = col; ft.size = size; ft.life = ft.age + life;
    }

    // DPB mod 1.0.67: rastro de los rayos de la jaula y de los laseres que orbitan el dragon (34 LASER) = la misma aura de fuego
    // morado de los pilares del Final Roar (referencia.png): cinta fire_wall animada paralela al camino, capa morada B04CFF y capa
    // clara E89AFF mas baja, que baja y se apaga hacia la cola; un poco mas alta que la del Final Roar (7,5 bloques en vez de 6).
    // Sustituye al aura de 1.0.63-1.0.66 (hz_aura) / ejecutor: cliente / forzar: automatico en Chaos Prison, /dpb attack cp/a34
    private static void fireTrailsDraw(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, Minecraft mc, Vector3f left, float pt) {
        VertexConsumer fv = bs.getBuffer(spriteType("fire_wall", false));
        float time = (mc.level.getGameTime() % 100000L) + pt;
        int fi = Math.floorMod((int) (time / 2), 8);
        float fv0 = fi / 8f, fv1 = (fi + 1) / 8f;
        for (FTrail ft : FTRAILS) {
            float fade = Math.min(1f, (ft.life + 16 - ft.age) / 16f);
            // DPB mod 1.0.68: con el laser grueso el rastro crece y toma su color fuego; empieza en el pie del laser dibujado
            float hh = ft.heat * ft.heat * (3 - 2 * ft.heat), H = 7.5f * (1 + 0.6f * hh);
            int c1 = mix(0xB04CFF, 0xFF7A1A, hh), c2 = mix(0xE89AFF, 0xFFD080, hh);
            int n = ft.pts.size(), k = 0;
            double[] a = null;
            Vec3 foot = CpLasers.trailFoot(ft.ent, pt);
            java.util.Iterator<double[]> itp = ft.pts.iterator();
            if (foot != null && itp.hasNext()) { double[] h = itp.next(); a = new double[]{foot.x, h[1], foot.z}; k = 1; }
            while (itp.hasNext()) {
                double[] b = itp.next();
                if (a != null) {
                    double ddx = a[0] - b[0], ddz = a[2] - b[2];
                    if (ddx * ddx + ddz * ddz > 400) break;   // salto: no es el mismo camino (como en el Final Roar)
                    float s0 = (k - 1f) / Math.max(1, n - 1), s1 = k / (float) Math.max(1, n - 1);
                    float h0 = H * (1 - 0.8f * s0), h1 = H * (1 - 0.8f * s1);
                    float a0 = fade * (1 - s0), a1 = fade * (1 - s1);
                    double ax = a[0] - cp.x, az = a[2] - cp.z, bx = b[0] - cp.x, bz = b[2] - cp.z, ya = a[1] - 0.25 - cp.y, yb = b[1] - 0.25 - cp.y;
                    v(fv, m, ax, ya, az, s0, fv1, c1, a0);
                    v(fv, m, bx, yb, bz, s1, fv1, c1, a1);
                    v(fv, m, bx, yb + h1, bz, s1, fv0, c1, a1);
                    v(fv, m, ax, ya + h0, az, s0, fv0, c1, a0);
                    v(fv, m, ax, ya, az, s0, fv1, c2, a0);
                    v(fv, m, bx, yb, bz, s1, fv1, c2, a1);
                    v(fv, m, bx, yb + h1 * 0.6, bz, s1, fv0, c2, a1);
                    v(fv, m, ax, ya + h0 * 0.6, az, s0, fv0, c2, a0);
                }
                a = b; k++;
            }
        }
    }

    /** 1.0.2g: anillo pixelado en el suelo (borde que late, relleno a cuadros y un segundo anillo que se cierra hacia el centro). */
    /** 1.0.2i: altura del suelo en la columna (cacheada por anillo); si no hay suelo cerca de su altura, la del anillo. */
    private static double gRingY(Minecraft mc, GRing g, double x, double z) {
        int bx = Mth.floor(x), bz = Mth.floor(z);
        long k = net.minecraft.core.BlockPos.asLong(bx, 0, bz);
        if (!g.gh.containsKey(k)) {
            int h = mc.level.getHeight(net.minecraft.world.level.levelgen.Heightmap.Types.MOTION_BLOCKING_NO_LEAVES, bx, bz);
            g.gh.put(k, Math.abs(h - g.y) > 8 || h <= mc.level.getMinBuildHeight() + 1 ? Integer.MIN_VALUE : h);
        }
        int h = g.gh.get(k);
        return h == Integer.MIN_VALUE ? g.y : h;
    }

    private static void groundRingsDraw(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, Minecraft mc, float pt) {
        RenderType rt = spriteType("px", false);
        VertexConsumer vc = bs.getBuffer(rt);
        for (GRing g : GRINGS) {
            float t = g.age + pt, a = Math.min(1f, t / 4f) * Mth.clamp((g.life + 4 - t) / 4f, 0f, 1f);
            if (a <= 0) continue;
            // 1.0.5: sobre el vacio (fuera de la isla) no hay anillo de aviso
            if (mc.level.getHeight(net.minecraft.world.level.levelgen.Heightmap.Types.MOTION_BLOCKING_NO_LEAVES, Mth.floor(g.x), Mth.floor(g.z)) <= mc.level.getMinBuildHeight() + 1) continue;
            double px = 0.25, r = g.r, gy = g.y + 0.02 - cp.y, h = px * 0.5;
            double in = r * (1 - ((t * 0.06) % 1.0));
            int n = (int) Math.ceil(r / px) + 1;
            int glow = mix(g.color, 0xFFFFFF, 0.45f);   // 1.0.2i: brillo del mismo color (antes turquesa)
            float ea = a * (0.75f + 0.25f * Mth.sin(t * 0.5f));
            for (int i = -n; i < n; i++)
                for (int j = -n; j < n; j++) {
                    double ux = (i + 0.5) * px, uz = (j + 0.5) * px, d = Math.sqrt(ux * ux + uz * uz);
                    if (d > r + px) continue;
                    double cx = g.x + ux - cp.x, cz = g.z + uz - cp.z;
                    gy = gRingY(mc, g, g.x + ux, g.z + uz) + 0.02 - cp.y;   // 1.0.2i: cada pixel sobre el bloque de debajo (sigue el relieve)
                    if (Math.abs(d - r) < px * 0.55) flat(vc, m, cx - h, cz - h, cx + h, cz - h, cx + h, cz + h, cx - h, cz + h, gy + 0.01, glow, ea);
                    else if (Math.abs(d - in) < px * 0.5 && in > px) flat(vc, m, cx - h, cz - h, cx + h, cz - h, cx + h, cz + h, cx - h, cz + h, gy + 0.005, glow, a * 0.6f);
                    else if (d < r) flat(vc, m, cx - h, cz - h, cx + h, cz - h, cx + h, cz + h, cx - h, cz + h, gy, g.color, a * (((i + j) & 1) == 0 ? 0.45f : 0.28f));
                }
        }
        bs.endBatch(rt);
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
            // 1.0.2g: color sculk: cuerpo verde azulado oscuro con un brillo turquesa suave (antes nucleo blanco y celeste)
            edge(vc, m, s.x, s.y, s.z, ex, ey, ez, 0x2FB8A8, a * 0.18f, cp, lz.w * 4.0 * fl);
            edge(vc, m, s.x, s.y, s.z, ex, ey, ez, lz.color, a * 0.9f, cp, lz.w * 1.6);
            edge(vc, m, s.x, s.y, s.z, ex, ey, ez, 0x5FD6C4, a * 0.75f, cp, lz.w * 0.5 * fl);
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
    private static final int DA_FREED = 0xFFB8E4, DA_PRIME = 0xD45CFF, DA_CORE = 0xFFE6F6, DA_PINK = 0xFF9CDC, DA_UV = 0x7A1CFF;   // 1.0.2i: rosa / ultravioleta

    /** Guarda la estela y suelta chispas; devuelve true cuando hay que quitarla. */
    private static boolean dragonAuraTick(Minecraft mc, DAura da) {
        Entity en = mc.level.getEntity(da.ent);
        if (en == null || (++da.age >= da.life && da.boost <= 0)) return true;
        if (da.boost > 0) da.boost--;
        Entity[] parts = parts(en);
        Vec3 c = bodyCore(en, 1f);
        da.pts.addFirst(c);
        Vec3[] tips = wingTips(en, 1f);
        if (tips != null) { da.wl.addFirst(tips[0]); da.wr.addFirst(tips[1]); }
        int keep = da.boost > 0 ? 26 : 18;   // 1.0.2g: estelas en todos los modos, mas largas en los dives/dashes
        while (da.pts.size() > keep) da.pts.pollLast();
        while (da.wl.size() > keep) da.wl.pollLast();
        while (da.wr.size() > keep) da.wr.pollLast();
        boolean b = da.boost > 0;
        int col = b ? DA_UV : DA_PINK;
        for (int i = 0; i < (b ? 6 : da.mode == 2 ? 3 : 2); i++) {
            Vec3 pc = c;   // 1.0.2i: las chispas salen solo del nucleo
            Vec3 d = new Vec3(RND.nextGaussian(), RND.nextGaussian() * 0.6, RND.nextGaussian()).normalize().scale(2.0 + RND.nextDouble() * 1.5);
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
            // 1.0.2i: una sola bola de aura en el nucleo del cuerpo (sin las de cada parte), siempre rosadita; en dashes y
            // dives se intensifica a un ultravioleta fuerte
            Vec3 c = bodyCore(en, pt).subtract(cp);
            float s = 6.5f * k;
            int bc = bo > 0.05f ? mix(DA_PINK, DA_UV, Math.min(1f, bo * 1.3f)) : DA_PINK;
            billboardUV(gv, m, c, left, up, s * (1f + bo * 0.5f), bc, Math.min(1f, a * 0.3f * (1f + bo * 1.8f)));
            billboardUV(gv, m, c, left, up, s * 0.45f, bo > 0.05f ? mix(DA_CORE, DA_UV, bo * 0.5f) : DA_CORE, Math.min(1f, a * 0.28f * (1f + bo * 1.5f)));
        }
        bs.endBatch(spriteType("glow", false));
        VertexConsumer vc = bs.getBuffer(spriteType("px", false));
        for (DAura da : DAURAS) {
            Entity en = mc.level.getEntity(da.ent);
            if (en == null || da.pts.size() < 3) continue;
            float bo = da.boost > 0 ? 1.8f : 1f;
            int col = da.boost > 0 ? DA_UV : DA_PINK;   // 1.0.2i
            // 1.0.2g: la estela empieza justo en el nucleo dibujado (posicion interpolada): no se despega del cuerpo
            auraTrail(vc, m, cp, bodyCore(en, pt), da.pts, col, 3.2 * bo, 1.1 * bo, 0.45f * bo);
            Vec3[] tips = wingTips(en, pt);
            if (tips != null) {
                auraTrail(vc, m, cp, tips[0], da.wl, col, 1.3 * bo, 0.45 * bo, 0.4f * bo);
                auraTrail(vc, m, cp, tips[1], da.wr, col, 1.3 * bo, 0.45 * bo, 0.4f * bo);
            }
        }
        bs.endBatch(spriteType("px", false));
    }

    /** 1.0.2g: una estela (halo de color + nucleo claro) desde "head" por los puntos guardados, cada vez mas fina. */
    private static void auraTrail(VertexConsumer vc, Matrix4f m, Vec3 cp, Vec3 head, java.util.ArrayDeque<Vec3> pts, int col, double w, double wc, float a) {
        Vec3 prev = head;
        int i = 0, n = pts.size() + 1;
        for (Vec3 q : pts) {
            i++;
            float f = 1f - i / (float) n;
            edge(vc, m, prev.x, prev.y, prev.z, q.x, q.y, q.z, col, Math.min(1f, a * f), cp, w * f);
            edge(vc, m, prev.x, prev.y, prev.z, q.x, q.y, q.z, DA_CORE, Math.min(1f, a * 1.1f * f), cp, wc * f);
            prev = q;
        }
    }

    /** 1.0.2g: centro del cuerpo del dragon (parte "body") interpolado. */
    private static Vec3 bodyCore(Entity en, float pt) {
        Entity[] parts = parts(en);
        return parts.length > 2 ? partCenter(parts[2], pt) : center(en, pt);   // partes: cabeza, cuello, cuerpo, cola x3, alas x2
    }

    /**
     * 1.0.2g: puntas de las dos alas del dragon siguiendo el aleteo del modelo vanilla (EnderDragonRenderer: el ala gira
     * (sin(flap) + 0.125) * 0.8 rad hacia abajo; mide ~7.7 bloques desde el cuerpo). Lado = de la parte del cuerpo a la del ala.
     */
    private static Vec3[] wingTips(Entity en, float pt) {
        if (!(en instanceof net.minecraft.world.entity.boss.enderdragon.EnderDragon d)) return null;
        Entity[] parts = d.getSubEntities();
        if (parts.length < 9) return null;
        Vec3 body = partCenter(parts[2], pt);
        float fl = Mth.lerp(pt, d.oFlapTime, d.flapTime) * Mth.TWO_PI;
        double z = (Mth.sin(fl) + 0.125) * 0.8, L = 7.7;
        Vec3[] out = new Vec3[2];
        for (int k = 0; k < 2; k++) {
            Vec3 w = partCenter(parts[7 + k], pt).subtract(body);
            Vec3 side = new Vec3(w.x, 0, w.z);
            side = side.lengthSqr() < 1e-4 ? new Vec3(1, 0, 0) : side.normalize();
            out[k] = body.add(side.scale(L * Math.cos(z))).add(0, -L * Math.sin(z) + 0.6, 0);
        }
        return out;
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
        if (sp.mode >= 4) {                                // 1.0.20: ojo y rueda del eye dash (EyeWheel)
            // DPB mod 1.0.34: solo la rueda furiosa (naranja) deja fuego morado; la normal deja motas verdes redondas / ejecutor: cliente / forzar: /dpbhook chest eye|feye
            if (sp.mode == 5 && sp.age > 0 && en.distanceToSqr(sp.ox, sp.oy, sp.oz) > 0.01) {
                if ((sp.color & 0xFFFFFF) == 0xFF6A1A) BattleFx.flame(en.add(0, 0.1 - sp.r, 0), Vec3.ZERO, sp.r > 2 ? 1.9f : sp.r > 1 ? 1.4f : 0.9f, 34, 0xB04CFF);
                else for (int k = 0; k < 3; k++) {
                    P q = add(8, en.x + RND.nextGaussian() * 0.4, en.y - sp.r + 0.2, en.z + RND.nextGaussian() * 0.4, RND.nextInt(3) == 0 ? 0xFFFFFF : sp.color, 0.12f + RND.nextFloat() * 0.1f, 16 + RND.nextInt(12));
                    q.vy = 0.04 + RND.nextDouble() * 0.06; q.vx = RND.nextGaussian() * 0.03; q.vz = RND.nextGaussian() * 0.03; q.drag = 0.92f; q.round = true;
                }
            }
            return;
        }
        if (sp.mode >= 2) { tornadoTick(sp, en); return; }
        double t = sp.age * 0.55;
        // 1.0.16: fuego morado del mod: los discos lo sueltan por el borde al girar (en lugar de las llamas y la estela roja de
        // particulas) y las ruedas del eye dash lo dejan por donde pasan
        boolean moves = sp.age > 0 && en.distanceToSqr(sp.ox, sp.oy, sp.oz) > 0.01;
        if (sp.mode == 0) for (int k = 0; k < 3; k++) {
            double a = t + k * Math.PI * 2 / 3;
            BattleFx.flame(en.add(Math.cos(a) * sp.r, 0, Math.sin(a) * sp.r), new Vec3(-Math.sin(a) * 0.12, 0, Math.cos(a) * 0.12), 2f, 14, sp.color);
        } else if (moves) BattleFx.flame(en.add(0, 0.1 - sp.r, 0), Vec3.ZERO, sp.r > 2 ? 1.9f : sp.r > 1 ? 1.4f : 0.9f, 34, 0xB04CFF);   // la furiosa tambien en morado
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
        // 1.0.6: brasas pixeladas (cadena de pixeles) que saltan del borde en la direccion del giro
        for (int k = 0; k < 2; k++) {
            double a = RND.nextDouble() * Math.PI * 2;
            double ux = sp.mode == 0 ? 1 : Math.cos(sp.yaw), uz = sp.mode == 0 ? 0 : Math.sin(sp.yaw), vy = sp.mode == 0 ? 0 : 1, vz = sp.mode == 0 ? 1 : 0;
            double px = en.x + Math.cos(a) * ux * sp.r, py = en.y + Math.sin(a) * vy * sp.r, pz = en.z + Math.cos(a) * uz * sp.r + Math.sin(a) * vz * sp.r;
            P q = add(11, px, py, pz, RND.nextInt(3) == 0 ? 0xFFFFFF : mix(sp.color, 0xFFFFFF, 0.4f), 0.08f + RND.nextFloat() * 0.05f, 8 + RND.nextInt(8));
            double tx = -Math.sin(a) * ux, ty = Math.cos(a) * vy, tz = -Math.sin(a) * uz + Math.cos(a) * vz, sgn = sp.mode == 0 ? 1 : -1;
            q.vx = tx * 0.5 * sgn; q.vy = ty * 0.5 * sgn + 0.05; q.vz = tz * 0.5 * sgn; q.drag = 0.88f;
        }
    }

    /** Aro de 2 capas, 3 arcos brillantes que giran rapido con estela que se apaga detras, y radios tenues. */
    private static void spinsDraw(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, Minecraft mc, float pt) {
        VertexConsumer vc = bs.getBuffer(spriteType("px", false));
        for (Spin sp : SPINS) {
            if (sp.mode >= 4) {                            // 1.0.20: ojo y rueda del eye dash, en su propia capa
                float t4 = sp.age + pt, a4 = Math.min(1f, t4 / 4f) * Math.min(1f, (sp.life - t4) / 4f);
                if (a4 > 0) EyeWheel.draw(bs, m, cp, new Vec3(Mth.lerp(pt, sp.ox, sp.x), Mth.lerp(pt, sp.oy, sp.y), Mth.lerp(pt, sp.oz, sp.z)),
                        sp.mode == 5, sp.yaw, sp.r, sp.color, Mth.lerp(pt, sp.growO, sp.grow), sp.ent, t4, a4);
                vc = bs.getBuffer(spriteType("px", false));
                continue;
            }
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
            spinExtras(bs, vc, m, cp, mc, sp, c, ux, uy, uz, vx, vy, vz, t, a);   // 1.0.6
        }
    }

    /**
     * 1.0.6: mas animacion en discos (shurikens) y ruedas, en pixeles: 4 cuchillas curvas de pixeles que giran fuera del
     * aro, eco del aro (anillo fantasma que se abre y se apaga), nucleo con brillo que late y rombos en el borde.
     */
    private static void spinExtras(MultiBufferSource.BufferSource bs, VertexConsumer px, Matrix4f m, Vec3 cp, Minecraft mc, Spin sp, Vec3 c,
                                   double ux, double uy, double uz, double vx, double vy, double vz, float t, float a) {
        Vector3f left = new Vector3f(), up = new Vector3f();
        camAxes(mc, left, up);
        double r = sp.r, spin = t * (sp.mode == 0 ? 0.55 : -0.45);
        int light = mix(sp.color, 0xFFFFFF, 0.55f);
        // cuchillas: arcos de pixeles que salen del aro y se curvan hacia atras
        for (int b = 0; b < 4; b++) for (int j = 0; j < 9; j++) {
            double f = j / 8.0, an = spin + b * Math.PI / 2 - f * 0.9 * (sp.mode == 0 ? 1 : -1), rr = r * (0.75 + 0.6 * f);
            double x = c.x + (Math.cos(an) * ux + Math.sin(an) * vx) * rr, y = c.y + (Math.cos(an) * uy + Math.sin(an) * vy) * rr, z = c.z + (Math.cos(an) * uz + Math.sin(an) * vz) * rr;
            billboardUV(px, m, new Vec3(x - cp.x, y - cp.y, z - cp.z), left, up, (float) (0.34 - 0.2 * f), j < 3 ? 0xFFFFFF : j < 6 ? light : sp.color, a * (float) (1 - f * 0.6));
        }
        // eco del aro: cada 10 ticks un anillo que se abre un 40 % y se apaga
        float ep = (t % 10f) / 10f;
        double er = r * (1 + 0.4 * ep);
        for (int i = 0; i < 32; i++) {
            if (i % 2 == 1) continue;
            double an = i * Math.PI * 2 / 32 - spin * 0.3;
            double x = c.x + (Math.cos(an) * ux + Math.sin(an) * vx) * er, y = c.y + (Math.cos(an) * uy + Math.sin(an) * vy) * er, z = c.z + (Math.cos(an) * uz + Math.sin(an) * vz) * er;
            billboardUV(px, m, new Vec3(x - cp.x, y - cp.y, z - cp.z), left, up, 0.2f, light, a * (1 - ep) * 0.8f);
        }
        // rombos en el borde (8, giran con el aro)
        for (int k = 0; k < 8; k++) {
            double an = spin + k * Math.PI / 4 + Math.PI / 8;
            double x = c.x + (Math.cos(an) * ux + Math.sin(an) * vx) * r, y = c.y + (Math.cos(an) * uy + Math.sin(an) * vy) * r, z = c.z + (Math.cos(an) * uz + Math.sin(an) * vz) * r;
            billboard(px, m, new Vec3(x - cp.x, y - cp.y, z - cp.z), left, up, 0.42f, (float) Math.PI / 4, 0xFFFFFF, a);
        }
        // nucleo con brillo
        VertexConsumer gl = bs.getBuffer(spriteType("glow", false, true));
        float pl = 0.8f + 0.2f * Mth.sin(t * 0.5f);
        billboardUV(gl, m, c.subtract(cp), left, up, (float) (r * 1.6) * pl, sp.color, 0.35f * a);
        billboardUV(gl, m, c.subtract(cp), left, up, (float) (r * 0.6) * pl, 0xFFFFFF, 0.35f * a);
    }

    /** 1.0.6: ejes de la camara (para billboards fuera de render()). */
    private static void camAxes(Minecraft mc, Vector3f left, Vector3f up) {
        var cam = mc.gameRenderer.getMainCamera();
        left.set(cam.getLeftVector());
        up.set(cam.getUpVector());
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
    /** Zigzag de tramos de 1,5-3 bloques desde arriba hasta el suelo; 1.0.2g: como mucho 2 ramas cortas (antes muchas), chispas al tocar. */
    /** 1.0.4: mini rayo de neon de a a b: zigzag fino (1 quiebro cada ~0,7 bloques) que tiembla al renovarse; sin ramas ni destello. */
    private static Bolt boltLine(double ax, double ay, double az, double bx, double by, double bz, int color, int life, int seed) {
        Bolt b = new Bolt();
        b.color = color; b.life = Math.max(3, life); b.x = bx; b.y = by; b.z = bz; b.line = true;
        java.util.Random r = new java.util.Random(seed);
        double len = Math.sqrt((bx - ax) * (bx - ax) + (by - ay) * (by - ay) + (bz - az) * (bz - az));
        int n = Math.max(2, (int) (len / 0.7));
        double px = ax, py = ay, pz = az;
        for (int i = 1; i <= n; i++) {
            double f = i / (double) n, j = i == n ? 0 : 0.35;
            double nx = Mth.lerp(f, ax, bx) + (r.nextDouble() - 0.5) * j, ny = Mth.lerp(f, ay, by) + (r.nextDouble() - 0.5) * j, nz = Mth.lerp(f, az, bz) + (r.nextDouble() - 0.5) * j;
            b.segs.add(new double[]{px, py, pz, nx, ny, nz, 0.3});
            px = nx; py = ny; pz = nz;
        }
        return b;
    }

    private static Bolt boltMake(double x, double y, double z, float h, int color, int life, int seed) {
        Bolt b = new Bolt();
        b.color = color; b.life = Math.max(6, life); b.x = x; b.y = y; b.z = z;
        java.util.Random r = new java.util.Random(seed);
        double cx = x + (r.nextDouble() - 0.5) * h * 0.3, cy = y + h, cz = z + (r.nextDouble() - 0.5) * h * 0.3;
        int n = Math.max(8, (int) (h / 2)), branches = 0;
        for (int i = 1; i <= n; i++) {
            double f = i / (double) n;
            double nx = Mth.lerp(f, cx, x) + (i == n ? 0 : (r.nextDouble() - 0.5) * 1.8), ny = Mth.lerp(f, y + h, y), nz = Mth.lerp(f, cz, z) + (i == n ? 0 : (r.nextDouble() - 0.5) * 1.8);
            double[] prev = i == 1 ? new double[]{cx, cy, cz} : new double[]{b.segs.get(b.segs.size() - 1)[3], b.segs.get(b.segs.size() - 1)[4], b.segs.get(b.segs.size() - 1)[5]};
            b.segs.add(new double[]{prev[0], prev[1], prev[2], nx, ny, nz, 1.0});
            if (i > 1 && i < n / 2 && branches < 2 && r.nextInt(6) == 0) {
                branches++;
                // rama: 2-3 tramos hacia fuera y abajo, mas fina
                double bx = nx, by = ny, bz = nz, dx = r.nextDouble() - 0.5, dz = r.nextDouble() - 0.5;
                int len = 2 + r.nextInt(2);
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
            double th = b.line ? 0.38 : 1;   // 1.0.16: los cables entre tridentes, mucho mas finos
            for (double[] s : b.segs) {
                // 1.0.2g: halo ancho y suave + cuerpo + nucleo blanco (neon)
                edge(vc, m, s[0], s[1], s[2], s[3], s[4], s[5], b.color, a * 0.22f, cp, 4.0 * s[6] * th);
                edge(vc, m, s[0], s[1], s[2], s[3], s[4], s[5], b.color, a, cp, 1.6 * s[6] * th);
                edge(vc, m, s[0], s[1], s[2], s[3], s[4], s[5], mix(b.color, 0xFFFFFF, 0.6f), a * 0.9f, cp, 0.45 * s[6] * th);
            }
            if (b.line) continue;   // 1.0.4: los mini rayos de los cables no llevan destello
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
        // DPB mod 1.0.35: la jaula es mas transparente y late como un corazon lento (dos golpes cada 5 s) hasta su opacidad maxima /
        // ejecutor: cliente (cageDraw) / forzar: entrar en la Chaos Prison
        a *= cageBeat(mc.level.getGameTime() + pt);
        float pulse = 1f;
        // DPB mod 1.0.28: la jaula usa una pareja complementaria de Duo que cambia cada 5 s (aristas y barrotes alternos en un color,
        // rejilla y cadenas en el otro) / ejecutor: cliente (cageDraw) / forzar: entrar en la Chaos Prison
        float dx = (mc.level.getGameTime() + pt) / 100f;
        int ca = Duo.at(dx, 0), cb = Duo.at(dx, 1);
        // aristas: pares de esquinas que difieren en un solo eje
        for (int i = 0; i < 8; i++) for (int j = i + 1; j < 8; j++) {
            int diff = i ^ j;
            if (diff != 1 && diff != 2 && diff != 4) continue;
            double[] p = corners[i], q = corners[j];
            edge(vc, m, p[0], p[1], p[2], q[0], q[1], q[2], ca, a * pulse, cp, 1.0);
        }
        // barrotes verticales en las 4 caras (5 por cara) y rejilla arriba y abajo
        int bars = 5;
        for (int face = 0; face < 4; face++) {
            for (int b = 1; b <= bars; b++) {
                double u = -h + 2 * h * b / (bars + 1);
                double[] lx = face == 0 ? new double[]{u, h} : face == 1 ? new double[]{u, -h} : face == 2 ? new double[]{h, u} : new double[]{-h, u};
                double[] p = w.apply(new double[]{lx[0], -h, lx[1]}, null), q = w.apply(new double[]{lx[0], h, lx[1]}, null);
                edge(vc, m, p[0], p[1], p[2], q[0], q[1], q[2], mix((b & 1) == 0 ? cb : ca, 0xFFFFFF, 0.15f), a * 0.75f, cp, 0.45);
            }
        }
        for (int yy = -1; yy <= 1; yy += 2) {
            for (int b = 1; b <= bars; b++) {
                double u = -h + 2 * h * b / (bars + 1);
                double[] p = w.apply(new double[]{u, yy * h, -h}, null), q = w.apply(new double[]{u, yy * h, h}, null);
                edge(vc, m, p[0], p[1], p[2], q[0], q[1], q[2], cb, a * 0.6f, cp, 0.4);
                p = w.apply(new double[]{-h, yy * h, u}, null); q = w.apply(new double[]{h, yy * h, u}, null);
                edge(vc, m, p[0], p[1], p[2], q[0], q[1], q[2], ca, a * 0.6f, cp, 0.4);
            }
        }
        // esquinas que laten y cadenas de cada esquina hacia el dragon
        int ci = 0;
        for (double[] p : corners) {
            double s = 0.9 + 0.3 * Mth.sin(t * 0.3f);
            edge(vc, m, p[0] - s, p[1], p[2], p[0] + s, p[1], p[2], 0xFFFFFF, a, cp, 1.3);
            edge(vc, m, p[0], p[1] - s, p[2], p[0], p[1] + s, p[2], 0xFFFFFF, a, cp, 1.3);
            cageChain(vc, m, cp, new Vec3(p[0], p[1], p[2]), ctr, t, ci++, ca, cb, a);
        }
    }

    // DPB mod 1.0.35: latido de la jaula: base 40 % y dos golpes (fuerte y debil) cada 100 ticks hasta el 100 % / ejecutor: cliente
    // (cageDraw) / forzar: entrar en la Chaos Prison
    private static float cageBeat(float time) {
        float x = time % 100f, b1 = x < 0 ? 0 : (float) Math.exp(-x / 6f), x2 = x - 14, b2 = x2 < 0 ? 0 : 0.7f * (float) Math.exp(-x2 / 7f);
        float rise = x > 92 ? (x - 92) / 8f : 0;   // sube un poco justo antes del golpe
        return 0.4f + 0.6f * Mth.clamp(Math.max(Math.max(b1, b2), rise * rise * 0.6f), 0f, 1f);
    }

    /**
     * DPB mod 1.0.35: cadena de eslabones desde la esquina p hasta cerca del dragon (sustituye a las lineas de energia): eslabones
     * ovalados alternos en planos perpendiculares que se deslizan hacia el dragon, con un poco de comba que se mece; mas
     * tenues en los extremos. Ejecutor: cliente (cageDraw). Forzar: entrar en la Chaos Prison.
     */
    private static void cageChain(VertexConsumer vc, Matrix4f m, Vec3 cp, Vec3 p, Vec3 ctr, float t, int idx, int ca, int cb, float a) {
        Vec3 d = ctr.subtract(p);
        double len = d.length() * 0.82;
        if (len < 1) return;
        Vec3 dir = d.normalize();
        Vec3 n1 = dir.cross(new Vec3(0, 1, 0));
        if (n1.lengthSqr() < 1e-4) n1 = new Vec3(1, 0, 0);
        n1 = n1.normalize();
        Vec3 n2 = dir.cross(n1).normalize();
        final double L = 1.15, W = 0.5, STEP = L * 0.78;
        double slide = (t * 0.025) % STEP;
        int links = (int) (len / STEP);
        for (int i = -1; i <= links; i++) {
            double s0 = i * STEP + slide;
            if (s0 < 0 || s0 > len) continue;
            double u = s0 / len;
            double sag = Math.sin(Math.PI * u) * (0.6 + 0.25 * Mth.sin(t * 0.05f + idx * 1.3f));
            Vec3 c = p.add(dir.scale(s0)).add(0, -sag, 0).add(n1.scale(Math.sin(Math.PI * u) * 0.3 * Mth.sin(t * 0.04f + idx)));
            Vec3 side = ((i & 1) == 0) ? n1 : n2;
            float al = a * (float) Math.min(1, Math.min(u * 6, (1 - u) * 5)) * 0.9f;
            if (al <= 0.01f) continue;
            int col = (i & 1) == 0 ? mix(ca, 0xFFFFFF, 0.2f) : mix(cb, 0xFFFFFF, 0.2f);
            Vec3 prev = null;
            for (int k = 0; k <= 12; k++) {
                double an = k * Math.PI * 2 / 12;
                Vec3 q = c.add(dir.scale(Math.cos(an) * L * 0.5)).add(side.scale(Math.sin(an) * W * 0.5));
                if (prev != null) edge(vc, m, prev.x, prev.y, prev.z, q.x, q.y, q.z, col, al, cp, 0.13);
                prev = q;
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
    // DPB mod 1.0.34: brasa redonda (antes un trazo de pixeles) / ejecutor: cliente (anillo de fuego, Dragon Blood) / forzar: meterse en el End con la raid
    // DPB mod 1.0.45: brasa de lava RECTANGULAR (k 21) que sube mucho mas (antes gota redonda baja) / ejecutor: cliente (Dragon Blood,
    // anillo de fuego) / forzar: mirar una grieta de Dragon Blood con la raid en marcha
    public static void ember(double x, double y, double z, int color) {
        P q = add(21, x, y, z, RND.nextInt(3) == 0 ? 0xFFD6FF : color, 0.06f + RND.nextFloat() * 0.06f, 34 + RND.nextInt(36));
        q.vx = RND.nextGaussian() * 0.02; q.vz = RND.nextGaussian() * 0.02; q.vy = 0.2 + RND.nextDouble() * 0.22; q.drag = 0.975f;
    }

    // DPB mod 1.0.45: BURBUJA DE LAVA que revienta (salpicadura): corona de gotas rectangulares que saltan hacia fuera y arriba,
    // caen con gravedad, y un disco plano en la superficie / ejecutor: cliente (DragonBloodBlock.animateTick, BattleFx) / forzar:
    // mirar una grieta de Dragon Blood
    public static void lavaSplash(double x, double y, double z, int color, float s) {
        int n = 7 + RND.nextInt(6);
        for (int i = 0; i < n; i++) {
            double an = i * Math.PI * 2 / n + RND.nextGaussian() * 0.25, v = (0.05 + RND.nextDouble() * 0.06) * s;
            P q = add(21, x, y + 0.05, z, i % 3 == 0 ? 0xFFD6FF : color, (0.05f + RND.nextFloat() * 0.05f) * s, 14 + RND.nextInt(10));
            q.vx = Math.cos(an) * v; q.vz = Math.sin(an) * v; q.vy = (0.22 + RND.nextDouble() * 0.2) * s; q.grav = 0.035f; q.drag = 0.97f;
        }
        P c = add(21, x, y + 0.05, z, 0xFFFFFF, 0.09f * s, 12);   // gota central que sube recta
        c.vy = 0.38 * s; c.grav = 0.04f; c.drag = 0.97f;
        P d = add(7, x, y + 0.02, z, color, 0.7f * s, 10);
        d.drag = 1;
    }

    /** Suelo bajo cada tramo (se mide al recibir el paquete) y brasas que suben cerca del jugador. */
    // DPB mod 1.0.47: el suelo de cada tramo: si el chunk no esta cargado o no hay suelo, se usa el del ultimo tramo con suelo
    // (o la altura del paquete): el muro ya no desaparece / ejecutor: cliente (onTick) / forzar: /dpbvfx firering 0 64 0 72 14 b04cff 200
    private static void ringTick(Minecraft mc, FireRing fr) {
        if (fr.ground == null || fr.remeasure) {
            int[] g = new int[RING_SEGS];
            int minY = mc.level.getMinBuildHeight() + 1, last = Integer.MIN_VALUE;
            for (int i = 0; i < RING_SEGS; i++) {
                double a = i * Math.PI * 2 / RING_SEGS;
                int bx = Mth.floor(fr.x + Math.cos(a) * fr.r), bz = Mth.floor(fr.z + Math.sin(a) * fr.r);
                int h = mc.level.hasChunk(bx >> 4, bz >> 4) ? mc.level.getHeight(net.minecraft.world.level.levelgen.Heightmap.Types.MOTION_BLOCKING_NO_LEAVES, bx, bz) : minY;
                g[i] = h > minY ? h : Integer.MIN_VALUE;
                if (h > minY) last = h;
            }
            int fb = last != Integer.MIN_VALUE ? last : Mth.floor(fr.y);
            for (int k = 0; k < 2; k++) for (int i = 0; i < RING_SEGS; i++) {   // rellena los huecos con el vecino
                if (g[i] != Integer.MIN_VALUE) { fb = g[i]; continue; }
                if (k == 1) g[i] = fb;
                else if (g[Math.floorMod(i - 1, RING_SEGS)] != Integer.MIN_VALUE) g[i] = g[Math.floorMod(i - 1, RING_SEGS)];
            }
            for (int i = 0; i < RING_SEGS; i++) if (g[i] == Integer.MIN_VALUE) g[i] = fb;
            fr.ground = g; fr.remeasure = false;
        }
        flareTick(mc, fr);   // 1.0.22
        promTick(fr);        // DPB mod 1.0.34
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
        // 1.0.22: el apagado solo en los ultimos 8 ticks (se reenvia cada 20 con vida 30: antes bajaba a la mitad cada segundo)
        float fade = Math.min(1f, t / 20f) * Math.min(1f, (fr.life - t) / 8f);
        if (fade <= 0) return;
        flareDraw(bs, m, cp, fr, t, fade);
        promDraw(bs, m, cp, fr, t, fade);   // DPB mod 1.0.34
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
        ringFlames(bs, m, cp, fr, t, fade);   // DPB mod 1.0.47
    }

    // DPB mod 1.0.47: LLAMAS ANIMADAS del muro (flame_anim, 16 fotogramas): 2 filas de lenguas de pie a lo largo del anillo con
    // olas de altura que lo recorren, base caliente casi blanca y banda de brillo en el suelo; solo las cercanas a la camara /
    // ejecutor: cliente (ringDraw) / forzar: /dpbvfx firering 0 64 0 72 14 b04cff 200
    private static void ringFlames(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, FireRing fr, float t, float fade) {
        Camera cam = Minecraft.getInstance().gameRenderer.getMainCamera();
        Vector3f lh = new Vector3f(cam.getLeftVector().x(), 0, cam.getLeftVector().z());
        if (lh.lengthSquared() < 1e-4f) lh.set(1, 0, 0); else lh.normalize();
        VertexConsumer fa = bs.getBuffer(spriteType("flame_anim", false, true)), gl = bs.getBuffer(spriteType("glow", false, true));
        int n = 180;
        double step = Math.PI * 2 / n;
        int hot = mix(fr.color, 0xFFFFFF, 0.6f), deep = mix(fr.color, 0x2A0050, 0.35f);
        for (int i = 0; i < n; i++) {
            double an = i * step;
            int seg = Math.floorMod((int) Math.round(an / (Math.PI * 2) * RING_SEGS), RING_SEGS);
            double gx = fr.x + Math.cos(an) * fr.r, gz = fr.z + Math.sin(an) * fr.r, gy = fr.ground[seg] - 0.2;
            double dx = gx - cp.x, dz = gz - cp.z;
            if (dx * dx + dz * dz > 140 * 140) continue;
            float wave = 0.65f + 0.35f * Mth.sin((float) an * 9 - t * 0.12f) * Mth.sin((float) an * 4 + t * 0.07f);
            for (int row = 0; row < 2; row++) {
                double rr = row == 0 ? 0.8 : -0.5, a2 = an + (row == 0 ? 0 : step * 0.5);
                Vec3 base = new Vec3(fr.x + Math.cos(a2) * (fr.r + rr) - cp.x, gy - cp.y, fr.z + Math.sin(a2) * (fr.r + rr) - cp.z);
                float hh = fr.h * (row == 0 ? 1.15f : 0.7f) * wave * (0.8f + 0.2f * Mth.sin(t * 0.3f + i * 2.3f));
                BattleFx.flameSprite(fa, m, base, lh, hh * 0.5f, hh, t + i * 3, i * 7 + row, row == 0 ? deep : fr.color, (row == 0 ? 0.6f : 0.85f) * fade);
                if (row == 1) BattleFx.flameSprite(fa, m, base, lh, hh * 0.3f, hh * 0.55f, t + i * 3 + 5, i * 7 + 3, hot, 0.7f * fade);
            }
            if (i % 2 == 0) {                              // brillo del suelo
                Intro.Plane p = new Intro.Plane(gl, m, new Vec3(dx, gy + 0.6 - cp.y, dz), lh, new Vector3f(0, 1, 0));
                p.quad(0, 0, 2.6f, 0, 0, 1.0f, 0, 1, hot, 0.35f * fade * wave);
            }
        }
    }

    /** DPB mod 1.0.22: LLAMARADAS del anillo de Set of Fools: cada 2-4 s sale una del muro que cruza la isla en arco alto
     *  (40-55 bloques) girando sobre si misma y cae en el lado opuesto con un estallido de brasas. Solo visual.
     *  Ejecutor: cliente (ringTick). Forzar: aparecen solas con el anillo (/dpbvfx firering 0 64 0 72 14 b04cff 200). */
    private static void flareTick(Minecraft mc, FireRing fr) {
        if (--fr.nextFlare <= 0 && fr.flares.size() < 4) {
            fr.nextFlare = 40 + RND.nextInt(40);
            double a0 = RND.nextDouble() * Math.PI * 2, a1 = a0 + Math.PI + (RND.nextDouble() - 0.5) * 1.2;
            fr.flares.add(new double[]{a0, a1, 0, 46 + RND.nextInt(16), 40 + RND.nextDouble() * 15, RND.nextBoolean() ? 1 : -1});
        }
        for (Iterator<double[]> it = fr.flares.iterator(); it.hasNext(); ) {
            double[] f = it.next();
            f[2]++;
            if (f[2] == 1) { Vec3 s0 = flarePos(fr, f, 0); for (int i = 0; i < 10; i++) ember(s0.x + RND.nextGaussian(), s0.y, s0.z + RND.nextGaussian(), fr.color); }
            if (f[2] >= f[3]) {
                Vec3 e = flarePos(fr, f, 1);
                for (int i = 0; i < 24; i++) ember(e.x + RND.nextGaussian() * 1.5, e.y + RND.nextDouble(), e.z + RND.nextGaussian() * 1.5, fr.color);
                flash(e.x, e.y + 1, e.z, fr.color, 5f, 6);
                it.remove();
            } else if (RND.nextInt(2) == 0) {
                Vec3 h = flarePos(fr, f, f[2] / f[3]);
                ember(h.x + RND.nextGaussian() * 0.6, h.y + RND.nextGaussian() * 0.6, h.z + RND.nextGaussian() * 0.6, fr.color);
            }
        }
    }

    // DPB mod 1.0.34: PROTUBERANCIAS SOLARES en el borde de la llama morada de Set of Fools: bucles de plasma con los dos pies en el
    // muro (8-22 bloques de separacion), que crecen, se mantienen con plasma corriendo por ellos y se apagan; 1 de cada 3 entra en
    // erupcion (la cima se suelta y sube soltando brasas) / ejecutor: cliente (ringTick) / forzar: /dpbvfx firering 0 64 0 72 14 b04cff 200
    private static void promTick(FireRing fr) {
        if (--fr.nextProm <= 0 && fr.proms.size() < 7) {
            fr.nextProm = 18 + RND.nextInt(30);
            double span = (4 + RND.nextDouble() * 7) / Math.max(8, fr.r);
            fr.proms.add(new double[]{RND.nextDouble() * Math.PI * 2, span, 9 + RND.nextDouble() * 16, 0, 90 + RND.nextInt(80),
                    (RND.nextDouble() - 0.3) * 0.8, RND.nextInt(3) == 0 ? 1 : 0, RND.nextInt(100000)});
        }
        for (Iterator<double[]> it = fr.proms.iterator(); it.hasNext(); ) {
            double[] p = it.next();
            if (++p[3] >= p[4]) { it.remove(); continue; }
            double q = p[3] / p[4];
            if (p[6] == 1 && q > 0.55 && RND.nextInt(2) == 0) {
                Vec3 top = promPos(fr, p, 0.5, 0);
                ember(top.x + RND.nextGaussian(), top.y + RND.nextGaussian(), top.z + RND.nextGaussian(), fr.color);
            }
            if (RND.nextInt(4) == 0) {
                Vec3 f = promPos(fr, p, RND.nextBoolean() ? 0.02 : 0.98, 0);
                ember(f.x + RND.nextGaussian() * 0.5, f.y, f.z + RND.nextGaussian() * 0.5, fr.color);
            }
        }
    }

    /** DPB mod 1.0.34: punto s (0..1) del bucle p; off = separacion lateral del filamento. Ejecutor: promTick/promDraw. */
    private static Vec3 promPos(FireRing fr, double[] p, double s, double off) {
        double a = p[0] + (s * 2 - 1) * p[1];
        double q = p[3] / p[4], grow = sm((float) (q / 0.22)), sn = Math.sin(Math.PI * s);
        double h = p[2] * grow;
        if (p[6] == 1 && q > 0.55) h += p[2] * 2.2 * sm((float) ((q - 0.55) / 0.45)) * Math.pow(sn, 3);   // erupcion: la cima se va
        double rr = fr.r + p[5] * h * sn + off;
        int g = fr.ground[Math.floorMod((int) Math.round(a / (Math.PI * 2) * RING_SEGS), RING_SEGS)];
        double gy = g < fr.y - 40 ? fr.y : g;
        return new Vec3(fr.x + Math.cos(a) * rr, gy + h * Math.pow(sn, 0.85) + fr.h * 0.35 * sn, fr.z + Math.sin(a) * rr);
    }

    private static float sm(float x) { x = Mth.clamp(x, 0, 1); return x * x * (3 - 2 * x); }

    /** DPB mod 1.0.34: 5 filamentos trenzados (glow) por bucle, nucleo blanco y nudos de plasma que corren de un pie al otro. */
    private static void promDraw(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, FireRing fr, float t, float fade) {
        if (fr.proms.isEmpty()) return;
        Camera cam = Minecraft.getInstance().gameRenderer.getMainCamera();
        Vector3f left = cam.getLeftVector(), up = cam.getUpVector();
        VertexConsumer gl = bs.getBuffer(spriteType("glow", false, true));
        int hot = mix(fr.color, 0xFFFFFF, 0.55f), deep = mix(fr.color, 0x3A0070, 0.45f);
        final int SEG = 28;
        for (double[] p : fr.proms) {
            double age = p[3] + (t - (int) t), q = age / p[4];
            float a = fade * sm((float) (q / 0.12)) * (1 - sm((float) ((q - 0.75) / 0.25)));
            if (a <= 0.01f) continue;
            int seed = (int) p[7];
            for (int fi = 0; fi < 5; fi++) {
                double ph = fi * 1.26 + seed, tw = 0.25 + 0.15 * Math.sin(ph * 3.1);
                Vec3 prev = null;
                for (int i = 0; i <= SEG; i++) {
                    double sg = (double) i / SEG;
                    if (p[6] == 1 && q > 0.6 && Math.abs(sg - 0.5) < 0.12 * sm((float) ((q - 0.6) / 0.15))) { prev = null; continue; }   // se rompe en la cima
                    double off = Math.sin(sg * Math.PI * 4 + age * 0.15 + ph) * 0.9 * Math.sin(Math.PI * sg);
                    Vec3 c = promPos(fr, p, sg, off).add(0, Math.cos(sg * Math.PI * 4 + age * 0.15 + ph) * 0.5 * Math.sin(Math.PI * sg), 0).subtract(cp);
                    if (prev != null) {
                        int col = fi == 0 ? hot : fi % 2 == 0 ? fr.color : deep;
                        float w = (float) (fi == 0 ? 0.35 : 0.9 + tw);
                        Intro.ribbon(gl, m, prev, c, w * 2.4f, col, a * 0.22f);
                        Intro.ribbon(gl, m, prev, c, w, fi == 0 ? 0xFFFFFF : col, a * (fi == 0 ? 0.8f : 0.5f));
                    }
                    prev = c;
                }
            }
            for (int k = 0; k < 6; k++) {   // plasma que corre por el bucle
                double sg = (age * 0.012 + k / 6.0 + (seed % 7) * 0.1) % 1.0;
                Vec3 c = promPos(fr, p, sg, 0).subtract(cp);
                billboard(gl, m, c, left, up, 2.2f, 0, hot, a * 0.75f);
                billboard(gl, m, c, left, up, 0.8f, 0, 0xFFFFFF, a);
            }
            for (int e = 0; e < 2; e++) billboard(gl, m, promPos(fr, p, e, 0).subtract(cp), left, up, 6f, 0, fr.color, a * 0.45f);   // pies
        }
    }

    /** 1.0.22: punto del arco de la llamarada en s (0 = sale del muro, 1 = cae al otro lado). */
    private static Vec3 flarePos(FireRing fr, double[] f, double s) {
        double x0 = fr.x + Math.cos(f[0]) * fr.r, z0 = fr.z + Math.sin(f[0]) * fr.r;
        double x1 = fr.x + Math.cos(f[1]) * fr.r, z1 = fr.z + Math.sin(f[1]) * fr.r;
        int g0 = fr.ground[Math.floorMod((int) Math.round(f[0] / (Math.PI * 2) * RING_SEGS), RING_SEGS)];
        int g1 = fr.ground[Math.floorMod((int) Math.round(f[1] / (Math.PI * 2) * RING_SEGS), RING_SEGS)];
        double y0 = g0 < fr.y - 40 ? fr.y : g0, y1 = g1 < fr.y - 40 ? fr.y : g1;   // sin suelo (vacio): altura del centro
        return new Vec3(Mth.lerp(s, x0, x1), Mth.lerp(s, y0, y1) + 4 * f[4] * s * (1 - s), Mth.lerp(s, z0, z1));
    }

    // DPB mod 1.0.45: llamarada del anillo en 3D: tubo de fuego retorcido (Flame3D) de la cola a la cabeza a lo largo del arco,
    // que gira sobre si mismo, con brillo en la cabeza / ejecutor: cliente (ringDraw) / forzar: /dpbvfx firering 0 64 0 72 14 b04cff 200
    private static void flareDraw(MultiBufferSource.BufferSource bs, Matrix4f m, Vec3 cp, FireRing fr, float t, float fade) {
        if (fr.flares.isEmpty()) return;
        Camera cam = Minecraft.getInstance().gameRenderer.getMainCamera();
        Vector3f left = cam.getLeftVector(), up = cam.getUpVector();
        VertexConsumer gl = bs.getBuffer(spriteType("glow", false, true));
        for (double[] f : fr.flares) {
            double age = f[2] + (t - (int) t);
            float s1 = (float) Math.min(1, age / f[3]), s0 = Math.max(0, s1 - 0.28f), spin = (float) (f[5] * age * 0.5);
            if (s1 > s0 + 0.005f) {
                Flame3D.layers(gl, m, cp, k -> {
                    float s = s1 - (s1 - s0) * k;
                    return flarePos(fr, f, s).add(Mth.cos(spin + k * 6) * 0.8 * k, Mth.sin(spin + k * 6) * 0.8 * k, 0);
                }, k -> 2.2f * Flame3D.shape(k) * (1 + 0.2f * Mth.sin((float) age * 0.9f + k * 10)), fr.color, 0.95f * fade);
            }
            Vec3 a = flarePos(fr, f, s1);
            billboard(gl, m, a.subtract(cp), left, up, 7f, 0, mix(fr.color, 0xFFFFFF, 0.6f), 0.8f * fade);
        }
    }

    private static Vec3 pos(P q, float pt, Vec3 cp) {
        return new Vec3(q.x + q.vx * pt - cp.x, q.y + q.vy * pt - cp.y, q.z + q.vz * pt - cp.z);
    }

    static int mixColor(int a, int b, float t) { return mix(a, b, t); }

    private static int mix(int a, int b, float t) {
        int r = (int) Mth.lerp(t, (a >> 16) & 255, (b >> 16) & 255);
        int g = (int) Mth.lerp(t, (a >> 8) & 255, (b >> 8) & 255);
        int bl = (int) Mth.lerp(t, a & 255, b & 255);
        return (r << 16) | (g << 8) | bl;
    }

    private static void v(VertexConsumer vc, Matrix4f m, double x, double y, double z, float u, float vv, int c, float a) {
        vc.addVertex(m, (float) x, (float) y, (float) z).setUv(u, vv)
          .setColor((c >> 16) & 255, (c >> 8) & 255, c & 255, (int) (Mth.clamp(a, 0f, 1f) * 255)).setLight(FULL_LIGHT);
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
