package dpb.island;

import it.unimi.dsi.fastutil.longs.Long2IntOpenHashMap;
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
 * Estado de la isla guardado en el mundo (data/dpb_island.dat del End): la llegada, los estanques,
 * los adornos y las grietas, para poder quitarlos (Chaos Prison) y volver a ponerlos igual (al morir el dragon).
 */
public final class IslandData extends SavedData {
    private static final String NAME = "dpb_island";
    private static final Factory<IslandData> FACTORY = new Factory<>(IslandData::new, IslandData::load);

    /** El jardin esta verde (pasto) o yermo (end stone). */
    public boolean green = false;
    /** Centros de los estanques (nivel del agua). */
    public final List<BlockPos> ponds = new ArrayList<>();
    /** Adornos: farolas y bancos. */
    public final List<Decor> decor = new ArrayList<>();
    /** Version de la llegada construida (ArrivalPlatform.VERSION; 0 = sin construir) y x donde la escalera toca la isla. */
    public int arrival = 0;
    public int stairEndX = 100;
    /** Bloques de agua de los estanques (para el cristal azul de Set of Fools). */
    public long[] water = new long[0];
    /** 1.0.2j: altura del suelo del jardin por columna (Garden.recordRelief); vacio = sin guardar. */
    public int[] relief = new int[0];
    /** Grietas del jardin destrozado: columna (BlockPos.asLong(x, 0, z)) -> y del suelo antes de abrirla. */
    public final Long2IntOpenHashMap cracks = new Long2IntOpenHashMap();

    /** 1.0.18: columnas rotas por el Final Roar (IslandBreak): columna -> y del suelo antes de romperse. */
    public final Long2IntOpenHashMap broken = new Long2IntOpenHashMap();
    /** DPB mod 1.0.27: columnas del borde que cayeron enteras (IslandBreak.edge): columna -> y mas baja quitada; restore rellena desde ahi. */
    public final Long2IntOpenHashMap low = new Long2IntOpenHashMap();
    /** 1.0.18: bloques de las torres destrozadas (Pillars.wreck), para quitarlos exactos en el siguiente combate. */
    public final it.unimi.dsi.fastutil.longs.LongArrayList wreck = new it.unimi.dsi.fastutil.longs.LongArrayList();

    public record Decor(int kind, BlockPos pos) {
        public static final int LAMP = 0, BENCH_N = 1, BENCH_S = 2, BENCH_E = 3, BENCH_W = 4;
    }

    public static IslandData get(ServerLevel end) {
        return end.getDataStorage().computeIfAbsent(FACTORY, NAME);
    }

    private static IslandData load(CompoundTag tag, HolderLookup.Provider registries) {
        IslandData d = new IslandData();
        d.green = tag.getBoolean("green");
        for (long l : tag.getLongArray("ponds")) d.ponds.add(BlockPos.of(l));
        ListTag dl = tag.getList("decor", Tag.TAG_COMPOUND);
        for (int i = 0; i < dl.size(); i++) {
            CompoundTag c = dl.getCompound(i);
            d.decor.add(new Decor(c.getInt("k"), BlockPos.of(c.getLong("p"))));
        }
        d.water = tag.getLongArray("water");
        d.relief = tag.getIntArray("relief");   // 1.0.2j
        d.arrival = tag.getInt("arrival");
        if (tag.contains("stairEndX")) d.stairEndX = tag.getInt("stairEndX");
        long[] ck = tag.getLongArray("crackCols");
        int[] cy = tag.getIntArray("crackY");
        for (int i = 0; i < Math.min(ck.length, cy.length); i++) d.cracks.put(ck[i], cy[i]);
        long[] bk = tag.getLongArray("brokenCols");
        int[] by = tag.getIntArray("brokenY");
        for (int i = 0; i < Math.min(bk.length, by.length); i++) d.broken.put(bk[i], by[i]);
        long[] lk = tag.getLongArray("lowCols");   // 1.0.27
        int[] ly = tag.getIntArray("lowY");
        for (int i = 0; i < Math.min(lk.length, ly.length); i++) d.low.put(lk[i], ly[i]);
        d.wreck.addElements(0, tag.getLongArray("wreck"));
        return d;
    }

    @Override
    public CompoundTag save(CompoundTag tag, HolderLookup.Provider registries) {
        tag.putBoolean("green", green);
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
        tag.putIntArray("relief", relief);   // 1.0.2j
        tag.putInt("arrival", arrival);
        tag.putInt("stairEndX", stairEndX);
        tag.putLongArray("crackCols", cracks.keySet().toLongArray());
        tag.putIntArray("crackY", cracks.values().toIntArray());
        tag.putLongArray("brokenCols", broken.keySet().toLongArray());
        tag.putIntArray("brokenY", broken.values().toIntArray());
        long[] lk = new long[low.size()];   // 1.0.27: mismo orden en las dos listas
        int[] ly = new int[low.size()];
        int i = 0;
        for (var en : low.long2IntEntrySet()) { lk[i] = en.getLongKey(); ly[i++] = en.getIntValue(); }
        tag.putLongArray("lowCols", lk);
        tag.putIntArray("lowY", ly);
        tag.putLongArray("wreck", wreck.toLongArray());
        return tag;
    }
}
