package dpb.block;

import dpb.core.Dpb;
import net.minecraft.world.item.BucketItem;
import net.minecraft.world.item.CreativeModeTab;
import net.minecraft.world.item.CreativeModeTabs;
import net.minecraft.world.item.Item;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.item.Items;
import net.minecraft.world.level.block.SoundType;
import net.minecraft.world.level.block.state.BlockBehaviour;
import net.minecraft.world.level.material.MapColor;
import net.minecraft.world.level.material.PushReaction;
import net.neoforged.neoforge.event.BuildCreativeModeTabContentsEvent;
import net.neoforged.neoforge.registries.DeferredBlock;
import net.neoforged.neoforge.registries.DeferredItem;
import net.neoforged.neoforge.registries.DeferredRegister;

/** Bloques e items propios del mod: Dragon Blood y su cubo (1.0.15). */
public final class DpbBlocks {
    public static final DeferredRegister.Blocks BLOCKS = DeferredRegister.createBlocks(Dpb.MODID);

    /** Lava morada de las grietas del jardin destrozado: quieta, brilla y prende fuego morado al pisarla. */
    /** 1.0.2g: ahora es el bloque del fluido DpbFluids.DRAGON_BLOOD (fluye, se puede reemplazar, sin colision). */
    public static final DeferredBlock<DragonBloodBlock> DRAGON_BLOOD = BLOCKS.register("dragon_blood", () -> new DragonBloodBlock(DpbFluids.DRAGON_BLOOD.get(),
            BlockBehaviour.Properties.of().mapColor(MapColor.COLOR_PURPLE).lightLevel(s -> 15).strength(100f).replaceable().noCollission()
                    .noLootTable().liquid().pushReaction(PushReaction.DESTROY).randomTicks()
                    .sound(SoundType.EMPTY).isValidSpawn((s, l, p, t) -> false)));

    public static final DeferredRegister.Items ITEMS = DeferredRegister.createItems(Dpb.MODID);
    /** 1.0.15: cubo de Dragon Blood (pestana creativa Herramientas y utilidades, tras el cubo de lava). */
    public static final DeferredItem<BucketItem> DRAGON_BLOOD_BUCKET = ITEMS.register("dragon_blood_bucket",
            () -> new BucketItem(DpbFluids.DRAGON_BLOOD.get(), new Item.Properties().craftRemainder(Items.BUCKET).stacksTo(1)));

    static { BLOCKS.addAlias(Dpb.id("purple_lava"), Dpb.id("dragon_blood")); }

    public static void creative(BuildCreativeModeTabContentsEvent e) {
        if (e.getTabKey() == CreativeModeTabs.TOOLS_AND_UTILITIES)
            e.insertAfter(new ItemStack(Items.LAVA_BUCKET), new ItemStack(DRAGON_BLOOD_BUCKET.get()), CreativeModeTab.TabVisibility.PARENT_AND_SEARCH_TABS);
    }

    private DpbBlocks() {}
}
