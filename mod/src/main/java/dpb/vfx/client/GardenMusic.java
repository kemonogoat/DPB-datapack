package dpb.vfx.client;

import net.minecraft.client.Minecraft;
import net.minecraft.client.resources.sounds.AbstractTickableSoundInstance;
import net.minecraft.client.resources.sounds.SoundInstance;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.sounds.SoundEvent;
import net.minecraft.sounds.SoundSource;
import net.minecraft.world.level.Level;
import net.neoforged.neoforge.client.event.ClientTickEvent;
import net.neoforged.neoforge.common.NeoForge;

import java.util.ArrayList;
import java.util.List;

/**
 * Musica del jardin tranquilo (DPB 1.0): ascent en bucle. Entra con fundido; poco antes de acabar arranca otra copia que entra
 * mientras la anterior se funde, asi el bucle no se nota. Al apagarse (empieza la invocacion) o salir del End se funde a silencio.
 */
public final class GardenMusic {
    private static final SoundEvent ASCENT = SoundEvent.createVariableRangeEvent(ResourceLocation.fromNamespaceAndPath("dke", "music.ascent"));
    /** ascent.ogg dura 45,4 s = 908 ticks: la siguiente copia entra 70 ticks antes del final, con fundidos de 60. */
    private static final int LENGTH = 908, OVERLAP = 70, FADE_IN = 60, FADE_OUT = 60, FADE_STOP = 50;
    private static final List<Track> TRACKS = new ArrayList<>();
    private static boolean on;
    private static int onceLeft;

    /**
     * DPB mod 1.0.29: Ascent una vez (con fundido) desde el blanco final de la muerte del dragon, aunque el servidor no haya
     * encendido el ambiente; si luego lo enciende sigue en bucle, si no se apaga sola al acabar la pista /
     * ejecutor: cliente (DeathCine) / forzar: matar al dragon
     */
    static void once() {
        if (on) return;
        on = true;
        onceLeft = LENGTH - FADE_OUT;
    }

    private GardenMusic() {}

    public static void init() {
        ClientHub.tick(GardenMusic::onTick);
    }

    public static void set(boolean v) {
        on = v; onceLeft = 0;
        if (!v) for (Track t : TRACKS) t.fadeOut(FADE_STOP);
    }

    private static void onTick(ClientTickEvent.Post e) {
        Minecraft mc = Minecraft.getInstance();
        if (on && (mc.level == null || mc.level.dimension() != Level.END)) set(false);
        TRACKS.removeIf(Track::isStopped);
        if (onceLeft > 0 && --onceLeft == 0) { set(false); return; }   // 1.0.29: fin de la pista de la muerte
        if (!on) return;
        Track last = TRACKS.isEmpty() ? null : TRACKS.get(TRACKS.size() - 1);
        if (last == null || (last.age >= LENGTH - OVERLAP && !last.leaving)) {
            if (last != null) last.fadeOut(FADE_OUT);
            Track t = new Track();
            TRACKS.add(t);
            mc.getSoundManager().play(t);
        }
        mc.getMusicManager().stopPlaying();   // sin la musica vanilla del End encima
    }

    private static final class Track extends AbstractTickableSoundInstance {
        int age, outAge, outLen;
        boolean leaving;

        Track() {
            super(ASCENT, SoundSource.MUSIC, SoundInstance.createUnseededRandom());
            relative = true;
            attenuation = Attenuation.NONE;
            looping = false;
            volume = 0.001f;
        }

        void fadeOut(int ticks) {
            if (leaving) return;
            leaving = true;
            outLen = ticks;
        }

        @Override
        public void tick() {
            age++;
            float v = Math.min(1f, age / (float) FADE_IN);
            if (leaving) v *= Math.max(0f, 1f - ++outAge / (float) outLen);
            volume = Math.max(0.001f, v);
            if ((leaving && outAge >= outLen) || age > LENGTH + 20) stop();
        }
    }
}
