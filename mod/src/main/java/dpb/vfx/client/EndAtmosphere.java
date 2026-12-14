package dpb.vfx.client;

import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.FogRenderer;
import net.minecraft.util.Mth;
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

/** Ambiente del End (DPB 1.0): niebla morada (1.0.2g: solo en la raid y la Chaos Prison, se apaga despacio al liberarse el dragon: fog), agua morada por dentro y, en el jardin tranquilo (sin dragon), particulas sueltas. */
public final class EndAtmosphere {
    private static final DustParticleOptions MOTE = new DustParticleOptions(new Vector3f(0.75f, 0.45f, 1f), 0.8f);
    private static boolean calm;
    /** 1.0.2g: fuerza de la niebla morada (0..1), a donde va y cuanto sube/baja por tick. */
    private static float fogK, fogTo, fogStep = 1f;

    /** 1.0.2g: la niebla morada va hacia "to" en "ticks" ticks (lo mandan las funciones con /dpbvfx fog). */
    static void fog(float to, int ticks) {
        fogTo = Mth.clamp(to, 0f, 1f);
        fogStep = Math.max(1e-3f, Math.abs(fogTo - fogK) / Math.max(1, ticks));
    }

    /** 1.0.3: cielo limpio (Prime): sin niebla morada y la niebla del End lejos, se ve la skybox tal cual. */
    private static boolean clear;

    static void clear(boolean on) {
        clear = on;
        if (on) { fogK = fogTo = 0; }
    }

    private EndAtmosphere() {}

    public static void init() {
        NeoForge.EVENT_BUS.addListener(EndAtmosphere::onFogColor);
        NeoForge.EVENT_BUS.addListener(EndAtmosphere::onFog);
        ClientHub.tick(EndAtmosphere::onTick);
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
        if (fogK <= 0.001f) return;
        e.setRed(Mth.lerp(fogK, e.getRed(), Math.max(e.getRed(), 0.16f)));
        e.setGreen(Mth.lerp(fogK, e.getGreen(), Math.max(e.getGreen(), 0.05f)));
        e.setBlue(Mth.lerp(fogK, e.getBlue(), Math.max(e.getBlue(), 0.24f)));
    }

    /** Neblina suave: empieza a un tercio de la distancia de vision. */
    private static void onFog(ViewportEvent.RenderFog e) {
        if (!inEnd() || e.getType() != FogType.NONE) return;
        if (clear) {   // 1.0.3: niebla del terreno solo en el borde de la vista y nada en el cielo
            e.setNearPlaneDistance(e.getFarPlaneDistance() * 0.95f);
            e.setFarPlaneDistance(e.getFarPlaneDistance() * 1.5f);
            e.setCanceled(true);
            return;
        }
        // DPB mod 1.0.57: sin niebla morada (Chaos Prison y Prime) tampoco queda la niebla espesa de la barra del dragon de vanilla
        // (create_world_fog): niebla normal solo en el borde de la vista y cielo limpio / ejecutor: cliente / forzar: /dpbvfx fog 0 1
        if (fogK <= 0.001f) {
            float rd = Minecraft.getInstance().gameRenderer.getRenderDistance();
            if (e.getMode() == FogRenderer.FogMode.FOG_SKY) { e.setNearPlaneDistance(0); e.setFarPlaneDistance(rd); }
            else { e.setNearPlaneDistance(rd - Mth.clamp(rd / 10f, 4f, 64f)); e.setFarPlaneDistance(rd); }
            e.setCanceled(true);
            return;
        }
        if (e.getMode() != FogRenderer.FogMode.FOG_TERRAIN) return;
        float far = e.getFarPlaneDistance();
        e.setNearPlaneDistance(e.getNearPlaneDistance() + (far * 0.3f - e.getNearPlaneDistance()) * fogK);
        e.setFarPlaneDistance(far * (1f - 0.05f * fogK));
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
        if (mc.level == null) { fogK = fogTo = 0; clear = false; }
        if (!mc.isPaused()) fogK += Mth.clamp(fogTo - fogK, -fogStep, fogStep);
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
