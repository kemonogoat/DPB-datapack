package dpb.block;

import dpb.core.Dpb;
import net.minecraft.core.BlockPos;
import net.minecraft.core.Direction;
import net.minecraft.core.registries.Registries;
import net.minecraft.sounds.SoundEvents;
import net.minecraft.tags.FluidTags;
import net.minecraft.world.level.BlockGetter;
import net.minecraft.world.level.Level;
import net.minecraft.world.level.LevelAccessor;
import net.minecraft.world.level.block.Blocks;
import net.minecraft.world.level.block.DispenserBlock;
import net.minecraft.world.level.block.LiquidBlock;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.level.material.FlowingFluid;
import net.minecraft.world.level.material.Fluid;
import net.minecraft.world.level.material.FluidState;
import net.minecraft.world.level.pathfinder.PathType;
import net.neoforged.neoforge.common.SoundActions;
import net.neoforged.neoforge.common.NeoForgeMod;
import net.neoforged.neoforge.fluids.BaseFlowingFluid;
import net.neoforged.neoforge.fluids.DispenseFluidContainer;
import net.neoforged.neoforge.fluids.FluidInteractionRegistry;
import net.neoforged.neoforge.fluids.FluidType;
import net.neoforged.neoforge.registries.DeferredHolder;
import net.neoforged.neoforge.registries.DeferredRegister;
import net.neoforged.neoforge.registries.NeoForgeRegistries;

/**
 * DPB mod 1.0.2g: la lava morada como fluido de verdad: fluye como la lava del Overworld (lenta, 4 bloques), los mobs la
 * evitan (camino LAVA, al lado DANGER_FIRE), no se puede nadar ni apagar fuego en ella.
 * 1.0.15: DRAGON BLOOD (antes purple_lava; los mundos viejos se convierten solos por los alias): con cubo y las mismas
 * reglas que LavaFluid: la reemplaza solo el agua, tarda 4 veces mas en subir de nivel, deshace lo que arrasa y con el agua
 * hace obsidiana, piedra rota o piedra.
 */
public final class DpbFluids {
    public static final DeferredRegister<FluidType> TYPES = DeferredRegister.create(NeoForgeRegistries.Keys.FLUID_TYPES, Dpb.MODID);
    public static final DeferredRegister<Fluid> FLUIDS = DeferredRegister.create(Registries.FLUID, Dpb.MODID);

    public static final DeferredHolder<FluidType, FluidType> DRAGON_BLOOD_TYPE = TYPES.register("dragon_blood", () -> new FluidType(FluidType.Properties.create()
            .descriptionId("block.dpb.dragon_blood").canSwim(false).canDrown(false).canExtinguish(false).canHydrate(false).supportsBoating(false)
            .canConvertToSource(false).pathType(PathType.LAVA).adjacentPathType(PathType.DANGER_FIRE)
            .lightLevel(15).density(3000).viscosity(6000).temperature(1300).motionScale(0.0023333333333333335).fallDistanceModifier(0.5f)
            .sound(SoundActions.BUCKET_FILL, SoundEvents.BUCKET_FILL_LAVA).sound(SoundActions.BUCKET_EMPTY, SoundEvents.BUCKET_EMPTY_LAVA)));

    public static final DeferredHolder<Fluid, BaseFlowingFluid.Source> DRAGON_BLOOD = FLUIDS.register("dragon_blood", Source::new);
    public static final DeferredHolder<Fluid, BaseFlowingFluid.Flowing> DRAGON_BLOOD_FLOWING = FLUIDS.register("flowing_dragon_blood", Flowing::new);

    /** Como la lava del Overworld: baja 2 niveles por bloque, busca cuesta a 2 bloques y avanza cada 30 ticks. */
    private static BaseFlowingFluid.Properties props() {
        return new BaseFlowingFluid.Properties(DRAGON_BLOOD_TYPE, DRAGON_BLOOD, DRAGON_BLOOD_FLOWING)
                .block(DpbBlocks.DRAGON_BLOOD).bucket(DpbBlocks.DRAGON_BLOOD_BUCKET).levelDecreasePerBlock(2).slopeFindDistance(2).tickRate(30).explosionResistance(100f);
    }

    static {
        TYPES.addAlias(Dpb.id("purple_lava"), Dpb.id("dragon_blood"));
        FLUIDS.addAlias(Dpb.id("purple_lava"), Dpb.id("dragon_blood"));
        FLUIDS.addAlias(Dpb.id("flowing_purple_lava"), Dpb.id("flowing_dragon_blood"));
    }

    /** 1.0.15: agua al lado (fuente -> obsidiana, corriente -> piedra rota) y dispensador con el cubo, como la lava. */
    public static void setup(net.neoforged.fml.event.lifecycle.FMLCommonSetupEvent e) {
        e.enqueueWork(() -> {
            FluidInteractionRegistry.addInteraction(DRAGON_BLOOD_TYPE.get(), new FluidInteractionRegistry.InteractionInformation(
                    NeoForgeMod.WATER_TYPE.value(), s -> (s.isSource() ? Blocks.OBSIDIAN : Blocks.COBBLESTONE).defaultBlockState()));
            DispenserBlock.registerBehavior(DpbBlocks.DRAGON_BLOOD_BUCKET.get(), DispenseFluidContainer.getInstance());
        });
    }

    // Reglas de LavaFluid que BaseFlowingFluid no trae (compartidas por la fuente y la corriente)
    private static boolean replaced(FluidState s, BlockGetter l, BlockPos p, Fluid in) {
        return s.getHeight(l, p) >= 0.44444445F && in.is(FluidTags.WATER);
    }

    private static int delay(Level l, BlockPos p, FluidState now, FluidState next, int tick) {
        boolean rise = !now.isEmpty() && !next.isEmpty() && !now.getValue(FlowingFluid.FALLING) && !next.getValue(FlowingFluid.FALLING)
                && next.getHeight(l, p) > now.getHeight(l, p);
        return rise && l.getRandom().nextInt(4) != 0 ? tick * 4 : tick;
    }

    /** Cae sobre agua: piedra. @return true = ya no hay que extenderse. */
    private static boolean onWater(LevelAccessor l, BlockPos p, BlockState s, Direction d) {
        if (d != Direction.DOWN || !l.getFluidState(p).is(FluidTags.WATER)) return false;
        if (s.getBlock() instanceof LiquidBlock) l.setBlock(p, Blocks.STONE.defaultBlockState(), 3);
        l.levelEvent(1501, p, 0);
        return true;
    }

    private static final class Source extends BaseFlowingFluid.Source {
        Source() { super(props()); }
        @Override protected boolean canBeReplacedWith(FluidState s, BlockGetter l, BlockPos p, Fluid in, Direction d) { return replaced(s, l, p, in); }
        @Override protected int getSpreadDelay(Level l, BlockPos p, FluidState now, FluidState next) { return delay(l, p, now, next, getTickDelay(l)); }
        @Override protected void beforeDestroyingBlock(LevelAccessor l, BlockPos p, BlockState s) { l.levelEvent(1501, p, 0); }
        @Override protected void spreadTo(LevelAccessor l, BlockPos p, BlockState s, Direction d, FluidState f) { if (!onWater(l, p, s, d)) super.spreadTo(l, p, s, d, f); }
    }

    private static final class Flowing extends BaseFlowingFluid.Flowing {
        Flowing() { super(props()); }
        @Override protected boolean canBeReplacedWith(FluidState s, BlockGetter l, BlockPos p, Fluid in, Direction d) { return replaced(s, l, p, in); }
        @Override protected int getSpreadDelay(Level l, BlockPos p, FluidState now, FluidState next) { return delay(l, p, now, next, getTickDelay(l)); }
        @Override protected void beforeDestroyingBlock(LevelAccessor l, BlockPos p, BlockState s) { l.levelEvent(1501, p, 0); }
        @Override protected void spreadTo(LevelAccessor l, BlockPos p, BlockState s, Direction d, FluidState f) { if (!onWater(l, p, s, d)) super.spreadTo(l, p, s, d, f); }
    }

    private DpbFluids() {}
}
