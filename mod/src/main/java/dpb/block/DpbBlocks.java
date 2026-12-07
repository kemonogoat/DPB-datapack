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
    public static final DeferredBlock<PurpleLavaBlock> PURPLE_LAVA = BLOCKS.register("purple_lava", () -> new PurpleLavaBlock(
            BlockBehaviour.Properties.of().mapColor(MapColor.COLOR_PURPLE).lightLevel(s -> 13).strength(-1f, 3600000f)
                    .noLootTable().sound(SoundType.SCULK).pushReaction(PushReaction.BLOCK).emissiveRendering((s, l, p) -> true)
                    .hasPostProcess((s, l, p) -> true).isValidSpawn((s, l, p, t) -> false)));

    private DpbBlocks() {}
}
