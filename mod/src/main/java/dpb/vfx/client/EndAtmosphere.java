package dpb.vfx.client;

import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.FogRenderer;
import net.minecraft.core.particles.DustParticleOptions;
import net.minecraft.core.particles.ParticleTypes;
import net.minecraft.util.RandomSource;
import net.minecraft.world.entity.boss.enderdragon.EnderDragon;
import net.minecraft.world.level.Level;
import net.minecraft.world.level.material.FogType;
import net.neoforged.neoforge.client.event.ClientTickEvent;
import net.neoforged.neoforge.client.event.ViewportEvent;
import net.neoforged.neoforge.common.NeoForge;
import org.joml.Vector3f;

/** Ambiente del End (DPB 1.0): niebla morada, agua morada por dentro y, en el jardin tranquilo (sin dragon), particulas sueltas. */
public final class EndAtmosphere {
    private static final DustParticleOptions MOTE = new DustParticleOptions(new Vector3f(0.75f, 0.45f, 1f), 0.8f);
    private static boolean calm;

    private EndAtmosphere() {}

    public static void init() {
        NeoForge.EVENT_BUS.addListener(EndAtmosphere::onFogColor);
        NeoForge.EVENT_BUS.addListener(EndAtmosphere::onFog);
        NeoForge.EVENT_BUS.addListener(EndAtmosphere::onTick);
        NeoForge.EVENT_BUS.addListener(EndAtmosphere::onRenderMob);
    }

    private static boolean inEnd() {
        var l = Minecraft.getInstance().level;
        return l != null && l.dimension() == Level.END;
    }

    private static void onFogColor(ViewportEvent.ComputeFogColor e) {
        if (!inEnd()) return;
        if (e.getCamera().getFluidInCamera() == FogType.WATER) { e.setRed(0.30f); e.setGreen(0.08f); e.setBlue(0.48f); return; }
        if (e.getCamera().getFluidInCamera() != FogType.NONE) return;
        e.setRed(Math.max(e.getRed(), 0.16f)); e.setGreen(Math.max(e.getGreen(), 0.05f)); e.setBlue(Math.max(e.getBlue(), 0.24f));
    }

    /** Neblina suave: empieza a un tercio de la distancia de vision. */
    private static void onFog(ViewportEvent.RenderFog e) {
        if (!inEnd() || e.getType() != FogType.NONE || e.getMode() != FogRenderer.FogMode.FOG_TERRAIN) return;
        e.setNearPlaneDistance(e.getFarPlaneDistance() * 0.3f);
        e.setFarPlaneDistance(e.getFarPlaneDistance() * 0.95f);
        e.setCanceled(true);
    }

    /** Los mobs de efecto invisibles no dibujan nada (ni el aura de creeper cargado, ni el contorno del brillo del shulker del ojo de los descansos). */
    private static void onRenderMob(net.neoforged.neoforge.client.event.RenderLivingEvent.Pre<?, ?> e) {
        var en = e.getEntity();
        if (en.isInvisible() && !(en instanceof net.minecraft.world.entity.player.Player) && inEnd()
                && (en instanceof net.minecraft.world.entity.monster.Creeper || en instanceof net.minecraft.world.entity.monster.Shulker
                    || net.minecraft.core.registries.BuiltInRegistries.ENTITY_TYPE.getKey(en.getType()).getPath().equals("mutant_creeper")))
            e.setCanceled(true);
    }

    private static void onTick(ClientTickEvent.Post e) {
        Minecraft mc = Minecraft.getInstance();
        if (mc.isPaused() || mc.player == null || !inEnd()) return;
        var l = mc.level;
        var p = mc.player;
        if (p.getX() * p.getX() + p.getZ() * p.getZ() > 220 * 220) return;
        if (l.getGameTime() % 20 == 0)
            calm = l.getEntitiesOfClass(EnderDragon.class, p.getBoundingBox().inflate(400)).isEmpty();
        if (!calm) return;
        RandomSource r = l.random;
        for (int i = 0; i < 2; i++) {
            double x = p.getX() + (r.nextDouble() - 0.5) * 40, y = p.getY() + (r.nextDouble() - 0.3) * 14, z = p.getZ() + (r.nextDouble() - 0.5) * 40;
            switch (r.nextInt(4)) {
                case 0 -> l.addParticle(ParticleTypes.END_ROD, x, y, z, 0, 0.015, 0);
                case 1 -> l.addParticle(ParticleTypes.PORTAL, x, y, z, 0, 0.1, 0);
                default -> l.addParticle(MOTE, x, y, z, 0, 0.02, 0);
            }
        }
    }
}
