package dpb.island;

import net.minecraft.core.BlockPos;
import net.minecraft.core.HolderLookup;
import net.minecraft.nbt.CompoundTag;
import net.minecraft.nbt.ListTag;
import net.minecraft.nbt.LongArrayTag;
import net.minecraft.nbt.Tag;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.world.level.saveddata.SavedData;

import java.util.ArrayList;
import java.util.List;

/**
 * Estado de la isla guardado en el mundo (data/dpb_island.dat del End): donde esta el portal, el rio, los estanques
 * y los adornos, para poder quitarlos (Chaos Prison) y volver a ponerlos igual (al morir el dragon).
 */
public final class IslandData extends SavedData {
    private static final String NAME = "dpb_island";
    private static final Factory<IslandData> FACTORY = new Factory<>(IslandData::new, IslandData::load);

    /** Nivel del portal central (el anillo de portal); Integer.MIN_VALUE si aun no se ha construido. */
    public int portalY = Integer.MIN_VALUE;
    /** El jardin esta verde (pasto) o yermo (end stone). */
    public boolean green = false;
    /** Semilla del rio (se redibuja igual al volver el pasto); 0 = sin rio. */
    public long riverSeed = 0;
    /** Centros de los estanques (nivel del agua). */
    public final List<BlockPos> ponds = new ArrayList<>();
    /** Adornos: farolas y bancos. */
    public final List<Decor> decor = new ArrayList<>();
    /** Altura de la plataforma de llegada (ArrivalPlatform); Integer.MIN_VALUE = sin construir. */
    public int arrivalY = Integer.MIN_VALUE;
    /** Bloques de agua del rio y de los estanques (para el cristal azul de Set of Fools). */
    public long[] water = new long[0];

    public record Decor(int kind, BlockPos pos) {
        public static final int LAMP = 0, BENCH_N = 1, BENCH_S = 2, BENCH_E = 3, BENCH_W = 4;
    }

    public static IslandData get(ServerLevel end) {
        return end.getDataStorage().computeIfAbsent(FACTORY, NAME);
    }

    private static IslandData load(CompoundTag tag, HolderLookup.Provider registries) {
        IslandData d = new IslandData();
        if (tag.contains("portalY")) d.portalY = tag.getInt("portalY");
        d.green = tag.getBoolean("green");
        d.riverSeed = tag.getLong("riverSeed");
        for (long l : tag.getLongArray("ponds")) d.ponds.add(BlockPos.of(l));
        ListTag dl = tag.getList("decor", Tag.TAG_COMPOUND);
        for (int i = 0; i < dl.size(); i++) {
            CompoundTag c = dl.getCompound(i);
            d.decor.add(new Decor(c.getInt("k"), BlockPos.of(c.getLong("p"))));
        }
        d.water = tag.getLongArray("water");
        if (tag.contains("arrivalY")) d.arrivalY = tag.getInt("arrivalY");
        return d;
    }

    @Override
    public CompoundTag save(CompoundTag tag, HolderLookup.Provider registries) {
        tag.putInt("portalY", portalY);
        tag.putBoolean("green", green);
        tag.putLong("riverSeed", riverSeed);
        tag.put("ponds", new LongArrayTag(ponds.stream().mapToLong(BlockPos::asLong).toArray()));
        ListTag dl = new ListTag();
        for (Decor d : decor) {
            CompoundTag c = new CompoundTag();
            c.putInt("k", d.kind());
            c.putLong("p", d.pos().asLong());
            dl.add(c);
        }
        tag.put("decor", dl);
        tag.put("water", new LongArrayTag(water));
        tag.putInt("arrivalY", arrivalY);
        return tag;
    }

    public boolean hasPortal() {
        return portalY != Integer.MIN_VALUE;
    }
}
