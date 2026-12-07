package dpb.block;

import net.minecraft.core.BlockPos;
import net.minecraft.core.particles.DustParticleOptions;
import net.minecraft.core.particles.ParticleTypes;
import net.minecraft.core.registries.BuiltInRegistries;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.sounds.SoundEvents;
import net.minecraft.sounds.SoundSource;
import net.minecraft.util.RandomSource;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.level.Level;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.level.block.Blocks;
import net.minecraft.world.level.block.state.BlockState;
import org.joml.Vector3f;

/**
 * Lava morada de las grietas: no fluye ni se rompe. Al pisarla prende al que la pisa y deja encima el fuego magico morado
 * de Illager Invasion (si esta instalado), que se apaga solo. De vez en cuando burbujea con chispas moradas.
 */
public final class PurpleLavaBlock extends Block {
    private static final DustParticleOptions SPARK = new DustParticleOptions(new Vector3f(0.75f, 0.25f, 1f), 0.9f);
    private static Block magicFire;

    public PurpleLavaBlock(Properties p) {
        super(p);
    }

    private static Block magicFire() {
        if (magicFire == null) {
            magicFire = BuiltInRegistries.BLOCK.get(ResourceLocation.fromNamespaceAndPath("illagerinvasion", "magic_fire"));
            if (magicFire == Blocks.AIR) magicFire = Blocks.SOUL_FIRE;
        }
        return magicFire;
    }

    @Override
    public void stepOn(Level level, BlockPos pos, BlockState state, Entity e) {
        if (!level.isClientSide && !e.fireImmune() && !e.isSteppingCarefully()) {
            e.igniteForSeconds(4f);
            BlockPos up = pos.above();
            if (level.getBlockState(up).isAir()) level.setBlock(up, magicFire().defaultBlockState(), Block.UPDATE_ALL);
        }
        super.stepOn(level, pos, state, e);
    }

    @Override
    public void animateTick(BlockState state, Level level, BlockPos pos, RandomSource r) {
        if (!level.getBlockState(pos.above()).isAir()) return;
        if (r.nextInt(3) == 0) {
            level.addParticle(SPARK, pos.getX() + r.nextDouble(), pos.getY() + 1.05, pos.getZ() + r.nextDouble(), 0, 0.02, 0);
        }
        // brasas como las del anillo de fuego alto, saliendo de la grieta
        if (level.isClientSide() && r.nextInt(2) == 0) dpb.vfx.client.ClientVfx.ember(pos.getX() + r.nextDouble(), pos.getY() + 1.0, pos.getZ() + r.nextDouble(), 0xB04CFF);
        if (r.nextInt(40) == 0) {
            double x = pos.getX() + r.nextDouble(), z = pos.getZ() + r.nextDouble();
            level.addParticle(ParticleTypes.REVERSE_PORTAL, x, pos.getY() + 1.0, z, 0, 0.08, 0);
            level.playLocalSound(x, pos.getY() + 1.0, z, SoundEvents.LAVA_POP, SoundSource.BLOCKS, 0.2f, 0.6f + r.nextFloat() * 0.3f, false);
        }
    }

    /** Muy de vez en cuando una llama morada sale sola de la grieta. */
    @Override
    protected void randomTick(BlockState state, ServerLevel level, BlockPos pos, RandomSource r) {
        BlockPos up = pos.above();
        if (r.nextInt(6) == 0 && level.getBlockState(up).isAir()) level.setBlock(up, magicFire().defaultBlockState(), Block.UPDATE_ALL);
    }

    @Override
    protected boolean isRandomlyTicking(BlockState state) {
        return true;
    }
}
