package dpb.vfx.client;

import net.minecraft.client.Minecraft;
import net.minecraft.client.resources.sounds.SimpleSoundInstance;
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
 * de sonido (sin cortes) y los relanzamientos mientras sigue sonando se ignoran. stopsound lo para como siempre.
 */
public final class MusicLoops {
    private static final Set<String> LOOPS = Set.of(
            "music.trial_fase", "music.chaos_prison", "music.cp_break", "music.cb_theme", "music.p1_pre",
            "music.sof_r13", "music.sof_r45", "music.sof_brk", "music.sof_r67");
    private static final Map<ResourceLocation, SoundInstance> PLAYING = new HashMap<>();

    private MusicLoops() {}

    /** true = lo gestiona MusicLoops (no hace falta el sonido normal). */
    public static boolean play(SoundEvent ev, SoundSource src, float vol, float pitch) {
        ResourceLocation id = ev.getLocation();
        if (!id.getNamespace().equals("dke") || !LOOPS.contains(id.getPath())) return false;
        var sm = Minecraft.getInstance().getSoundManager();
        SoundInstance cur = PLAYING.get(id);
        if (cur != null && sm.isActive(cur)) return true;   // ya suena en bucle
        SoundInstance s = new SimpleSoundInstance(id, src, vol, pitch, SoundInstance.createUnseededRandom(), true, 0,
                SoundInstance.Attenuation.NONE, 0, 0, 0, true);
        PLAYING.put(id, s);
        sm.play(s);
        return true;
    }
}
