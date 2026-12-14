package dpb.vfx.client;

import java.util.ArrayList;
import java.util.List;
import java.util.function.Consumer;

import net.minecraft.client.Minecraft;
import net.minecraft.world.level.Level;
import net.neoforged.neoforge.client.event.ClientTickEvent;
import net.neoforged.neoforge.client.event.RenderGuiEvent;
import net.neoforged.neoforge.client.event.RenderLevelStageEvent;
import net.neoforged.neoforge.common.NeoForge;

/**
 * DPB mod 1.0.25: repartidor unico de los eventos de cliente de DPB (tick, render del mundo y GUI). Cada modulo de
 * vfx.client se apunta aqui en vez de en el bus; el repartidor solo los llama en el End, 40 ticks despues de salir
 * (para que apaguen musica y efectos) y 200 ticks despues de cada paquete de VFX (/dpbvfx fuera del End). Fuera de
 * eso no se ejecuta nada de DPB en el cliente. Sin mundo (menu) llama una vez a los ticks para que vacien sus listas.
 * Ejecutor: cliente. Forzar: entrar al End o mandar cualquier /dpbvfx.
 */
public final class ClientHub {
    private ClientHub() {}

    private static final List<Consumer<ClientTickEvent.Post>> TICKS = new ArrayList<>();
    private static final List<Consumer<RenderLevelStageEvent>> RENDERS = new ArrayList<>();
    private static final List<Consumer<RenderGuiEvent.Post>> GUIS = new ArrayList<>();
    private static int grace, ping;
    private static boolean live, cleared;

    // DPB mod 1.0.25: apuntarse al tick / render / GUI del repartidor / ejecutor: init de cada modulo / forzar: arrancar el cliente
    static void tick(Consumer<ClientTickEvent.Post> c) { TICKS.add(c); }
    static void render(Consumer<RenderLevelStageEvent> c) { RENDERS.add(c); }
    static void gui(Consumer<RenderGuiEvent.Post> c) { GUIS.add(c); }

    // DPB mod 1.0.25: registra los 3 unicos listeners de DPB en el bus / ejecutor: DragonPrimeBattle (solo cliente) / forzar: arrancar el cliente
    public static void init() {
        NeoForge.EVENT_BUS.addListener(ClientHub::onTick);
        NeoForge.EVENT_BUS.addListener(ClientHub::onRender);
        NeoForge.EVENT_BUS.addListener(ClientHub::onGui);
    }

    // DPB mod 1.0.25: si DPB corre ahora en el cliente / ejecutor: cualquier modulo de cliente / forzar: entrar al End
    public static boolean live() { return live; }

    // DPB mod 1.0.25: llega un paquete de VFX: mantiene vivo el repartidor 200 ticks / ejecutor: handlers de red (hilo del cliente) / forzar: /dpbvfx
    public static void ping() { ping = 200; live = true; }

    // DPB mod 1.0.25: decide si DPB corre este tick y llama a los ticks de los modulos / ejecutor: ClientTickEvent.Post / forzar: entrar al End
    private static void onTick(ClientTickEvent.Post e) {
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) {
            live = false; grace = 0; ping = 0;
            if (!cleared) { cleared = true; for (var c : TICKS) c.accept(e); }
            return;
        }
        cleared = false;
        if (mc.level.dimension() == Level.END) grace = 40; else if (grace > 0) grace--;
        if (ping > 0) ping--;
        live = grace > 0 || ping > 0;
        if (live) for (var c : TICKS) c.accept(e);
    }

    // DPB mod 1.0.25: render del mundo de los modulos, solo si DPB esta vivo / ejecutor: RenderLevelStageEvent / forzar: entrar al End
    private static void onRender(RenderLevelStageEvent e) {
        if (live) for (var c : RENDERS) c.accept(e);
    }

    // DPB mod 1.0.25: capas de GUI de los modulos, solo si DPB esta vivo / ejecutor: RenderGuiEvent.Post / forzar: entrar al End
    private static void onGui(RenderGuiEvent.Post e) {
        if (live) for (var c : GUIS) c.accept(e);
    }
}
