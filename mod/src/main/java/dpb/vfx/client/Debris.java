package dpb.vfx.client;

import com.mojang.blaze3d.vertex.PoseStack;
import com.mojang.math.Axis;
import dpb.vfx.DebrisPayload;
import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.LevelRenderer;
import net.minecraft.client.renderer.texture.OverlayTexture;
import net.minecraft.core.BlockPos;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.client.event.ClientTickEvent;
import net.neoforged.neoforge.client.event.RenderLevelStageEvent;
import net.neoforged.neoforge.common.NeoForge;

import java.util.ArrayList;
import java.util.List;

/**
 * DPB mod 1.0.18: trozos de bloque de verdad (con su textura) que saltan, giran, rebotan una vez y encogen al final: grietas del
 * Final Roar y torres que revientan al morir el dragon. Solo visual, con tope de piezas.
 */
public final class Debris {
    private static final int MAX = 900;

    private static final class P {
        Vec3 p, o, v;
        BlockState s;
        float size, ax, spin;
        int age, life;
        boolean hit;
    }

    private static final List<P> ALL = new ArrayList<>();

    private Debris() {}

    public static void init() {
        NeoForge.EVENT_BUS.addListener(Debris::tick);
        NeoForge.EVENT_BUS.addListener(Debris::render);
    }

    public static void add(DebrisPayload d) {
        var mc = Minecraft.getInstance();
        if (mc.level == null) return;
        for (var q : d.pieces()) {
            if (ALL.size() >= MAX) return;
            P p = new P();
            p.p = p.o = q.pos(); p.v = q.vel(); p.s = q.state(); p.size = q.size(); p.life = q.life();
            p.ax = mc.level.random.nextFloat() * 360; p.spin = (mc.level.random.nextFloat() - 0.5f) * 34;
            ALL.add(p);
        }
    }

    private static void tick(ClientTickEvent.Post e) {
        var mc = Minecraft.getInstance();
        if (mc.level == null) { ALL.clear(); return; }
        if (mc.isPaused()) return;
        ALL.removeIf(p -> {
            p.o = p.p;
            p.v = p.v.scale(0.985).add(0, -0.045, 0);
            Vec3 n = p.p.add(p.v);
            if (p.v.y < 0 && p.age > 4 && mc.level.getBlockState(BlockPos.containing(n)).isSolid()) {
                if (p.hit) { p.v = Vec3.ZERO; p.spin = 0; n = p.p; }
                else { p.hit = true; p.v = new Vec3(p.v.x * 0.5, -p.v.y * 0.3, p.v.z * 0.5); n = p.p; p.life = Math.min(p.life, p.age + 26); }
            }
            p.p = n;
            return ++p.age > p.life || n.y < -70;
        });
    }

    private static void render(RenderLevelStageEvent e) {
        if (e.getStage() != RenderLevelStageEvent.Stage.AFTER_ENTITIES || ALL.isEmpty()) return;
        var mc = Minecraft.getInstance();
        if (mc.level == null) return;
        float pt = e.getPartialTick().getGameTimeDeltaPartialTick(false);
        Vec3 c = e.getCamera().getPosition();
        PoseStack ps = e.getPoseStack();
        var buf = mc.renderBuffers().bufferSource();
        for (P p : ALL) {
            Vec3 at = p.o.lerp(p.p, pt);
            float t = p.age + pt, s = p.size * Math.min(1, (p.life + 1 - t) / 10f);
            if (s <= 0.01f) continue;
            ps.pushPose();
            ps.translate(at.x - c.x, at.y - c.y, at.z - c.z);
            ps.mulPose(Axis.YP.rotationDegrees(p.ax));
            ps.mulPose(Axis.XP.rotationDegrees(p.ax + p.spin * t));
            ps.scale(s, s, s);
            ps.translate(-0.5, -0.5, -0.5);
            mc.getBlockRenderer().renderSingleBlock(p.s, ps, buf, LevelRenderer.getLightColor(mc.level, BlockPos.containing(at.x, at.y + 0.6, at.z)), OverlayTexture.NO_OVERLAY);
            ps.popPose();
        }
        buf.endBatch();
    }
}
