package dpb;

import dpb.ai.blaze.BlazeAiCommand;
import dpb.ai.blaze.BlazeFlight;
import dpb.ai.dragon.DragonBrain;
import dpb.ai.dragon.FinalRoar;
import dpb.command.DpbCommand;
import dpb.core.Dpb;
import dpb.island.ArenaGuard;
import dpb.island.FireTrail;
import dpb.island.Garden;
import dpb.vfx.VfxCommand;
import dpb.vfx.VfxPayload;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.world.damagesource.DamageTypes;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.entity.boss.enderdragon.EnderDragon;
import net.minecraft.world.entity.monster.Blaze;
import net.minecraft.world.level.Level;
import net.neoforged.bus.api.IEventBus;
import net.neoforged.fml.common.Mod;
import net.neoforged.fml.loading.FMLEnvironment;
import net.neoforged.neoforge.common.NeoForge;
import net.neoforged.neoforge.event.RegisterCommandsEvent;
import net.neoforged.neoforge.event.entity.EntityLeaveLevelEvent;
import net.neoforged.neoforge.event.entity.living.LivingDeathEvent;
import net.neoforged.neoforge.event.entity.living.LivingIncomingDamageEvent;
import net.neoforged.neoforge.event.tick.EntityTickEvent;
import net.neoforged.neoforge.event.tick.ServerTickEvent;
import net.neoforged.neoforge.network.event.RegisterPayloadHandlersEvent;

/**
 * DRAGON PRIME BATTLE: un solo mod con toda la pelea del Ender Dragon.
 * <pre>
 *  dpb.core      constantes y puente con el scoreboard del datapack
 *  dpb.command   /dpb (pruebas) y /dpbhook (interno, para el datapack)
 *  dpb.ai        IA de vuelo: dragon (DragonBrain) y jefes blaze (BlazeFlight, /dpbai)
 *  dpb.vfx       efectos visuales propios (/dpbvfx, render en el cliente)
 *  dpb.island    pilares, portal central, llegada al End, la isla jardin y su proteccion
 *  dpb.block     lava morada de las grietas
 *  dpb.mixin     enganches con el codigo de vanilla
 *  data/dke...   el datapack (Set of Fools, Chaos Prison, Prime, musica, monologos, raid, barras): va dentro del .jar
 * </pre>
 */
@Mod(Dpb.MODID)
public final class DragonPrimeBattle {
    public DragonPrimeBattle(IEventBus modBus) {
        modBus.addListener(DragonPrimeBattle::onPayloads);
        NeoForge.EVENT_BUS.addListener(DragonPrimeBattle::onCommands);
        NeoForge.EVENT_BUS.addListener(DragonPrimeBattle::onEntityTick);
        NeoForge.EVENT_BUS.addListener(DragonPrimeBattle::onDamage);
        NeoForge.EVENT_BUS.addListener(DragonPrimeBattle::onDeath);
        NeoForge.EVENT_BUS.addListener(DragonPrimeBattle::onLeave);
        NeoForge.EVENT_BUS.addListener(DragonPrimeBattle::onServerTick);
        dpb.block.DpbBlocks.BLOCKS.register(modBus);
        ArenaGuard.register();
        if (FMLEnvironment.dist.isClient()) dpb.vfx.client.ClientVfx.init();
    }

    // ============================================================================================ comandos y red

    private static void onCommands(RegisterCommandsEvent e) {
        DpbCommand.register(e.getDispatcher());
        BlazeAiCommand.register(e.getDispatcher());
        VfxCommand.register(e.getDispatcher());
    }

    private static void onPayloads(RegisterPayloadHandlersEvent e) {
        e.registrar("1").optional().playToClient(VfxPayload.TYPE, VfxPayload.CODEC,
                (p, ctx) -> ctx.enqueueWork(() -> dpb.vfx.client.ClientVfx.handle(p)));
    }

    // ============================================================================================ IA

    private static void onEntityTick(EntityTickEvent.Post e) {
        Entity ent = e.getEntity();
        if (ent.level().isClientSide() || !ent.isAlive()) return;
        if (ent instanceof Blaze b && b.getTags().contains(BlazeFlight.TAG_BOSS)) BlazeFlight.tick(b);
        else if (ent instanceof EnderDragon d) {
            if (FinalRoar.active(d)) { FinalRoar.tick(d); return; }
            if (DragonBrain.controls(d)) DragonBrain.safety(d);
            DragonBrain.postTick(d);
        }
    }

    private static void onDamage(LivingIncomingDamageEvent e) {
        // THE FINAL ROAR: solo el golpe cuerpo a cuerpo de un jugador, con el dragon suspendido, lo mata
        if (e.getEntity() instanceof EnderDragon d && FinalRoar.active(d)) {
            if (FinalRoar.allowDamage(d, e.getSource())) e.setAmount(100000f);
            else e.setCanceled(true);
            return;
        }
        var tags = e.getEntity().getTags();
        // Chimera Blaze puede ir bajo tierra: sin asfixia
        if (tags.contains(BlazeFlight.TAG_BOSS) && e.getSource().is(DamageTypes.IN_WALL)) e.setCanceled(true);
        // RAID: el sonic boom del warden de la oleada 5 (tag dke.rbw) hace la mitad de dano
        if (e.getSource().is(DamageTypes.SONIC_BOOM) && e.getSource().getEntity() != null
                && e.getSource().getEntity().getTags().contains("dke.rbw")) e.setAmount(e.getAmount() * 0.5f);
    }

    private static void onDeath(LivingDeathEvent e) {
        if (e.getEntity() instanceof EnderDragon d && FinalRoar.active(d)) FinalRoar.end(d);
    }

    private static void onLeave(EntityLeaveLevelEvent e) {
        if (!e.getLevel().isClientSide() && e.getEntity() instanceof EnderDragon d && FinalRoar.active(d)) FinalRoar.end(d);
    }

    // ============================================================================================ isla y estado

    private static void onServerTick(ServerTickEvent.Post e) {
        MinecraftServer server = e.getServer();
        ServerLevel end = server.getLevel(Level.END);
        if (end == null) return;
        Garden.tick(end);
        FireTrail.tick(end);
        if (server.getTickCount() % 20 == 0) ArenaGuard.tick(end);
    }
}
