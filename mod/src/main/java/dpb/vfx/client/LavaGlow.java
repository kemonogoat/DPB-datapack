package dpb.vfx.client;

import com.mojang.blaze3d.vertex.VertexConsumer;
import dpb.block.DpbBlocks;
import net.minecraft.client.Minecraft;
import net.minecraft.core.BlockPos;
import net.minecraft.util.Mth;
import net.minecraft.world.level.Level;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.level.chunk.LevelChunk;
import net.minecraft.world.level.chunk.LevelChunkSection;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.client.event.ClientTickEvent;
import net.neoforged.neoforge.client.event.RenderLevelStageEvent;
import net.neoforged.neoforge.common.NeoForge;
import org.joml.Matrix4f;

import java.util.ArrayList;
import java.util.List;

/**
 * DPB mod 1.0.2h: BORDE LUMINOSO de la lava morada: donde la superficie de lava toca tierra se dibuja una franja de luz
 * sobre la lava y un velo que sube un poco (como en la referencia del usuario). Cada segundo busca la lava cercana
 * (secciones de chunk que la tienen, 3 chunks alrededor) y guarda los bordes; el dibujo es ligero.
 */
public final class LavaGlow {
    /** bordes: x0, z0, x1, z1, y (superficie), dx, dz (hacia dentro de la lava) */
    private static final List<float[]> EDGES = new ArrayList<>();
    private static final int R = 3;
    private static int clock;

    private LavaGlow() {}

    public static void init() {
        NeoForge.EVENT_BUS.addListener(LavaGlow::onTick);
        NeoForge.EVENT_BUS.addListener((RenderLevelStageEvent e) -> { onRender(e); VfxBuffers.flush(); });
    }

    private static boolean lava(Level l, BlockPos p) { return l.getBlockState(p).is(DpbBlocks.DRAGON_BLOOD.get()); }

    /** 1.0.2i: el brillo solo va donde la lava toca un bloque solido de verdad (no en caidas al aire). */
    private static boolean wall(Level l, BlockPos p) {
        var st = l.getBlockState(p);
        return !st.isAir() && !st.is(DpbBlocks.DRAGON_BLOOD.get()) && st.isCollisionShapeFullBlock(l, p);
    }

    /** 1.0.2h: cada 20 ticks recoge los bordes de la lava morada cerca del jugador (solo en el End). */
    private static void onTick(ClientTickEvent.Post e) {
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null || mc.player == null || mc.level.dimension() != Level.END) { EDGES.clear(); return; }
        if (++clock % 20 != 0) return;
        EDGES.clear();
        Block lb = DpbBlocks.DRAGON_BLOOD.get();
        int pcx = mc.player.chunkPosition().x, pcz = mc.player.chunkPosition().z;
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos(), q = new BlockPos.MutableBlockPos();
        for (int cx = pcx - R; cx <= pcx + R; cx++) for (int cz = pcz - R; cz <= pcz + R; cz++) {
            LevelChunk ch = mc.level.getChunkSource().getChunk(cx, cz, false);
            if (ch == null) continue;
            LevelChunkSection[] secs = ch.getSections();
            for (int si = 0; si < secs.length; si++) {
                LevelChunkSection sec = secs[si];
                if (sec == null || sec.hasOnlyAir() || !sec.maybeHas(st -> st.is(lb))) continue;
                int by = mc.level.getSectionYFromSectionIndex(si) << 4;
                for (int y = 0; y < 16; y++) for (int z = 0; z < 16; z++) for (int x = 0; x < 16; x++) {
                    if (!sec.getBlockState(x, y, z).is(lb)) continue;
                    int wx = (cx << 4) + x, wy = by + y, wz = (cz << 4) + z;
                    if (lava(mc.level, q.set(wx, wy + 1, wz))) continue;   // solo la superficie
                    float sy = wy + sec.getBlockState(x, y, z).getFluidState().getOwnHeight() - 0.008f;   // 1.0.15: a la altura real de la corriente
                    if (wall(mc.level, p.set(wx - 1, wy, wz))) EDGES.add(new float[]{wx, wz, wx, wz + 1, sy, 1, 0});
                    if (wall(mc.level, p.set(wx + 1, wy, wz))) EDGES.add(new float[]{wx + 1, wz, wx + 1, wz + 1, sy, -1, 0});
                    if (wall(mc.level, p.set(wx, wy, wz - 1))) EDGES.add(new float[]{wx, wz, wx + 1, wz, sy, 0, 1});
                    if (wall(mc.level, p.set(wx, wy, wz + 1))) EDGES.add(new float[]{wx, wz + 1, wx + 1, wz + 1, sy, 0, -1});
                    if (EDGES.size() > 6000) return;
                }
            }
        }
    }

    /** 1.0.2h: franja de luz sobre la lava pegada al borde (0,45 de ancho) + velo vertical de 0,7 que se desvanece hacia arriba. */
    private static void onRender(RenderLevelStageEvent e) {
        if (EDGES.isEmpty() || e.getStage() != RenderLevelStageEvent.Stage.AFTER_PARTICLES) return;
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) return;
        Vec3 cp = e.getCamera().getPosition();
        Matrix4f m = e.getPoseStack().last().pose();
        float now = mc.level.getGameTime() + e.getPartialTick().getGameTimeDeltaPartialTick(false);
        VertexConsumer vc = VfxBuffers.get().getBuffer(ClientVfx.spriteType("glow", false, true));
        for (float[] ed : EDGES) {
            double mx = (ed[0] + ed[2]) * 0.5 - cp.x, mz = (ed[1] + ed[3]) * 0.5 - cp.z;
            if (mx * mx + mz * mz > 64 * 64) continue;
            float pulse = 0.75f + 0.25f * Mth.sin(now * 0.12f + (ed[0] + ed[1]) * 0.7f);
            float x0 = (float) (ed[0] - cp.x), z0 = (float) (ed[1] - cp.z), x1 = (float) (ed[2] - cp.x), z1 = (float) (ed[3] - cp.z);
            float y = (float) (ed[4] - cp.y) + 0.01f, w = 0.45f, ix = ed[5] * w, iz = ed[6] * w;
            int a = (int) (200 * pulse), a2 = (int) (110 * pulse);
            // franja sobre la lava: brillante en el borde (centro de la textura), se apaga hacia dentro
            vtx(vc, m, x0, y, z0, 0.5f, 0.5f, 0xF0B0FF, a);
            vtx(vc, m, x1, y, z1, 0.5f, 0.5f, 0xF0B0FF, a);
            vtx(vc, m, x1 + ix, y, z1 + iz, 0.5f, 0.02f, 0xC050FF, 0);
            vtx(vc, m, x0 + ix, y, z0 + iz, 0.5f, 0.02f, 0xC050FF, 0);
            // velo que sube
            vtx(vc, m, x0, y, z0, 0.5f, 0.5f, 0xD070FF, a2);
            vtx(vc, m, x1, y, z1, 0.5f, 0.5f, 0xD070FF, a2);
            vtx(vc, m, x1, y + 0.7f, z1, 0.5f, 0.02f, 0x9A3CFF, 0);
            vtx(vc, m, x0, y + 0.7f, z0, 0.5f, 0.02f, 0x9A3CFF, 0);
        }
    }

    private static void vtx(VertexConsumer vc, Matrix4f m, float x, float y, float z, float u, float v, int c, int a) {
        vc.addVertex(m, x, y, z).setUv(u, v).setColor((c >> 16) & 255, (c >> 8) & 255, c & 255, a).setLight(ClientVfx.FULL_LIGHT);
    }
}
