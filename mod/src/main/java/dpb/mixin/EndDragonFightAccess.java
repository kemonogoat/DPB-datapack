package dpb.mixin;

import net.minecraft.core.BlockPos;
import net.minecraft.world.entity.boss.enderdragon.EnderDragon;
import net.minecraft.world.level.dimension.end.EndDragonFight;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.gen.Accessor;
import org.spongepowered.asm.mixin.gen.Invoker;

/** Acceso al estado privado del combate de vanilla (lo usa dpb.island.IslandService). */
@Mixin(EndDragonFight.class)
public interface EndDragonFightAccess {
    @Accessor("dragonKilled")
    void dpb$setDragonKilled(boolean killed);

    @Accessor("previouslyKilled")
    void dpb$setPreviouslyKilled(boolean killed);

    @Accessor("portalLocation")
    BlockPos dpb$portalLocation();

    @Accessor("portalLocation")
    void dpb$setPortalLocation(BlockPos pos);

    @Accessor("dragonUUID")
    void dpb$setDragonUUID(java.util.UUID id);

    @Invoker("createNewDragon")
    EnderDragon dpb$createNewDragon();

    @Invoker("spawnExitPortal")
    void dpb$spawnExitPortal(boolean active);
}
