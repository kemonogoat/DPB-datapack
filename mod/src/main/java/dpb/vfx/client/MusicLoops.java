package dpb.vfx.client;

import net.minecraft.client.Minecraft;
import net.minecraft.client.resources.sounds.AbstractTickableSoundInstance;
import net.minecraft.client.resources.sounds.SoundInstance;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.sounds.SoundEvent;
import net.minecraft.sounds.SoundSource;

import java.util.HashMap;
import java.util.Map;
import java.util.Set;

/**
 * Temas en bucle (DPB 1.0). El datapack relanzaba cada tema con playsound al pasar su duracion; si el stream tardaba en
 * abrirse, el bucle quedaba con un hueco o empezaba tarde. Ahora el primer playsound abre el tema como bucle del motor
 * de sonido (sin cortes) y los relanzamientos mientras sigue sonando se ignoran. stopsound lo para como siempre;
 * /dpbvfx musicfade lo apaga poco a poco.
 */
public final class MusicLoops {
    private static final Set<String> LOOPS = Set.of(
            "music.trial_fase", "music.chaos_prison", "music.cp_break", "music.cb_theme", "music.p1_pre",
            "music.sof_r13", "music.sof_r45", "music.sof_brk", "music.sof_r67");
    private static final Map<ResourceLocation, Loop> PLAYING = new HashMap<>();

    private MusicLoops() {}

    /** Bucle continuo sin atenuacion; con fade baja el volumen hasta pararse. */
    private static final class Loop extends AbstractTickableSoundInstance {
        private final float base;
        private int fade, fadeLeft;

        Loop(ResourceLocation id, SoundSource src, float vol, float pitch) {
            super(SoundEvent.createVariableRangeEvent(id), src, SoundInstance.createUnseededRandom());
            base = vol;
            volume = vol;
            this.pitch = pitch;
            looping = true;
            relative = true;
            attenuation = Attenuation.NONE;
        }

        @Override
        public void tick() {
            if (fade <= 0) return;
            if (--fadeLeft <= 0) { stop(); return; }
            volume = base * fadeLeft / fade;
        }
    }

    /** true = lo gestiona MusicLoops (no hace falta el sonido normal). */
    public static boolean play(SoundEvent ev, SoundSource src, float vol, float pitch) {
        ResourceLocation id = ev.getLocation();
        if (!id.getNamespace().equals("dke") || !LOOPS.contains(id.getPath())) return false;
        var sm = Minecraft.getInstance().getSoundManager();
        Loop cur = PLAYING.get(id);
        if (cur != null && cur.fade == 0 && sm.isActive(cur)) return true;   // ya suena en bucle
        Loop s = new Loop(id, src, vol, pitch);
        PLAYING.put(id, s);
        sm.play(s);
        return true;
    }

    /** Apaga el tema "path" (dke) bajando el volumen en "ticks" ticks. */
    public static void fade(String path, int ticks) {
        Loop cur = PLAYING.get(ResourceLocation.fromNamespaceAndPath("dke", path));
        if (cur == null || cur.isStopped() || cur.fade > 0) return;
        cur.fade = cur.fadeLeft = Math.max(1, ticks);
    }
}
