package dpb.ai;

import net.minecraft.world.damagesource.DamageTypes;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.entity.monster.Blaze;
import net.neoforged.bus.api.IEventBus;
import net.neoforged.fml.common.Mod;
import net.neoforged.fml.loading.FMLEnvironment;
import net.neoforged.neoforge.common.NeoForge;
import net.neoforged.neoforge.event.RegisterCommandsEvent;
import net.neoforged.neoforge.event.entity.living.LivingIncomingDamageEvent;
import net.neoforged.neoforge.event.tick.EntityTickEvent;
import net.neoforged.neoforge.network.event.RegisterPayloadHandlersEvent;

/**
 * DPB AI: vuelo natural de Chimera Blaze (blaze con tag dke.cb.boss, /dpbai) y efectos visuales propios (/dpbvfx).
 * Hace falta en el servidor y en cada cliente (los efectos se dibujan en el cliente).
 */
@Mod(DpbAi.MODID)
public class DpbAi {
    public static final String MODID = "dpb_ai";
    public static final String TAG_BOSS = "dke.cb.boss";

    public DpbAi(IEventBus modBus) {
        NeoForge.EVENT_BUS.addListener(this::onEntityTick);
        NeoForge.EVENT_BUS.addListener(this::onCommands);
        NeoForge.EVENT_BUS.addListener(this::onDamage);
        modBus.addListener(this::onPayloads);
        if (FMLEnvironment.dist.isClient()) dpb.ai.client.ClientVfx.init();
    }

    private void onEntityTick(EntityTickEvent.Post event) {
        Entity e = event.getEntity();
        if (e.level().isClientSide() || !(e instanceof Blaze blaze) || !blaze.isAlive()) return;
        if (blaze.getTags().contains(TAG_BOSS)) BlazeFlight.tick(blaze);
    }

    /** Chimera puede ir bajo tierra: sin dano por asfixia dentro de bloques. */
    private void onDamage(LivingIncomingDamageEvent event) {
        if (event.getEntity().getTags().contains(TAG_BOSS) && event.getSource().is(DamageTypes.IN_WALL)) event.setCanceled(true);
    }

    private void onCommands(RegisterCommandsEvent event) {
        DpbAiCommand.register(event.getDispatcher());
        VfxCommand.register(event.getDispatcher());
    }

    private void onPayloads(RegisterPayloadHandlersEvent event) {
        event.registrar("1").optional().playToClient(VfxPayload.TYPE, VfxPayload.CODEC,
                (p, ctx) -> ctx.enqueueWork(() -> dpb.ai.client.ClientVfx.handle(p)));
    }
}
