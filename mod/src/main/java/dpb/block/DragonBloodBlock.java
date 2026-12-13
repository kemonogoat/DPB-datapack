package dpb.block;

import net.minecraft.core.BlockPos;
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

/**
 * DPB mod 1.0.2g: ahora es un fluido de verdad (DpbFluids): fluye como la lava, los mobs la evitan (camino LAVA) y quema
 * con fuego morado al que entra (entityInside). Antes: lava morada de las grietas: no fluye ni se rompe. Al pisarla prende al que la pisa y deja encima el fuego magico morado
 * de Illager Invasion (si esta instalado), que se apaga solo. De vez en cuando burbujea con chispas moradas.
 */
public final class DragonBloodBlock extends net.minecraft.world.level.block.LiquidBlock {
    private static Block magicFire;

    public DragonBloodBlock(net.minecraft.world.level.material.FlowingFluid fluid, Properties p) {
        super(fluid, p);
    }

    /**
     * 1.0.2g: dentro de la lava morada: arde, recibe dano como en la lava y le sale fuego magico morado encima (Illager
     * Invasion; si no, fuego de alma).
     */
    @Override
    protected void entityInside(BlockState state, Level level, BlockPos pos, Entity e) {
        if (level.isClientSide) return;
        launch(level, pos, e);   // 1.0.22
        if (e.fireImmune()) return;
        e.igniteForSeconds(8f);
        e.hurt(level.damageSources().lava(), 4f);
        BlockPos up = BlockPos.containing(e.getX(), e.getY() + 0.2, e.getZ());
        if (level.random.nextInt(4) == 0 && level.getBlockState(up).isAir() && level.getFluidState(up.below()).isEmpty() == false)
            level.setBlock(up, magicFire().defaultBlockState(), Block.UPDATE_ALL);
    }

    /** DPB mod 1.0.22: la lava morada lanza al jugador unos 6 bloques hacia arriba (una vez por contacto: si ya sube rapido
     *  no repite), con chispas y sonido. Ejecutor: servidor (entityInside). Forzar: meterse en Dragon Blood (cubo creativo). */
    private static void launch(Level level, BlockPos pos, Entity e) {
        if (!(e instanceof net.minecraft.world.entity.player.Player p) || p.isSpectator() || p.getAbilities().flying) return;
        if (p.getDeltaMovement().y > 0.6) return;
        p.setDeltaMovement(p.getDeltaMovement().x * 0.5, 1.15, p.getDeltaMovement().z * 0.5);
        p.hurtMarked = true;
        p.fallDistance = 0;
        if (level instanceof ServerLevel sl) {
            // DPB mod 1.0.34: sin particulas vanilla: llamarada VFX (AttackLines FLARE) / ejecutor: servidor / forzar: meterse en Dragon Blood
            sl.getServer().getCommands().performPrefixedCommand(sl.getServer().createCommandSourceStack().withSuppressedOutput().withLevel(sl).withPermission(4),
                    String.format(java.util.Locale.ROOT, "dpbvfx lines flare %.2f %.2f %.2f 5 1.1 B04CFF 12", p.getX(), pos.getY() + 1.0, p.getZ()));
            sl.playSound(null, p.getX(), p.getY(), p.getZ(), SoundEvents.LAVA_POP, SoundSource.BLOCKS, 1.2f, 0.5f);
            sl.playSound(null, p.getX(), p.getY(), p.getZ(), SoundEvents.FIRECHARGE_USE, SoundSource.BLOCKS, 0.8f, 0.6f);
        }
    }

    private static Block magicFire() {
        if (magicFire == null) {
            magicFire = BuiltInRegistries.BLOCK.get(ResourceLocation.fromNamespaceAndPath("illagerinvasion", "magic_fire"));
            if (magicFire == Blocks.AIR) magicFire = Blocks.SOUL_FIRE;
        }
        return magicFire;
    }

    @Override
    public void animateTick(BlockState state, Level level, BlockPos pos, RandomSource r) {
        if (!level.getBlockState(pos.above()).isAir()) return;
        // DPB mod 1.0.34: sin particulas vanilla (chispas y portal): solo brasas redondas del mod / ejecutor: cliente / forzar: Dragon Blood (cubo creativo)
        // brasas como las del anillo de fuego alto, saliendo de la grieta
        if (level.isClientSide() && r.nextInt(2) == 0) dpb.vfx.client.ClientVfx.ember(pos.getX() + r.nextDouble(), pos.getY() + 1.0, pos.getZ() + r.nextDouble(), 0xB04CFF);
        if (r.nextInt(40) == 0) {
            double x = pos.getX() + r.nextDouble(), z = pos.getZ() + r.nextDouble();
            // DPB mod 1.0.45: la burbuja revienta con salpicadura / ejecutor: cliente / forzar: mirar una grieta de Dragon Blood
            if (level.isClientSide()) dpb.vfx.client.ClientVfx.lavaSplash(x, pos.getY() + 1.0, z, 0xB04CFF, 1f);
            level.playLocalSound(x, pos.getY() + 1.0, z, SoundEvents.LAVA_POP, SoundSource.BLOCKS, 0.2f, 0.6f + r.nextFloat() * 0.3f, false);
        }
    }

    /** Muy de vez en cuando una llama morada sale sola de la grieta. */
    @Override
    protected void randomTick(BlockState state, ServerLevel level, BlockPos pos, RandomSource r) {
        BlockPos up = pos.above();
        if (r.nextInt(6) == 0 && level.getBlockState(up).isAir()) level.setBlock(up, magicFire().defaultBlockState(), Block.UPDATE_ALL);
    }

    /** Solo la fuente (nivel 0) suelta llamas solas. */
    @Override
    protected boolean isRandomlyTicking(BlockState state) {
        return state.getValue(LEVEL) == 0;
    }
}
