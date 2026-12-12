package dpb.vfx.client;

import com.mojang.blaze3d.systems.RenderSystem;
import com.mojang.blaze3d.vertex.VertexSorting;
import dpb.core.Dpb;
import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.PostChain;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.client.event.RenderLevelStageEvent;
import org.joml.Matrix4f;
import org.joml.Vector3f;
import org.joml.Vector4f;

/**
 * DPB mod 1.0.29: distorsion de pantalla (lente gravitatoria y onda de choque) con un postproceso propio
 * (assets/dpb_ai/shaders/post/dpb_lens.json). Solo sin pack de shaders: con Iris + pack se salta (Iris cambia el pipeline) y
 * queda la version de geometria que dibuja quien la pide (DeathCine). Cada frame hay que pedirla con set(); si no, se apaga.
 * Si el shader falla al cargar se desactiva para toda la partida y no pasa nada mas.
 * Ejecutor: cliente (DeathCine, agujero negro y explosion final). Forzar: matar al dragon.
 */
final class Lens {
    private Lens() {}

    private static final ResourceLocation POST = ResourceLocation.fromNamespaceAndPath(Dpb.VFX_NAMESPACE, "shaders/post/dpb_lens.json");
    private static PostChain chain;
    private static boolean broken;
    private static int w, h, ttl;
    private static Vec3 at;
    private static float radius, strength, swirl, waveR, waveA;

    // DPB mod 1.0.29: se apunta al repartidor del cliente / ejecutor: cliente (Intro.init) / forzar: -
    static void init() { ClientHub.render(Lens::onRender); }

    /**
     * DPB mod 1.0.29: pide la lente este frame: centro en el mundo, radio del horizonte (bloques), fuerza 0..1, remolino, y una onda
     * de radio waveR (bloques) con fuerza waveA / ejecutor: cliente (DeathCine.onRender) / forzar: matar al dragon
     */
    static void set(Vec3 c, float r, float s, float sw, float wr, float wa) {
        at = c; radius = r; strength = s; swirl = sw; waveR = wr; waveA = wa; ttl = 1;
    }

    private static void onRender(RenderLevelStageEvent e) {
        if (e.getStage() != RenderLevelStageEvent.Stage.AFTER_LEVEL || ttl <= 0) return;
        ttl--;
        if (broken || at == null || ClientVfx.shaderPack() || (strength <= 0.001f && Math.abs(waveA) <= 0.001f)) return;
        Minecraft mc = Minecraft.getInstance();
        // centro y radio en pantalla
        Matrix4f pose = e.getModelViewMatrix(), proj = e.getProjectionMatrix();   // en AFTER_LEVEL no hay PoseStack
        Vec3 cp = e.getCamera().getPosition();
        Vector4f c = clip(pose, proj, at.subtract(cp));
        if (c.w <= 0.05f) return;   // detras de la camara
        Vector3f lf = e.getCamera().getLeftVector();
        Vector4f s = clip(pose, proj, at.subtract(cp).add(lf.x() * radius, lf.y() * radius, lf.z() * radius));
        Vector4f sw = clip(pose, proj, at.subtract(cp).add(lf.x() * waveR, lf.y() * waveR, lf.z() * waveR));
        float cx = c.x / c.w * 0.5f + 0.5f, cy = c.y / c.w * 0.5f + 0.5f;
        float aspect = mc.getWindow().getWidth() / (float) Math.max(1, mc.getWindow().getHeight());
        float rs = screenDist(c, s, aspect), rw = sw.w > 0.05f ? screenDist(c, sw, aspect) : 0;
        try {
            if (chain == null) chain = new PostChain(mc.getTextureManager(), mc.getResourceManager(), mc.getMainRenderTarget(), POST);
            if (w != mc.getWindow().getWidth() || h != mc.getWindow().getHeight()) {
                w = mc.getWindow().getWidth(); h = mc.getWindow().getHeight();
                chain.resize(w, h);
            }
            chain.setUniform("CenterX", cx);
            chain.setUniform("CenterY", cy);
            chain.setUniform("Radius", Math.min(rs, 2f));
            chain.setUniform("Strength", Math.min(1f, strength));
            chain.setUniform("Swirl", swirl);
            chain.setUniform("WaveR", rw);
            chain.setUniform("WaveA", waveA);
            chain.setUniform("Aspect", aspect);
            Matrix4f saved = new Matrix4f(RenderSystem.getProjectionMatrix());
            VertexSorting sorting = RenderSystem.getVertexSorting();
            RenderSystem.disableBlend();
            RenderSystem.disableDepthTest();
            chain.process(e.getPartialTick().getGameTimeDeltaPartialTick(false));
            mc.getMainRenderTarget().bindWrite(false);
            RenderSystem.setProjectionMatrix(saved, sorting);
            RenderSystem.enableDepthTest();
        } catch (Throwable t) {
            broken = true;
            Dpb.LOG.warn("[DPB] lente de la muerte desactivada: {}", t.toString());
            if (chain != null) { try { chain.close(); } catch (Throwable ignored) { } chain = null; }
            mc.getMainRenderTarget().bindWrite(false);
        }
    }

    private static Vector4f clip(Matrix4f pose, Matrix4f proj, Vec3 rel) {
        Vector4f v = new Vector4f((float) rel.x, (float) rel.y, (float) rel.z, 1f);
        pose.transform(v);
        proj.transform(v);
        return v;
    }

    /** Distancia en pantalla (en alto de pantalla, con el ancho corregido) entre dos puntos en clip. */
    private static float screenDist(Vector4f a, Vector4f b, float aspect) {
        float ax = a.x / a.w * 0.5f, ay = a.y / a.w * 0.5f, bx = b.x / b.w * 0.5f, by = b.y / b.w * 0.5f;
        float dx = (bx - ax) * aspect, dy = by - ay;
        return (float) Math.sqrt(dx * dx + dy * dy);
    }
}
