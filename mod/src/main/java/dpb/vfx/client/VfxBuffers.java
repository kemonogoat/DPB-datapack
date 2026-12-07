package dpb.vfx.client;

import com.mojang.blaze3d.vertex.ByteBufferBuilder;
import com.mojang.blaze3d.vertex.VertexConsumer;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.client.renderer.RenderType;

import java.util.LinkedHashMap;

/**
 * DPB mod 1.0.2h: buffers propios de los efectos. Con Iris el buffer del juego (renderBuffers) lo agrupa Iris y lo dibuja
 * mas tarde, antes de que la shader pinte el cielo: los efectos solo se veian delante de bloques y nada en el aire.
 * Aqui cada tipo tiene su buffer y se dibuja en el mismo momento (flush al acabar cada etapa).
 */
final class VfxBuffers extends MultiBufferSource.BufferSource {
    private static final VfxBuffers INSTANCE = new VfxBuffers();

    private VfxBuffers() { super(new ByteBufferBuilder(1 << 16), new LinkedHashMap<>()); }

    static VfxBuffers get() { return INSTANCE; }

    /** 1.0.2h: dibuja todo lo pendiente (al final de cada render de efectos). */
    static void flush() { INSTANCE.endBatch(); }

    /** 1.0.2h: cada RenderType nuevo recibe su propio buffer fijo (se pueden mezclar tipos sin cortar lotes). */
    @Override
    public VertexConsumer getBuffer(RenderType t) {
        if (!fixedBuffers.containsKey(t)) fixedBuffers.put(t, new ByteBufferBuilder(Math.max(1 << 14, t.bufferSize())));
        return super.getBuffer(t);
    }
}
