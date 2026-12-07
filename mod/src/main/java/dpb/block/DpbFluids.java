package dpb.block;

import dpb.core.Dpb;
import net.minecraft.core.registries.Registries;
import net.minecraft.sounds.SoundEvents;
import net.minecraft.world.level.material.Fluid;
import net.minecraft.world.level.pathfinder.PathType;
import net.neoforged.neoforge.common.SoundActions;
import net.neoforged.neoforge.fluids.BaseFlowingFluid;
import net.neoforged.neoforge.fluids.FluidType;
import net.neoforged.neoforge.registries.DeferredHolder;
import net.neoforged.neoforge.registries.DeferredRegister;
import net.neoforged.neoforge.registries.NeoForgeRegistries;

/**
 * DPB mod 1.0.2g: la lava morada como fluido de verdad: fluye como la lava del Overworld (lenta, 4 bloques), los mobs la
 * evitan (camino LAVA, al lado DANGER_FIRE), no se puede nadar ni apagar fuego en ella. Sin cubo.
 */
public final class DpbFluids {
    public static final DeferredRegister<FluidType> TYPES = DeferredRegister.create(NeoForgeRegistries.Keys.FLUID_TYPES, Dpb.MODID);
    public static final DeferredRegister<Fluid> FLUIDS = DeferredRegister.create(Registries.FLUID, Dpb.MODID);

    public static final DeferredHolder<FluidType, FluidType> PURPLE_LAVA_TYPE = TYPES.register("purple_lava", () -> new FluidType(FluidType.Properties.create()
            .descriptionId("block.dpb.purple_lava").canSwim(false).canDrown(false).canExtinguish(false).canHydrate(false).supportsBoating(false)
            .canConvertToSource(false).pathType(PathType.LAVA).adjacentPathType(PathType.DANGER_FIRE)
            .lightLevel(13).density(3000).viscosity(6000).temperature(1300).motionScale(0.0023333333333333335).fallDistanceModifier(0.5f)
            .sound(SoundActions.BUCKET_FILL, SoundEvents.BUCKET_FILL_LAVA).sound(SoundActions.BUCKET_EMPTY, SoundEvents.BUCKET_EMPTY_LAVA)));

    public static final DeferredHolder<Fluid, BaseFlowingFluid.Source> PURPLE_LAVA = FLUIDS.register("purple_lava", () -> new BaseFlowingFluid.Source(props()));
    public static final DeferredHolder<Fluid, BaseFlowingFluid.Flowing> PURPLE_LAVA_FLOWING = FLUIDS.register("flowing_purple_lava", () -> new BaseFlowingFluid.Flowing(props()));

    /** Como la lava del Overworld: baja 2 niveles por bloque, busca cuesta a 2 bloques y avanza cada 30 ticks. */
    private static BaseFlowingFluid.Properties props() {
        return new BaseFlowingFluid.Properties(PURPLE_LAVA_TYPE, PURPLE_LAVA, PURPLE_LAVA_FLOWING)
                .block(DpbBlocks.PURPLE_LAVA).levelDecreasePerBlock(2).slopeFindDistance(2).tickRate(30).explosionResistance(100f);
    }

    private DpbFluids() {}
}
