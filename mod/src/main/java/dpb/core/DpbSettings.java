package dpb.core;

import net.minecraft.core.HolderLookup;
import net.minecraft.nbt.CompoundTag;
import net.minecraft.server.MinecraftServer;
import net.minecraft.world.level.saveddata.SavedData;

/** Ajustes del mod guardados en el mundo (data/dpb_settings.dat del Overworld). */
public final class DpbSettings extends SavedData {
    private static final String NAME = "dpb_settings";
    private static final Factory<DpbSettings> FACTORY = new Factory<>(DpbSettings::new, DpbSettings::load);

    /** IA de vuelo del dragon (dpb.ai.dragon.DragonBrain). */
    private boolean dragonBrain = true;
    /** Muestra en el chat las decisiones de la IA del dragon. */
    private boolean dragonDebug = false;

    public static DpbSettings get(MinecraftServer server) {
        return server.overworld().getDataStorage().computeIfAbsent(FACTORY, NAME);
    }

    private static DpbSettings load(CompoundTag tag, HolderLookup.Provider registries) {
        DpbSettings s = new DpbSettings();
        if (tag.contains("dragonBrain")) s.dragonBrain = tag.getBoolean("dragonBrain");
        s.dragonDebug = tag.getBoolean("dragonDebug");
        return s;
    }

    @Override
    public CompoundTag save(CompoundTag tag, HolderLookup.Provider registries) {
        tag.putBoolean("dragonBrain", dragonBrain);
        tag.putBoolean("dragonDebug", dragonDebug);
        return tag;
    }

    public boolean dragonBrain() { return dragonBrain; }
    public boolean dragonDebug() { return dragonDebug; }
    public void setDragonBrain(boolean on) { dragonBrain = on; setDirty(); }
    public void setDragonDebug(boolean on) { dragonDebug = on; setDirty(); }
}
