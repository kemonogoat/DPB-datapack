package dpb.vfx.client;

import com.mojang.blaze3d.vertex.PoseStack;
import dpb.vfx.DebrisPayload;
import dpb.vfx.IsleFallPayload;
import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.LevelRenderer;
import net.minecraft.client.renderer.texture.OverlayTexture;
import net.minecraft.core.BlockPos;
import net.minecraft.util.Mth;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.client.event.ClientTickEvent;
import net.neoforged.neoforge.client.event.RenderLevelStageEvent;
import org.joml.Quaternionf;
import org.joml.Vector3f;

import java.util.ArrayList;
import java.util.List;

/**
 * DPB mod 1.0.27: pedazos del borde de la isla que caen en el Final Roar (IsleFallPayload, desde IslandBreak.edge). El pedazo se
 * inclina hacia fuera sobre su bisagra, se suelta, cae al vacio girando y se va partiendo: los bloques se separan poco a poco y
 * sueltan trozos y polvo. Todo se calcula con el tiempo en cada frame (movimiento suave). Solo visual.
 * Forzar: /dpbhook island edgefall
 */
public final class IsleFall {
    private static final float HINGE = 22, ALPHA = 0.0016f, G = 0.05f;
    private static final int LIFE = 170;

    private static final class Body {
        Vec3 pivot;
        Vector3f axis, out;
        BlockState[] st;
        float[] rel, drift;     // x, y, z por bloque
        float cx, cy, cz;       // centro del pedazo respecto a la bisagra
        int light, age;
    }

    private static final List<Body> ALL = new ArrayList<>();

    private IsleFall() {}

    public static void init() {
        ClientHub.tick(IsleFall::tick);
        ClientHub.render(IsleFall::render);
    }

    // DPB mod 1.0.27: nuevo pedazo que cae / ejecutor: cliente (paquete islefall) / forzar: /dpbhook island edgefall
    public static void add(IsleFallPayload p) {
        var mc = Minecraft.getInstance();
        if (mc.level == null || p.rel().length == 0) return;
        if (ALL.size() >= 4) ALL.remove(0);
        Body b = new Body();
        int n = p.rel().length;
        b.pivot = new Vec3(p.px(), p.py(), p.pz());
        b.out = new Vector3f(p.ox(), 0, p.oz()).normalize();
        b.axis = new Vector3f(b.out.z, 0, -b.out.x);   // up x out: el lado de arriba se va hacia fuera
        b.st = new BlockState[n]; b.rel = new float[n * 3]; b.drift = new float[n * 3];
        java.util.Random r = new java.util.Random(p.seed());
        int top = 0;
        for (int i = 0; i < n; i++) {
            int k = p.rel()[i];
            float x = ((k >> 16) & 255) - 128, y = ((k >> 8) & 255) - 128, z = (k & 255) - 128;
            b.st[i] = Block.stateById(p.state()[i]);
            b.rel[i * 3] = x; b.rel[i * 3 + 1] = y; b.rel[i * 3 + 2] = z;
            b.cx += x; b.cy += y; b.cz += z;
            top = Math.max(top, (int) y);
        }
        b.cx /= n; b.cy /= n; b.cz /= n;
        for (int i = 0; i < n; i++) {   // al partirse cada bloque se aleja del centro con algo de azar
            b.drift[i * 3] = (b.rel[i * 3] - b.cx) * 0.012f + (float) r.nextGaussian() * 0.02f;
            b.drift[i * 3 + 1] = (b.rel[i * 3 + 1] - b.cy) * 0.008f + (float) r.nextGaussian() * 0.02f;
            b.drift[i * 3 + 2] = (b.rel[i * 3 + 2] - b.cz) * 0.012f + (float) r.nextGaussian() * 0.02f;
        }
        b.light = LevelRenderer.getLightColor(mc.level, BlockPos.containing(b.pivot.x, b.pivot.y + top + 1, b.pivot.z));
        ALL.add(b);
        ClientVfx.shake(0.5f, 16);
    }

    /** Posicion de la bisagra y giro del pedazo en el tiempo t. */
    private static float angle(float t) {
        if (t < HINGE) return 0.5f * ALPHA * t * t;
        float w = ALPHA * HINGE, d = t - HINGE;
        return 0.5f * ALPHA * HINGE * HINGE + w * d + 0.00025f * d * d;
    }

    private static Vec3 offset(Body b, float t) {
        if (t < HINGE) return Vec3.ZERO;
        float d = t - HINGE;
        return new Vec3(b.out.x * 0.09 * d, -0.5 * G * d * d, b.out.z * 0.09 * d);
    }

    private static void tick(ClientTickEvent.Post e) {
        var mc = Minecraft.getInstance();
        if (mc.level == null) { ALL.clear(); return; }
        if (mc.isPaused()) return;
        var r = mc.level.random;
        for (Body b : ALL) {
            float t = b.age;
            if (t > HINGE - 6 && t < LIFE - 30 && b.age % 3 == 0) {   // se va desmoronando: trozos sueltos y polvo
                List<DebrisPayload.Piece> bits = new ArrayList<>();
                Quaternionf q = new Quaternionf().rotateAxis(angle(t), b.axis);
                Vec3 o = b.pivot.add(offset(b, t));
                for (int k = 0; k < 3; k++) {
                    int i = r.nextInt(b.st.length);
                    Vector3f v = q.transform(new Vector3f(b.rel[i * 3] + 0.5f, b.rel[i * 3 + 1] + 0.5f, b.rel[i * 3 + 2] + 0.5f));
                    Vec3 at = o.add(v.x, v.y, v.z);
                    bits.add(new DebrisPayload.Piece(at, new Vec3((r.nextDouble() - 0.5) * 0.3 + b.out.x * 0.1, r.nextDouble() * 0.2, (r.nextDouble() - 0.5) * 0.3 + b.out.z * 0.1),
                            b.st[i], 0.3f + r.nextFloat() * 0.45f, 60));
                    if (k == 0) {
                        ClientVfx.P s = ClientVfx.add(2, at.x, at.y, at.z, 0x6B6178, 2.2f + r.nextFloat() * 1.5f, 30 + r.nextInt(20));
                        s.vy = 0.04; s.drag = 0.9f;
                    }
                }
                Debris.add(new DebrisPayload(bits));
            }
            if (b.age == 2) {   // polvo a lo largo del corte al soltarse
                for (int k = 0; k < 14; k++) {
                    int i = r.nextInt(b.st.length);
                    ClientVfx.P s = ClientVfx.add(2, b.pivot.x + b.rel[i * 3], b.pivot.y + b.rel[i * 3 + 1] + 1, b.pivot.z + b.rel[i * 3 + 2], 0x7A7088, 3f + r.nextFloat() * 2, 40 + r.nextInt(20));
                    s.vy = 0.06; s.drag = 0.9f;
                }
            }
        }
        ALL.removeIf(b -> ++b.age > LIFE);
    }

    /** DPB mod 1.0.30: capa de energia del Final Roar sobre la cara de arriba de un bloque que cae (coords del bloque) / ejecutor: cliente (render) */
    private static void energy(com.mojang.blaze3d.vertex.VertexConsumer vc, org.joml.Matrix4f m, float t, float rx, float rz) {
        float flow = 0.5f + 0.5f * Mth.sin(rx * 0.5f + rz * 0.4f - t * 0.25f);
        int col = ClientVfx.roarCol(t * 0.012f + (rx + rz) * 0.05f);
        int a = (int) (255 * (0.35f + 0.45f * flow * flow) * Mth.clamp((LIFE - t) / 25f, 0, 1));
        float y = 1.02f;
        float[][] q = {{0, 0}, {1, 0}, {1, 1}, {0, 1}};
        for (float[] p : q)
            vc.addVertex(m, p[0], y, p[1]).setUv(0.5f, 0.5f).setColor((col >> 16) & 255, (col >> 8) & 255, col & 255, a).setLight(0xF000F0);
    }

    private static void render(RenderLevelStageEvent e) {
        if (e.getStage() != RenderLevelStageEvent.Stage.AFTER_ENTITIES || ALL.isEmpty()) return;
        var mc = Minecraft.getInstance();
        if (mc.level == null) return;
        float pt = e.getPartialTick().getGameTimeDeltaPartialTick(false);
        Vec3 c = e.getCamera().getPosition();
        PoseStack ps = e.getPoseStack();
        var buf = mc.renderBuffers().bufferSource();
        var br = mc.getBlockRenderer();
        // DPB mod 1.0.30: en el Final Roar la energia del suelo sigue en los pedazos que caen (cara de arriba de cada bloque)
        com.mojang.blaze3d.vertex.VertexConsumer glow = ClientVfx.roarCenter() != null ? buf.getBuffer(ClientVfx.spriteType("glow", ClientVfx.shaderPack(), true)) : null;
        for (Body b : ALL) {
            float t = b.age + pt, split = Math.max(0, t - HINGE - 6);
            float shrink = Mth.clamp((LIFE - t) / 25f, 0, 1);
            Vec3 o = b.pivot.add(offset(b, t));
            ps.pushPose();
            ps.translate(o.x - c.x, o.y - c.y, o.z - c.z);
            ps.mulPose(new Quaternionf().rotateAxis(angle(t), b.axis));
            for (int i = 0; i < b.st.length; i++) {
                if (b.st[i].isAir()) continue;
                ps.pushPose();
                ps.translate(b.rel[i * 3] + b.drift[i * 3] * split, b.rel[i * 3 + 1] + b.drift[i * 3 + 1] * split, b.rel[i * 3 + 2] + b.drift[i * 3 + 2] * split);
                if (shrink < 1) { ps.translate(0.5, 0.5, 0.5); ps.scale(shrink, shrink, shrink); ps.translate(-0.5, -0.5, -0.5); }
                br.renderSingleBlock(b.st[i], ps, buf, b.light, OverlayTexture.NO_OVERLAY);
                if (glow != null) energy(glow, ps.last().pose(), t, b.rel[i * 3], b.rel[i * 3 + 2]);
                ps.popPose();
            }
            ps.popPose();
        }
        buf.endBatch();
    }
}
