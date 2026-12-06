package com.yungnickyoung.minecraft.betterendisland.dpb;

import net.minecraft.world.damagesource.DamageTypes;
import net.minecraft.world.entity.monster.warden.Warden;
import net.neoforged.bus.api.SubscribeEvent;
import net.neoforged.neoforge.event.entity.living.LivingIncomingDamageEvent;

/**
 * DPB edition: halves the Sonic Boom damage of the Set of Fools raid warden only
 * (the warden summoned by the Dragon Prime Battle datapack with the tag "dke.rbw").
 * Every other warden stays vanilla.
 */
public final class RaidWardenSonicBoom {
    public static final String TAG = "dke.rbw";

    private RaidWardenSonicBoom() {}

    @SubscribeEvent
    public static void onIncomingDamage(LivingIncomingDamageEvent event) {
        if (!event.getSource().is(DamageTypes.SONIC_BOOM)) return;
        if (event.getSource().getEntity() instanceof Warden warden && warden.getTags().contains(TAG)) {
            event.setAmount(event.getAmount() * 0.5F);
        }
    }
}
