package dpb.vfx.client;

import com.google.gson.JsonArray;
import com.google.gson.JsonElement;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import com.mojang.blaze3d.vertex.PoseStack;
import com.mojang.math.Axis;
import net.minecraft.client.Minecraft;
import net.minecraft.client.model.geom.ModelLayers;
import net.minecraft.client.model.geom.ModelPart;
import net.minecraft.client.model.geom.PartPose;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.client.renderer.RenderType;
import net.minecraft.client.renderer.entity.EnderDragonRenderer;
import net.minecraft.client.renderer.entity.EndCrystalRenderer;
import net.minecraft.client.renderer.texture.OverlayTexture;
import net.minecraft.core.Direction;
import net.minecraft.network.chat.Component;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.server.packs.resources.ResourceManagerReloadListener;
import net.minecraft.util.FastColor;
import net.minecraft.util.Mth;
import net.minecraft.world.entity.boss.enderdragon.EnderDragon;
import net.neoforged.bus.api.IEventBus;
import net.neoforged.neoforge.client.event.RegisterClientReloadListenersEvent;

import java.io.Reader;
import java.util.ArrayList;
import java.util.EnumSet;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * Modelos y texturas del dragon por fase, sin ETF/EMF (DPB 1.0). Lee lo que ya trae el resourcepack (carpeta optifine):
 * <ul>
 *   <li>"... Prison" (Chaos Prison): modelo dragon2.jem (Ender Dragon Reborn) con dragon2.png.</li>
 *   <li>"... Prime" / "... Roar": modelo vanilla con dragon3.png (Better Enderdragon).</li>
 * </ul>
 * El .jem se convierte a ModelPart con las reglas de OptiFine: cada parte raiz cuelga del pivote de la parte vanilla que
 * sustituye (asi la animacion vanilla la mueve), translate y cajas con los ejes de invertAxis invertidos, hijos relativos.
 */
public final class DragonSkins {
    public enum Skin { VANILLA, PRISON, PRIME }

    private static final String DIR = "optifine/random/entity/enderdragon/";
    private static final Look PRISON = new Look(DIR + "dragon2.png", DIR + "dragon_eyes2.png", DIR + "dragon_exploding2.png");
    private static final Look PRIME = new Look(DIR + "dragon3.png", DIR + "dragon_eyes3.png", "textures/entity/enderdragon/dragon_exploding.png");
    private static final Look PLAIN = new Look("textures/entity/enderdragon/dragon.png", "textures/entity/enderdragon/dragon_eyes.png", "textures/entity/enderdragon/dragon_exploding.png");
    private static final ResourceLocation JEM = ResourceLocation.withDefaultNamespace("optifine/cem/dragon2.jem");

    /** Nombre de parte de OptiFine -> parte del modelo vanilla. */
    private static final Map<String, String> PARTS = Map.ofEntries(
            Map.entry("head", "head"), Map.entry("jaw", "jaw"), Map.entry("spine", "neck"), Map.entry("body", "body"),
            Map.entry("left_wing", "left_wing"), Map.entry("left_wing_tip", "left_wing_tip"),
            Map.entry("right_wing", "right_wing"), Map.entry("right_wing_tip", "right_wing_tip"),
            Map.entry("front_left_leg", "left_front_leg"), Map.entry("front_left_shin", "left_front_leg_tip"), Map.entry("front_left_foot", "left_front_foot"),
            Map.entry("front_right_leg", "right_front_leg"), Map.entry("front_right_shin", "right_front_leg_tip"), Map.entry("front_right_foot", "right_front_foot"),
            Map.entry("back_left_leg", "left_hind_leg"), Map.entry("back_left_shin", "left_hind_leg_tip"), Map.entry("back_left_foot", "left_hind_foot"),
            Map.entry("back_right_leg", "right_hind_leg"), Map.entry("back_right_shin", "right_hind_leg_tip"), Map.entry("back_right_foot", "right_hind_foot"));

    private record Look(RenderType solid, RenderType decal, RenderType eyes, ResourceLocation exploding) {
        Look(String tex, String eyes, String exploding) {
            this(RenderType.entityCutoutNoCull(rl(tex)), RenderType.entityDecal(rl(tex)), RenderType.eyes(rl(eyes)), rl(exploding));
        }
    }

    /** Modelo de Chaos Prison ya montado; null hasta que se pide, se rehace al recargar recursos. */
    private static Prison prison;
    private static boolean prisonFailed;

    private DragonSkins() {}

    private static ResourceLocation rl(String p) {
        return ResourceLocation.withDefaultNamespace(p);
    }

    public static void init(IEventBus modBus) {
        modBus.addListener((RegisterClientReloadListenersEvent e) -> e.registerReloadListener((ResourceManagerReloadListener) rm -> {
            prison = null;
            prisonFailed = false;
            prime = null;
        }));
    }

    public static Skin skin(EnderDragon d) {
        Component n = d.getCustomName();
        if (n == null) return Skin.VANILLA;
        String s = n.getString();
        if (s.endsWith("Prison")) return Skin.PRISON;
        if (s.endsWith("Prime") || s.endsWith("Roar")) return Skin.PRIME;
        return Skin.VANILLA;
    }

    /** Sustituye EnderDragonRenderer.render (todas las fases: las alas siempre con volumen); false = que dibuje el vanilla. */
    public static boolean render(EnderDragon d, EnderDragonRenderer.DragonModel vanilla, float pt, PoseStack ps, MultiBufferSource buf, int light) {
        // 1.0.2d: el render vanilla del dragon ignora Invisible: el escondido de Set of Fools se veia quieto en el cielo
        if (d.isInvisible()) return true;
        Skin skin = skin(d);
        EnderDragonRenderer.DragonModel model = primeModel(vanilla);
        Look look = skin == Skin.VANILLA ? PLAIN : PRIME;
        Prison pr = null;
        if (skin == Skin.PRISON) {
            pr = prison();
            if (pr == null) return false;
            model = pr.model;
            look = PRISON;
        }
        ps.pushPose();
        float yaw = (float) d.getLatencyPos(7, pt)[0];
        float pitch = (float) (d.getLatencyPos(5, pt)[1] - d.getLatencyPos(10, pt)[1]);
        ps.mulPose(Axis.YP.rotationDegrees(-yaw));
        ps.mulPose(Axis.XP.rotationDegrees(pitch * 10.0F));
        ps.translate(0.0F, 0.0F, 1.0F);
        ps.scale(-1.0F, -1.0F, 1.0F);
        ps.translate(0.0F, -1.501F, 0.0F);
        boolean hurt = d.hurtTime > 0;
        model.prepareMobModel(d, 0.0F, 0.0F, pt);
        if (pr != null) pr.animate(d, pt);
        if (d.dragonDeathTime > 0) {
            float f = d.dragonDeathTime / 200.0F;
            model.renderToBuffer(ps, buf.getBuffer(RenderType.dragonExplosionAlpha(look.exploding)), light, OverlayTexture.NO_OVERLAY, FastColor.ARGB32.color(Mth.floor(f * 255.0F), -1));
            model.renderToBuffer(ps, buf.getBuffer(look.decal), light, OverlayTexture.pack(0.0F, hurt));
        } else {
            model.renderToBuffer(ps, buf.getBuffer(look.solid), light, OverlayTexture.pack(0.0F, hurt));
        }
        model.renderToBuffer(ps, buf.getBuffer(look.eyes), light, OverlayTexture.NO_OVERLAY);
        ps.popPose();
        if (d.dragonDeathTime > 0 && CpDeath.active(d)) {   // DPB mod 1.0.44: rayos vanilla en la muerte de Chaos Prison (CpDeath)
            float f = (d.dragonDeathTime + pt) / 200.0F;
            ps.pushPose();
            ps.translate(0.0F, -1.0F, -2.0F);
            dpb.mixin.client.DragonRaysAccess.dpb$rays(ps, f, buf.getBuffer(RenderType.dragonRays()));
            dpb.mixin.client.DragonRaysAccess.dpb$rays(ps, f, buf.getBuffer(RenderType.dragonRaysDepth()));
            ps.popPose();
        }
        if (d.nearestCrystal != null) {
            ps.pushPose();
            float x = (float) (d.nearestCrystal.getX() - Mth.lerp(pt, d.xo, d.getX()));
            float y = (float) (d.nearestCrystal.getY() - Mth.lerp(pt, d.yo, d.getY()));
            float z = (float) (d.nearestCrystal.getZ() - Mth.lerp(pt, d.zo, d.getZ()));
            EnderDragonRenderer.renderCrystalBeams(x, y + EndCrystalRenderer.getY(d.nearestCrystal, pt), z, pt, d.tickCount, ps, buf, light);
            ps.popPose();
        }
        return true;
    }

    // ============================================================================================ Prime: alas con volumen

    private static EnderDragonRenderer.DragonModel prime;

    /** Modelo vanilla con las membranas de las alas de 1 pixel de grosor (en vanilla son planos sin grosor). */
    private static EnderDragonRenderer.DragonModel primeModel(EnderDragonRenderer.DragonModel fallback) {
        if (prime != null) return prime;
        try {
            ModelPart v = Minecraft.getInstance().getEntityModels().bakeLayer(ModelLayers.ENDER_DRAGON);
            Map<String, ModelPart> kids = new LinkedHashMap<>();
            for (String n : new String[]{"head", "neck", "body", "left_front_leg", "left_hind_leg", "right_front_leg", "right_hind_leg"}) kids.put(n, v.getChild(n));
            kids.put("left_wing", wing(v.getChild("left_wing"), true, false));
            kids.put("right_wing", wing(v.getChild("right_wing"), false, false));
            prime = new EnderDragonRenderer.DragonModel(new ModelPart(List.of(), kids));
        } catch (Exception ex) {
            return fallback;
        }
        return prime;
    }

    /** Ala vanilla (hueso + membrana) con la membrana gruesa; la punta igual, como hija. */
    private static ModelPart wing(ModelPart vanilla, boolean left, boolean tip) {
        float x0 = left ? 0 : -56, bone = tip ? 2 : 4;
        int boneV = tip ? 136 : 88, skinV = tip ? 144 : 88;
        var all = EnumSet.allOf(Direction.class);
        List<ModelPart.Cube> cubes = List.of(
                new ModelPart.Cube(112, boneV, x0, -bone, -bone, 56, bone * 2, bone * 2, 0, 0, 0, left, 256, 256, all),
                new ModelPart.Cube(-56, skinV, x0, -0.5f, 2, 56, 1, 56, 0, 0, 0, left, 256, 256, all));
        Map<String, ModelPart> kids = new LinkedHashMap<>();
        if (!tip) {
            String n = left ? "left_wing_tip" : "right_wing_tip";
            kids.put(n, wing(vanilla.getChild(n), left, true));
        }
        ModelPart p = new ModelPart(cubes, kids);
        p.setInitialPose(vanilla.getInitialPose());
        p.resetPose();
        return p;
    }

    // ============================================================================================ modelo .jem

    private static Prison prison() {
        if (prison != null || prisonFailed) return prison;
        try (Reader r = Minecraft.getInstance().getResourceManager().openAsReader(JEM)) {
            prison = new Prison(JsonParser.parseReader(r).getAsJsonObject());
        } catch (Exception ex) {
            prisonFailed = true;   // sin el resourcepack: dragon vanilla
        }
        return prison;
    }

    /** Modelo de Chaos Prison: arbol vanilla (sin cubos) con las partes del .jem colgadas, y sus animaciones. */
    private static final class Prison {
        final EnderDragonRenderer.DragonModel model;
        final Map<String, ModelPart> ids = new HashMap<>();
        private final float texW, texH;

        Prison(JsonObject jem) {
            JsonArray ts = jem.getAsJsonArray("textureSize");
            texW = ts.get(0).getAsFloat();
            texH = ts.get(1).getAsFloat();
            Map<String, JsonObject> byPart = new HashMap<>();
            for (JsonElement e : jem.getAsJsonArray("models")) {
                JsonObject m = e.getAsJsonObject();
                byPart.put(PARTS.getOrDefault(m.get("part").getAsString(), m.get("part").getAsString()), m);
            }
            ModelPart vanilla = Minecraft.getInstance().getEntityModels().bakeLayer(ModelLayers.ENDER_DRAGON);
            model = new EnderDragonRenderer.DragonModel(rebuild(vanilla, byPart));
        }

        /** Copia la jerarquia vanilla (poses incluidas) sin sus cubos y cuelga de cada parte su modelo del .jem. */
        private ModelPart rebuild(ModelPart v, Map<String, JsonObject> byPart) {
            Map<String, ModelPart> kids = new LinkedHashMap<>();
            for (String name : PARTS.values()) {
                if (!v.hasChild(name)) continue;
                ModelPart child = rebuild(v.getChild(name), byPart);
                JsonObject jm = byPart.get(name);
                if (jm != null) {
                    ModelPart holder = jem(jm);
                    // la parte raiz del .jem sustituye a la vanilla: sus rotaciones (body.rx, etc.) van a la parte vanilla
                    child = withExtra(child, "dpb_jem", holder);
                    String id = jm.has("id") ? jm.get("id").getAsString() : jm.get("part").getAsString();
                    ids.put(id, child);
                }
                kids.put(name, child);
            }
            ModelPart out = new ModelPart(List.of(), kids);
            out.setInitialPose(v.getInitialPose());
            out.resetPose();
            return out;
        }

        private static ModelPart withExtra(ModelPart p, String key, ModelPart extra) {
            Map<String, ModelPart> kids = new LinkedHashMap<>();
            for (String name : PARTS.values()) if (p.hasChild(name)) kids.put(name, p.getChild(name));
            kids.put(key, extra);
            ModelPart out = new ModelPart(List.of(), kids);
            out.setInitialPose(p.getInitialPose());
            out.resetPose();
            return out;
        }

        /** Un modelo del .jem (y sus submodelos) con las reglas de OptiFine. */
        private ModelPart jem(JsonObject m) {
            String inv = m.has("invertAxis") ? m.get("invertAxis").getAsString() : "";
            boolean ix = inv.contains("x"), iy = inv.contains("y"), iz = inv.contains("z");
            boolean mirror = m.has("mirrorTexture") && m.get("mirrorTexture").getAsString().contains("u");
            float[] t = floats(m, "translate", 3);
            float[] r = floats(m, "rotate", 3);
            List<ModelPart.Cube> cubes = new ArrayList<>();
            if (m.has("boxes")) for (JsonElement be : m.getAsJsonArray("boxes")) {
                JsonObject b = be.getAsJsonObject();
                float[] c = floats(b, "coordinates", 6);
                float[] uv = floats(b, "textureOffset", 2);
                float g = b.has("sizeAdd") ? b.get("sizeAdd").getAsFloat() : 0f;
                float x = ix ? -c[0] - c[3] : c[0], y = iy ? -c[1] - c[4] : c[1], z = iz ? -c[2] - c[5] : c[2];
                // membranas planas (alas): 1 pixel de grosor para que tengan volumen
                float w = c[3], hh = c[4], dd = c[5];
                if (w == 0) { w = 1; x -= 0.5f; }
                if (hh == 0) { hh = 1; y -= 0.5f; }
                if (dd == 0) { dd = 1; z -= 0.5f; }
                cubes.add(new ModelPart.Cube((int) uv[0], (int) uv[1], x, y, z, w, hh, dd, g, g, g, mirror, texW, texH, EnumSet.allOf(Direction.class)));
            }
            Map<String, ModelPart> kids = new LinkedHashMap<>();
            int n = 0;
            if (m.has("submodels")) for (JsonElement se : m.getAsJsonArray("submodels")) {
                JsonObject s = se.getAsJsonObject();
                ModelPart sp = jem(s);
                kids.put(s.has("id") ? s.get("id").getAsString() : "sub" + n++, sp);
                if (s.has("id")) ids.put(s.get("id").getAsString(), sp);
            }
            ModelPart p = new ModelPart(cubes, kids);
            p.setInitialPose(PartPose.offsetAndRotation(ix ? -t[0] : t[0], iy ? -t[1] : t[1], iz ? -t[2] : t[2],
                    -r[0] * Mth.DEG_TO_RAD, -r[1] * Mth.DEG_TO_RAD, r[2] * Mth.DEG_TO_RAD));
            p.resetPose();
            return p;
        }

        private static float[] floats(JsonObject o, String key, int n) {
            float[] f = new float[n];
            if (o.has(key)) {
                JsonArray a = o.getAsJsonArray(key);
                for (int i = 0; i < n && i < a.size(); i++) f[i] = a.get(i).getAsFloat();
            }
            return f;
        }

        private void set(String id, float rx, float ry, float rz, boolean x, boolean y, boolean z) {
            ModelPart p = ids.get(id);
            if (p == null) return;
            if (x) p.xRot = rx;
            if (y) p.yRot = ry;
            if (z) p.zRot = rz;
        }

        private float get(String id, char axis) {
            ModelPart p = ids.get(id);
            if (p == null) return 0f;
            return axis == 'x' ? p.xRot : axis == 'y' ? p.yRot : p.zRot;
        }

        /** Las animaciones del .jem (body: respiracion, patas, cola y cuello siguen al spine; puntas de ala). */
        void animate(EnderDragon d, float pt) {
            float age = d.tickCount + pt;
            // "spine" del .jem: curva del cuello respecto al cuerpo. Se calcula del historial de giro y altura del dragon
            // (no de la parte vanilla, que acaba cada fotograma con el ultimo tramo de la cola, girado 180 grados).
            double[] h0 = d.getLatencyPos(0, pt), h6 = d.getLatencyPos(6, pt);
            float spy = Mth.clamp(Mth.wrapDegrees((float) (h0[0] - h6[0])) * Mth.DEG_TO_RAD * 1.5f, -0.7f, 0.7f);
            float spx = Mth.clamp((float) (h0[1] - h6[1]) * 0.08f, -0.45f, 0.45f);
            float jaw = get("jaw", 'x'), tip = get("left_wing_tip", 'z');
            float r6 = 6 * Mth.DEG_TO_RAD, r60 = 60 * Mth.DEG_TO_RAD, r5 = 5 * Mth.DEG_TO_RAD, r90 = 90 * Mth.DEG_TO_RAD;
            set("body", 0.05f * Mth.cos(age / 10), 0, 0, true, false, false);
            set("head_group", r6 + 0.08f * Mth.cos(age / 9 + 1), 0, 0, true, false, false);
            set("jaw_group", jaw, 0, 0, true, false, false);
            for (String s : new String[]{"left", "right"}) {
                set("upperleg_" + s, r60 + 0.2f * Mth.cos(age / 7), 0, 0, true, false, false);
                set("lowerleg_" + s, r5 + 0.08f * Mth.cos(age / 7 + 0.2f), 0, 0, true, false, false);
                set("foot_" + s, r90 + 0.09f * Mth.cos(age / 7 + 0.4f), 0, 0, true, false, false);
            }
            set("tail1", -spx * 0.8f, -spy * 0.4f, 0, true, true, false);
            set("tail2", -spx * 0.6f, -spy * 0.6f, 0, true, true, false);
            set("tail3", -spx * 0.8f, -spy * 0.8f, 0, true, true, false);
            set("neck1", 0, spy * 0.6f, 0, false, true, false);
            set("neck2", 0, spy * 0.8f, 0, false, true, false);
            set("left_wing_tip2", 0, 0, tip * 0.6f, false, false, true);
            set("right_wing_tip2", 0, 0, tip * 0.6f, false, false, true);
        }
    }
}
