package dpb.block;

import dpb.core.Dpb;
import net.minecraft.world.level.block.SoundType;
import net.minecraft.world.level.block.state.BlockBehaviour;
import net.minecraft.world.level.material.MapColor;
import net.minecraft.world.level.material.PushReaction;
import net.neoforged.neoforge.registries.DeferredBlock;
import net.neoforged.neoforge.registries.DeferredRegister;

/** Bloques propios del mod (sin item: solo los pone el jardin). */
public final class DpbBlocks {
    public static final DeferredRegister.Blocks BLOCKS = DeferredRegister.createBlocks(Dpb.MODID);

    /** Lava morada de las grietas del jardin destrozado: quieta, brilla y prende fuego morado al pisarla. */
    /** 1.0.2g: ahora es el bloque del fluido DpbFluids.PURPLE_LAVA (fluye, se puede reemplazar, sin colision). */
    public static final DeferredBlock<PurpleLavaBlock> PURPLE_LAVA = BLOCKS.register("purple_lava", () -> new PurpleLavaBlock(DpbFluids.PURPLE_LAVA.get(),
            BlockBehaviour.Properties.of().mapColor(MapColor.COLOR_PURPLE).lightLevel(s -> 15).strength(100f).replaceable().noCollission()
                    .noLootTable().liquid().pushReaction(PushReaction.DESTROY).randomTicks()
                    .sound(SoundType.EMPTY).isValidSpawn((s, l, p, t) -> false)));

    private DpbBlocks() {}
}
