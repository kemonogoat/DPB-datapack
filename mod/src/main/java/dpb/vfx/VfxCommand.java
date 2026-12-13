package dpb.vfx;

import com.mojang.brigadier.CommandDispatcher;
import com.mojang.brigadier.arguments.FloatArgumentType;
import com.mojang.brigadier.arguments.IntegerArgumentType;
import com.mojang.brigadier.arguments.StringArgumentType;
import com.mojang.brigadier.builder.RequiredArgumentBuilder;
import com.mojang.brigadier.context.CommandContext;
import com.mojang.brigadier.exceptions.CommandSyntaxException;
import com.mojang.brigadier.exceptions.SimpleCommandExceptionType;
import net.minecraft.commands.CommandSourceStack;
import net.minecraft.commands.Commands;
import net.minecraft.commands.arguments.EntityArgument;
import net.minecraft.commands.arguments.coordinates.Vec3Argument;
import net.minecraft.network.chat.Component;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.util.Mth;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.network.PacketDistributor;

/**
 * Efectos visuales al estilo Fancy VFX (renderizados por el mod en el cliente, sin particulas vanilla):
 * /dpbvfx trail <entidades> <color> <ancho> <largo> <orbe>   estela brillante pegada a la entidad (+ orbe de luz en la cabeza)
 * /dpbvfx untrail <entidades>
 * /dpbvfx beam <desde> <hasta> <color> <ancho> <vida>
 * /dpbvfx beamto <desde> <entidad> <color> <ancho> <vida>     rayo hasta la posicion de una entidad (p. ej. un marcador)
 * /dpbvfx shells <pos> <color> <cantidad> <velocidad> <vida>   casquillos rectangulares que salen despedidos, caen, rebotan en el suelo y desaparecen
 * /dpbvfx sprite <pos> <textura> <color> <fotogramas> <tam_ini> <tam_fin> <vida> <modo>
 *     textura = assets/dpb_ai/textures/vfx/<textura>.png (fotogramas en tira vertical, puede venir del resourcepack);
 *     modo: face (de cara a la camara), flat (plano en el suelo), face_alpha / flat_alpha (mezcla normal en vez de aditiva),
 *     dir / dir_alpha (2.3.0: fijo en el mundo, perpendicular al giro del ejecutor y de cara a quien lo mira de frente; giro al azar)
 * /dpbvfx impact <pos> <color> <tamano> <vida>    (2.4.0) impacto 3D: rayos gruesos que se estrechan, en cono contra el giro
 *     del ejecutor (hacia quien dispara) + rayitas que salen despedidas; se ve desde cualquier lado
 * /dpbvfx muzzle <pos> <color> <tamano> <vida>    (2.5.0) fogonazo 3D de arma: lenguas de fuego en cono hacia el giro del ejecutor
 * /dpbvfx comet <entidad> <tamano>                (2.5.0; 2.6.0: textura de gota drop/drop_head) bola de fuego + humo negro + rayitas; se quita sola al morir la entidad
 * /dpbvfx blastwave <pos> <tamano>                (2.5.0) explosion: destello plano, 3 ondas, bolitas, humo negro, chispas, llamitas en el suelo
 * /dpbvfx snowto <desde> <entidad> <cantidad> <vida>   (3.0.0) bolitas de nieve pixeladas que caen despacio a lo largo de un rayo
 * /dpbvfx aura <entidades> <textura> <color> <tamano> <vida>   (3.1.0) aura animada (textura en tira, suave) que sigue a la entidad
 * /dpbvfx sonic <entidades> <tamano>          (3.1.0) proyectil sonoro: bola cian pixelada + linea blanca + ondas sculk
 * /dpbvfx sonicburst <pos> <tamano>           (3.1.0) estrella cian + ondas + rayitas (disparo e impacto de SONIC)
 * /dpbvfx snowfall <entidades> <vida>         (3.1.0) nevada suave que cae debajo de la entidad
 * /dpbvfx firering <centro> <radio> <alto> <color> <vida>   (DPB 1.0) muro de llamas estiradas alrededor del centro (anillo de
 *     fuego de Set of Fools); mandarlo cada segundo con vida algo mayor lo mantiene encendido y al dejar de mandarlo se apaga
 * /dpbvfx spin <entidades> <disk|wheel|tornado|tornado_warn|eye|eyewheel> <radio> <color> <vida>   (DPB 1.0; 1.0.20: eye y eyewheel del eye dash) aro brillante que gira con la entidad, estelas y
 *     chispas; tornado = embudo de cintas que giran, escombros y polvo (radio = el de captura); tornado_warn = aviso en el suelo
 * /dpbvfx lightbeam <entidades> <color> <ancho> <abajo> <arriba> <vida>   (DPB 1.0) haz de luz que sigue a la entidad, sacude la camara cerca
 * /dpbvfx auraboost <dragon> <ticks>   (DPB 1.0) intensifica el aura del dragon un momento (picados fuertes)
 * /dpbvfx laser <entidad> <pos> <color> <ancho> <vida>   (DPB 1.0) laser desde la entidad; el final persigue el punto con retraso
 * /dpbvfx sigil <pos> <color> <radio> <vida>   (DPB 1.0) inscripcion pixelada en el suelo con resplandor (aparicion de los mobs de la raid)
 * /dpbvfx raid shot <desde> <hasta> <color> | fall <desde> <hasta> <color> | hit <pos> <color> <tamano>   (1.0.12) aparicion de los
 *     mobs de la raid: chispa que vuela a 8 bloques por tick, rayo que cae en 4 ticks e impacto en el suelo
 * /dpbvfx flash <pos> <color> <tamano> <vida>
 * /dpbvfx ring <pos> <color> <tamano> <vida>
 * /dpbvfx smoke <pos> <color> <tamano> <cantidad> <vida>
 * /dpbvfx sparks <pos> <color> <cantidad> <velocidad> <vida>
 * /dpbvfx burst <pos> <color> <tamano>                        explosion: destello + anillo + humo + chispas
 * /dpbvfx puff <estilo> <pos> <dx> <dy> <dz> <velocidad> <cantidad> <tamano> <color>   (DPB mod 1.0.23) sustituto de "particle" con
 *     sprites del mod, misma dispersion/velocidad/cantidad (cantidad 0 = una con direccion dx dy dz * velocidad). Estilos: glow (polvo),
 *     spark, star, flame, soul, smoke, shard (trozos de bloque que caen), portal, flash, boom, sonic. color: RRGGBB o [r,g,b] (0..1).
 * /dpbvfx shape <estilo> <tamano> <suelo 0|1|2> <color> <x,y,z[,dx,dy,dz,vel,n]>...   (DPB mod 1.0.24) figura entera de un golpe (lo
 *     genera kit/tools/gen_shape.py desde las lineas "particle"): puntos relativos a la posicion de ejecucion; suelo 1/2 = la y del punto
 *     se mide desde la superficie (como "positioned over motion_blocking" / "_no_leaves").
 * /dpbvfx lines <spear|drop|mark|hex|ring|implode|blast|wave|nova|tbeam|xcut|sqboom|inkx|charge|crown|zap|atom|uiring|flare|eye> <pos> <a> <b> <color> <vida>   (DPB mod 1.0.28) VFX de
 *     lineas de GOLDEN SPEAR, FISSION y el laser de TRU.E (vfx.client.AttackLines)
 * /dpbvfx orb <clave> <star|bubble|vortex|wisp|burst|off> <pos> <color> <tamano> <vida> <intensidad>   (DPB mod 1.0.42) orbe de
 *     vfx.client.OrbFx en la posicion; si se ejecuta "as" una entidad la sigue (pos.y - su y = altura). vida 0 = siempre; off lo apaga
 * color: hex RRGGBB (con o sin #). vida y largo en ticks.
 */
public final class VfxCommand {
    private static final SimpleCommandExceptionType BAD_COLOR = new SimpleCommandExceptionType(Component.literal("dpbvfx: color hex RRGGBB"));

    private VfxCommand() {}

    private static RequiredArgumentBuilder<CommandSourceStack, String> color() { return Commands.argument("color", StringArgumentType.word()); }
    private static RequiredArgumentBuilder<CommandSourceStack, Float> f(String n) { return Commands.argument(n, FloatArgumentType.floatArg(0, 512)); }
    private static RequiredArgumentBuilder<CommandSourceStack, Integer> i(String n) { return Commands.argument(n, IntegerArgumentType.integer(0, 2000)); }

    public static void register(CommandDispatcher<CommandSourceStack> d) {
        d.register(Commands.literal("dpbvfx").requires(s -> s.hasPermission(2))
            .then(Commands.literal("trail").then(Commands.argument("targets", EntityArgument.entities())
                .then(color().then(f("width").then(i("length").then(f("orb").executes(c -> {
                    int n = 0;
                    for (Entity e : EntityArgument.getEntities(c, "targets")) {
                        send(c, e.position(), new VfxPayload(VfxPayload.TRAIL, e.getId(), 0, 0, 0, 0, 0, 0, col(c),
                                FloatArgumentType.getFloat(c, "width"), Math.min(80, IntegerArgumentType.getInteger(c, "length")), 0,
                                FloatArgumentType.getFloat(c, "orb")), true);
                        n++;
                    }
                    return n;
                })))))))
            // DPB mod 1.0.2g: /dpbvfx firetrail <entidades> <vida>: cinta de fuego morado que sigue el camino de la entidad por el suelo (como el aura del Final Roar); repetirlo alarga la vida
            // 1.0.2g: tamano opcional (1 = normal; 2 = doble de larga y alta y con mas grosor)
            .then(Commands.literal("firetrail").then(Commands.argument("targets", EntityArgument.entities()).then(i("life").executes(c -> fireTrail(c, 1f))
                .then(f("size").executes(c -> fireTrail(c, FloatArgumentType.getFloat(c, "size")))))))
            // DPB mod 1.0.2g: /dpbvfx groundring <entidades> <color> <radio> <vida>: anillo pixelado en el suelo bajo la entidad (aviso de por donde sale un ataque); repetirlo lo mantiene
            // DPB mod 1.0.2g: /dpbvfx fog <0..1> <ticks>: niebla morada del End (1 = raid y Chaos Prison) que llega a ese valor en esos ticks
            .then(Commands.literal("fog").then(Commands.argument("level", FloatArgumentType.floatArg(0, 1)).then(i("ticks").executes(c -> send(c, Vec3.ZERO,
                    new VfxPayload(VfxPayload.FOG, 0, 0, 0, 0, 0, 0, 0, 0, FloatArgumentType.getFloat(c, "level"), IntegerArgumentType.getInteger(c, "ticks"), 0, 0), true)))))
            // DPB mod 1.0.2h: /dpbvfx pillar <entidades> <color>: pilar de luz de 500 bloques en lugar del beacon (el item del display se
            // vacia: no se ve el modelo) con chispas de corte en el suelo; repetirlo cada tick lo mantiene
            .then(Commands.literal("pillar").then(Commands.argument("targets", EntityArgument.entities()).then(color().executes(c -> {
                int n = 0;
                for (Entity e : EntityArgument.getEntities(c, "targets")) {
                    if (e instanceof net.minecraft.world.entity.Display.ItemDisplay idp && !idp.getSlot(0).get().isEmpty())
                        idp.getSlot(0).set(net.minecraft.world.item.ItemStack.EMPTY);
                    send(c, e.position(), new VfxPayload(VfxPayload.PILLAR, e.getId(), e.getX(), e.getY(), e.getZ(), 0, 0, 0, col(c), 0, 4, 0, 0), false);
                    n++;
                }
                return n;
            }))))
            .then(Commands.literal("groundring").then(Commands.argument("targets", EntityArgument.entities()).then(color().then(f("radius").then(i("life").executes(c -> {
                int n = 0;
                for (Entity e : EntityArgument.getEntities(c, "targets")) {
                    // 1.0.5: con la posicion: los marcadores no existen en el cliente y su anillo no se veia nunca
                    send(c, e.position(), new VfxPayload(VfxPayload.GROUNDRING, e.getId(), e.getX(), e.getY(), e.getZ(), 0, 0, 0, col(c), FloatArgumentType.getFloat(c, "radius"),
                            IntegerArgumentType.getInteger(c, "life"), 0, 0), false);
                    n++;
                }
                return n;
            }))))))
            .then(Commands.literal("untrail").then(Commands.argument("targets", EntityArgument.entities()).executes(c -> {
                int n = 0;
                for (Entity e : EntityArgument.getEntities(c, "targets")) {
                    send(c, e.position(), new VfxPayload(VfxPayload.UNTRAIL, e.getId(), 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0), true);
                    n++;
                }
                return n;
            })))
            .then(Commands.literal("beam").then(Commands.argument("from", Vec3Argument.vec3(false)).then(Commands.argument("to", Vec3Argument.vec3(false))
                .then(color().then(f("width").then(i("life").executes(c -> {
                    Vec3 a = Vec3Argument.getVec3(c, "from"), b = Vec3Argument.getVec3(c, "to");
                    return send(c, a, new VfxPayload(VfxPayload.BEAM, 0, a.x, a.y, a.z, b.x, b.y, b.z, col(c),
                            FloatArgumentType.getFloat(c, "width"), IntegerArgumentType.getInteger(c, "life"), 0, 0), false);
                })))))))
            .then(Commands.literal("beamto").then(Commands.argument("from", Vec3Argument.vec3(false)).then(Commands.argument("target", EntityArgument.entity())
                .then(color().then(f("width").then(i("life").executes(c -> {
                    Vec3 a = Vec3Argument.getVec3(c, "from"), b = EntityArgument.getEntity(c, "target").position();
                    return send(c, a, new VfxPayload(VfxPayload.BEAM, 0, a.x, a.y, a.z, b.x, b.y, b.z, col(c),
                            FloatArgumentType.getFloat(c, "width"), IntegerArgumentType.getInteger(c, "life"), 0, 0), false);
                })))))))
            // laser que sale de una entidad (torre) hacia un punto; el cliente lleva el final hacia el punto con retraso
            .then(Commands.literal("laser").then(Commands.argument("source", EntityArgument.entity()).then(Commands.argument("to", Vec3Argument.vec3(false))
                .then(color().then(f("width").then(i("life").executes(c -> {
                    Entity e = EntityArgument.getEntity(c, "source");
                    Vec3 b = Vec3Argument.getVec3(c, "to");
                    return send(c, e.position(), new VfxPayload(VfxPayload.LASER, e.getId(), 0, 0, 0, b.x, b.y, b.z, col(c),
                            FloatArgumentType.getFloat(c, "width"), IntegerArgumentType.getInteger(c, "life"), 0, 0), false);
                })))))))
            .then(Commands.literal("snowto").then(Commands.argument("from", Vec3Argument.vec3(false)).then(Commands.argument("target", EntityArgument.entity())
                .then(i("count").then(i("life").executes(c -> {
                    Vec3 a = Vec3Argument.getVec3(c, "from"), b = EntityArgument.getEntity(c, "target").position();
                    return send(c, a, new VfxPayload(VfxPayload.SNOW, 0, a.x, a.y, a.z, b.x, b.y, b.z, 0xFFFFFF, 1f,
                            IntegerArgumentType.getInteger(c, "life"), Math.min(300, IntegerArgumentType.getInteger(c, "count")), 0f), false);
                }))))))
            .then(Commands.literal("muzzle").then(Commands.argument("pos", Vec3Argument.vec3(false)).then(color().then(f("size").then(i("life").executes(c -> {
                Vec3 p = Vec3Argument.getVec3(c, "pos");
                Vec3 dv = Vec3.directionFromRotation(c.getSource().getRotation());
                return send(c, p, new VfxPayload(VfxPayload.MUZZLE, 0, p.x, p.y, p.z, dv.x, dv.y, dv.z, col(c),
                        FloatArgumentType.getFloat(c, "size"), IntegerArgumentType.getInteger(c, "life"), 0, 0), false);
            }))))))
            // DPB mod 1.0.5: [color] opcional: con un color distinto del naranja la bola de fuego es morada (Bilinear/Trilinear)
            .then(Commands.literal("comet").then(Commands.argument("targets", EntityArgument.entities()).then(f("size").executes(c -> comet(c, 0xFF8A1A))
                .then(color().executes(c -> comet(c, col(c)))))))
            // DPB mod 1.0.5: proyectiles pixelados de los blazes (estilo 0 fuego, 1 azul, 2 media luna, 3 rosa, 4 brasa) y su impacto
            .then(Commands.literal("pshot").then(Commands.argument("targets", EntityArgument.entities()).then(i("style").then(f("size").executes(c -> {
                int n = 0;
                for (Entity e : EntityArgument.getEntities(c, "targets")) {
                    // los marcadores no existen en el cliente: van con su posicion y se refrescan cada tick (vida 3)
                    boolean mk = e instanceof net.minecraft.world.entity.Marker;
                    send(c, e.position(), new VfxPayload(VfxPayload.PSHOT, e.getId(), e.getX(), e.getY(), e.getZ(), 0, 0, 0, IntegerArgumentType.getInteger(c, "style"),
                            FloatArgumentType.getFloat(c, "size"), mk ? 3 : 1200, 0, 0), true);
                    n++;
                }
                return n;
            })))))
            .then(Commands.literal("phit").then(Commands.argument("pos", Vec3Argument.vec3(false)).then(i("style").then(f("size").executes(c -> {
                Vec3 p = Vec3Argument.getVec3(c, "pos");
                return send(c, p, new VfxPayload(VfxPayload.PHIT, 0, p.x, p.y, p.z, 0, 0, 0, IntegerArgumentType.getInteger(c, "style"),
                        FloatArgumentType.getFloat(c, "size"), 1, 0, 0), false);
            })))))
            // DPB mod 1.0.5: borde rojo que late en la pantalla de los jugadores elegidos (robo de vida)
            .then(Commands.literal("drain").then(Commands.argument("targets", EntityArgument.players()).then(i("life").executes(c -> {
                int n = 0;
                for (net.minecraft.server.level.ServerPlayer pl : EntityArgument.getPlayers(c, "targets")) {
                    net.neoforged.neoforge.network.PacketDistributor.sendToPlayer(pl, new VfxPayload(VfxPayload.DRAIN, 0, 0, 0, 0, 0, 0, 0, 0xFF1A1A,
                            1f, IntegerArgumentType.getInteger(c, "life"), 0, 0));
                    n++;
                }
                return n;
            }))))
            .then(Commands.literal("aura").then(Commands.argument("targets", EntityArgument.entities()).then(Commands.argument("tex", StringArgumentType.word())
                .then(color().then(f("size").then(i("life").executes(c -> {
                    int n = 0;
                    for (Entity e : EntityArgument.getEntities(c, "targets")) {
                        send(c, e.position(), new VfxPayload(VfxPayload.AURA, e.getId(), 0, 0, 0, 0, 0, 0, col(c), FloatArgumentType.getFloat(c, "size"),
                                IntegerArgumentType.getInteger(c, "life"), 0, 0, 0f, StringArgumentType.getString(c, "tex")), true);
                        n++;
                    }
                    return n;
                })))))))
            .then(Commands.literal("sonic").then(Commands.argument("targets", EntityArgument.entities()).then(f("size").executes(c -> {
                int n = 0;
                for (Entity e : EntityArgument.getEntities(c, "targets")) {
                    send(c, e.position(), new VfxPayload(VfxPayload.SONIC, e.getId(), 0, 0, 0, 0, 0, 0, 0x4FF0E0, FloatArgumentType.getFloat(c, "size"), 6, 0, 0), true);
                    n++;
                }
                return n;
            }))))
            .then(Commands.literal("sonicburst").then(Commands.argument("pos", Vec3Argument.vec3(false)).then(f("size").executes(c -> {
                Vec3 p = Vec3Argument.getVec3(c, "pos");
                return send(c, p, new VfxPayload(VfxPayload.SONICBURST, 0, p.x, p.y, p.z, 0, 0, 0, 0x4FF0E0, FloatArgumentType.getFloat(c, "size"), 0, 0, 0), false);
            }))))
            .then(Commands.literal("snowfall").then(Commands.argument("targets", EntityArgument.entities()).then(i("life").executes(c -> {
                int n = 0;
                for (Entity e : EntityArgument.getEntities(c, "targets")) {
                    send(c, e.position(), new VfxPayload(VfxPayload.SNOWFALL, e.getId(), 0, 0, 0, 0, 0, 0, 0xFFFFFF, 1f, IntegerArgumentType.getInteger(c, "life"), 0, 0), true);
                    n++;
                }
                return n;
            }))))
            .then(Commands.literal("blastwave").then(Commands.argument("pos", Vec3Argument.vec3(false)).then(f("size").executes(c -> {
                Vec3 p = Vec3Argument.getVec3(c, "pos");
                return send(c, p, new VfxPayload(VfxPayload.BLASTWAVE, 0, p.x, p.y, p.z, 0, 0, 0, 0xFF8A1A,
                        FloatArgumentType.getFloat(c, "size"), 0, 0, 0), false);
            }))))
            .then(Commands.literal("impact").then(Commands.argument("pos", Vec3Argument.vec3(false)).then(color().then(f("size").then(i("life").executes(c -> {
                Vec3 p = Vec3Argument.getVec3(c, "pos");
                Vec3 dv = Vec3.directionFromRotation(c.getSource().getRotation());
                return send(c, p, new VfxPayload(VfxPayload.IMPACT, 0, p.x, p.y, p.z, dv.x, dv.y, dv.z, col(c),
                        FloatArgumentType.getFloat(c, "size"), IntegerArgumentType.getInteger(c, "life"), 0, 0), false);
            }))))))
            .then(Commands.literal("sprite").then(Commands.argument("pos", Vec3Argument.vec3(false)).then(Commands.argument("tex", StringArgumentType.word())
                .then(color().then(i("frames").then(f("from").then(f("to").then(i("life").then(Commands.argument("mode", StringArgumentType.word()).executes(c -> {
                    Vec3 p = Vec3Argument.getVec3(c, "pos");
                    String mode = StringArgumentType.getString(c, "mode");
                    int m = switch (mode) { case "flat" -> 1; case "face_alpha" -> 2; case "flat_alpha" -> 3; case "dir" -> 4; case "dir_alpha" -> 5; default -> 0; };
                    Vec3 dv = Vec3.directionFromRotation(c.getSource().getRotation());
                    String tex = StringArgumentType.getString(c, "tex").toLowerCase(java.util.Locale.ROOT).replaceAll("[^a-z0-9_]", "");
                    return send(c, p, new VfxPayload(VfxPayload.SPRITE, 0, p.x, p.y, p.z, dv.x, dv.y, dv.z, col(c), FloatArgumentType.getFloat(c, "from"),
                            IntegerArgumentType.getInteger(c, "life"), Math.max(1, IntegerArgumentType.getInteger(c, "frames")), m,
                            FloatArgumentType.getFloat(c, "to"), tex), false);
                }))))))))))
            .then(Commands.literal("shells").then(Commands.argument("pos", Vec3Argument.vec3(false)).then(color().then(i("count").then(f("speed").then(i("life").executes(c -> {
                Vec3 p = Vec3Argument.getVec3(c, "pos");
                return send(c, p, new VfxPayload(VfxPayload.SHELLS, 0, p.x, p.y, p.z, 0, 0, 0, col(c), 0,
                        IntegerArgumentType.getInteger(c, "life"), IntegerArgumentType.getInteger(c, "count"), FloatArgumentType.getFloat(c, "speed")), false);
            })))))))
            .then(simple("flash", VfxPayload.FLASH))
            // 1.0.12: aparicion de los mobs de la raid (RaidFx)
            .then(Commands.literal("raid")
                .then(raidLine("shot", 0)).then(raidLine("fall", 1))
                .then(Commands.literal("hit").then(Commands.argument("pos", Vec3Argument.vec3(false)).then(color().then(f("size").executes(c -> {
                    Vec3 p = Vec3Argument.getVec3(c, "pos");
                    return send(c, p, new VfxPayload(VfxPayload.RAIDFX, 0, p.x, p.y, p.z, p.x, p.y, p.z, col(c), FloatArgumentType.getFloat(c, "size"), 0, 2, 0), false);
                }))))))
            .then(simple("ring", VfxPayload.RING))
            .then(simple("sigil", VfxPayload.SIGIL))
            .then(Commands.literal("smoke").then(Commands.argument("pos", Vec3Argument.vec3(false)).then(color().then(f("size").then(i("count").then(i("life").executes(c -> {
                Vec3 p = Vec3Argument.getVec3(c, "pos");
                return send(c, p, new VfxPayload(VfxPayload.SMOKE, 0, p.x, p.y, p.z, 0, 0, 0, col(c), FloatArgumentType.getFloat(c, "size"),
                        IntegerArgumentType.getInteger(c, "life"), Math.min(200, IntegerArgumentType.getInteger(c, "count")), 0), false);
            })))))))
            .then(Commands.literal("sparks").then(Commands.argument("pos", Vec3Argument.vec3(false)).then(color().then(i("count").then(f("speed").then(i("life").executes(c -> {
                Vec3 p = Vec3Argument.getVec3(c, "pos");
                return send(c, p, new VfxPayload(VfxPayload.SPARKS, 0, p.x, p.y, p.z, 0, 0, 0, col(c), 1f,
                        IntegerArgumentType.getInteger(c, "life"), Math.min(300, IntegerArgumentType.getInteger(c, "count")), FloatArgumentType.getFloat(c, "speed")), false);
            })))))))
            .then(Commands.literal("firering").then(Commands.argument("pos", Vec3Argument.vec3(false)).then(f("radius").then(f("height")
                .then(color().then(i("life").executes(c -> {
                    Vec3 at = Vec3Argument.getVec3(c, "pos");
                    return send(c, at, new VfxPayload(VfxPayload.FIRERING, 0, at.x, at.y, at.z, 0, 0, 0, col(c),
                            FloatArgumentType.getFloat(c, "radius"), IntegerArgumentType.getInteger(c, "life"), 0, 0,
                            FloatArgumentType.getFloat(c, "height"), ""), true);
                })))))))
            // zona donde va a caer un ataque: se rellena desde el centro y al llenarse cae (life = ticks hasta el impacto)
            .then(Commands.literal("zone").then(Commands.argument("pos", Vec3Argument.vec3(false)).then(f("radius").then(color().then(i("life").executes(c -> {
                Vec3 at = Vec3Argument.getVec3(c, "pos");
                return send(c, at, new VfxPayload(VfxPayload.ZONE, 0, at.x, at.y, at.z, 0, 0, 0, col(c),
                        FloatArgumentType.getFloat(c, "radius"), IntegerArgumentType.getInteger(c, "life"), 0, 0, 0f, ""), false);
            }))))))
            .then(Commands.literal("zonerect").then(Commands.argument("pos", Vec3Argument.vec3(false)).then(f("halfx").then(f("halfz").then(color().then(i("life").executes(c -> {
                Vec3 at = Vec3Argument.getVec3(c, "pos");
                return send(c, at, new VfxPayload(VfxPayload.ZONE, 0, at.x, at.y, at.z, 0, 0, 0, col(c),
                        FloatArgumentType.getFloat(c, "halfx"), IntegerArgumentType.getInteger(c, "life"), 0, 0, FloatArgumentType.getFloat(c, "halfz"), ""), false);
            })))))))
            // marco de luz de una caja (o de un plano si un lado mide 0): bordes de Bilinear y Trilinear
            .then(Commands.literal("frame").then(Commands.argument("from", Vec3Argument.vec3(false)).then(Commands.argument("to", Vec3Argument.vec3(false))
                .then(color().then(i("life").executes(c -> {
                    Vec3 a = Vec3Argument.getVec3(c, "from"), b = Vec3Argument.getVec3(c, "to");
                    return send(c, a.add(b).scale(0.5), new VfxPayload(VfxPayload.FRAME, 0, Math.min(a.x, b.x), Math.min(a.y, b.y), Math.min(a.z, b.z),
                            Math.max(a.x, b.x), Math.max(a.y, b.y), Math.max(a.z, b.z), col(c), 0f, IntegerArgumentType.getInteger(c, "life"), 0, 0, 0f, ""), false);
                }))))))
            // aro giratorio pegado a la entidad: disk = disco horizontal (sierra), wheel = rueda vertical en su rumbo; chispas y estelas
            .then(Commands.literal("spin").then(Commands.argument("targets", EntityArgument.entities()).then(Commands.argument("mode", StringArgumentType.word())
                .then(f("radius").then(color().then(i("life").executes(c -> {
                    String ms = StringArgumentType.getString(c, "mode");
                    int mode = switch (ms) { case "wheel" -> 1; case "tornado" -> 2; case "tornado_warn" -> 3; case "eye" -> SpinTracker.EYE; case "eyewheel" -> SpinTracker.EYEWHEEL; default -> 0; };   // 1.0.20: eye, eyewheel
                    for (Entity t : EntityArgument.getEntities(c, "targets"))
                        SpinTracker.put(t, mode, FloatArgumentType.getFloat(c, "radius"), col(c), IntegerArgumentType.getInteger(c, "life"));
                    return 1;
                })))))))
            // DPB mod 1.0.16: /dpbvfx fx <efecto> <desde> <hasta> <color> <tamano> <vida> (efectos: dpb.vfx.Fx; los que siguen a una entidad usan el ejecutor)
            .then(Commands.literal("fx").then(Commands.argument("name", StringArgumentType.word())
                .suggests((c, b) -> net.minecraft.commands.SharedSuggestionProvider.suggest(Fx.NAMES.keySet(), b))
                .then(Commands.argument("from", Vec3Argument.vec3(false)).then(Commands.argument("to", Vec3Argument.vec3(false)).then(color().then(f("size").then(i("life").executes(c -> {
                    Integer kind = Fx.NAMES.get(StringArgumentType.getString(c, "name"));
                    Entity src = c.getSource().getEntity();
                    if (kind == null || Fx.follows(kind) && src == null) return 0;
                    Vec3 a = Vec3Argument.getVec3(c, "from"), b = Vec3Argument.getVec3(c, "to");
                    if (kind == Fx.WAVE || kind == Fx.SONIC || kind == Fx.PRISON) b = b.subtract(a);   // direccion
                    if (kind == Fx.FLAME) b = Vec3.ZERO;
                    return send(c, a, Fx.payload(kind, Fx.follows(kind) ? src.getId() : 0, a, b, col(c), FloatArgumentType.getFloat(c, "size"),
                            IntegerArgumentType.getInteger(c, "life")), false);
                }))))))))
            // DPB mod 1.0.16: /dpbvfx planewave <centro> <hacia> <color> <dano>: onda de VIRTUE en el plano perpendicular a centro->hacia, con dano (dpb.ai.dragon.PlaneWave)
            .then(Commands.literal("planewave").then(Commands.argument("from", Vec3Argument.vec3(false)).then(Commands.argument("to", Vec3Argument.vec3(false)).then(color().then(f("damage").executes(c -> {
                Vec3 a = Vec3Argument.getVec3(c, "from"), b = Vec3Argument.getVec3(c, "to").subtract(a);
                dpb.ai.dragon.PlaneWave.start(a, b, FloatArgumentType.getFloat(c, "damage"));
                return send(c, a, Fx.payload(Fx.WAVE, 0, a, b, col(c), 1f, dpb.ai.dragon.PlaneWave.LIFE), false);
            }))))))
            // destello del aura del dragon (picados fuertes)
            .then(Commands.literal("auraboost").then(Commands.argument("targets", EntityArgument.entities()).then(i("ticks").executes(c -> {
                int n = 0;
                for (Entity t : EntityArgument.getEntities(c, "targets"))
                    if (t instanceof net.minecraft.world.entity.boss.enderdragon.EnderDragon dr) { DragonAura.boost(dr, IntegerArgumentType.getInteger(c, "ticks")); n++; }
                return n;
            }))))
            // haz de luz vertical muy brillante pegado a la entidad (de "below" bloques bajo ella a "above" encima); sacude la camara cerca
            .then(Commands.literal("lightbeam").then(Commands.argument("targets", EntityArgument.entities()).then(color().then(f("width").then(f("below").then(f("above")
                .then(i("life").executes(c -> {
                    for (Entity t : EntityArgument.getEntities(c, "targets"))
                        PacketDistributor.sendToPlayersInDimension((ServerLevel) t.level(), new VfxPayload(VfxPayload.LIGHTBEAM, t.getId(), 0,
                                FloatArgumentType.getFloat(c, "below"), 0, 0, FloatArgumentType.getFloat(c, "above"), 0, col(c), FloatArgumentType.getFloat(c, "width"),
                                IntegerArgumentType.getInteger(c, "life"), 0, 0));
                    return 1;
                }))))))))
            // rayo de neon: zigzag con ramas desde "height" bloques sobre pos hasta pos, parpadea y deja destello en el suelo
            .then(Commands.literal("bolt").then(Commands.argument("pos", Vec3Argument.vec3(false)).then(color().then(f("height").executes(c -> {
                Vec3 a = Vec3Argument.getVec3(c, "pos");
                return send(c, a, new VfxPayload(VfxPayload.BOLT, 0, a.x, a.y, a.z, 0, 0, 0, col(c), FloatArgumentType.getFloat(c, "height"), 14,
                        c.getSource().getLevel().getRandom().nextInt(1 << 30), 0, 0f, ""), false);
            })))))
            // DPB mod 1.0.4: /dpbvfx boltline <desde> <hasta> <color> <vida>: mini rayo de neon entre dos puntos (cables de los tridentes)
            .then(Commands.literal("boltline").then(Commands.argument("from", Vec3Argument.vec3(false)).then(Commands.argument("to", Vec3Argument.vec3(false)).then(color().then(i("life").executes(c -> {
                Vec3 a = Vec3Argument.getVec3(c, "from"), b = Vec3Argument.getVec3(c, "to");
                return send(c, a, new VfxPayload(VfxPayload.BOLT, 0, a.x, a.y, a.z, b.x, b.y, b.z, col(c), 0, IntegerArgumentType.getInteger(c, "life"),
                        c.getSource().getLevel().getRandom().nextInt(1 << 30), 1f, 0f, ""), false);
            }))))))
            // Ender Grid: red de lineas cada 5 bloques (desfase o1/o2, variante 1 = girada 45) quieta arriba "hold" ticks y cayendo "fall"
            .then(Commands.literal("grid").then(Commands.argument("offset", Vec3Argument.vec3(false)).then(f("floor").then(i("variant").then(i("hold").then(i("fall")
                .then(color().executes(c -> grid(c, false)).then(i("last").executes(c -> grid(c, IntegerArgumentType.getInteger(c, "last") == 1))))))))))
            // temblor de camara para todos los del End: fade = fuerte y se calma, ramp = crece hasta el final, quake = lento y largo
            .then(Commands.literal("shake").then(f("amp").then(i("ticks").then(Commands.argument("mode", StringArgumentType.word())
                .suggests((c, b) -> net.minecraft.commands.SharedSuggestionProvider.suggest(new String[]{"fade", "ramp", "quake"}, b)).executes(c -> {
                    String mode = StringArgumentType.getString(c, "mode");
                    int m = mode.equals("ramp") ? 1 : mode.equals("quake") ? 2 : 0;
                    PacketDistributor.sendToPlayersInDimension(c.getSource().getLevel(), new VfxPayload(VfxPayload.SHAKE, 0, 0, 0, 0, 0, 0, 0, 0,
                            FloatArgumentType.getFloat(c, "amp"), IntegerArgumentType.getInteger(c, "ticks"), m, 0));
                    return 1;
                })))))
            // camara cinematografica: enfoca a la entidad "ticks" ticks siguiendola, pasa por cada jugador y vuelve
            .then(Commands.literal("cinema").then(Commands.argument("target", EntityArgument.entity()).then(i("ticks").executes(c -> {
                Entity t = EntityArgument.getEntity(c, "target");
                PacketDistributor.sendToPlayersInDimension((ServerLevel) t.level(), new VfxPayload(VfxPayload.CINEMA, t.getId(), 0, 0, 0, 0, 0, 0, 0,
                        0f, IntegerArgumentType.getInteger(c, "ticks"), 0, 0));
                return 1;
            }))))
            // 1.0.2: camara que se pone a la altura de la entidad, la sigue "focus" ticks bajando poco a poco y vuelve a cada jugador en "back" ticks
            .then(Commands.literal("cinefollow").then(Commands.argument("target", EntityArgument.entity()).then(Commands.argument("players", EntityArgument.players())
                .then(i("focus").then(i("back").then(f("dist").then(Commands.argument("desc", FloatArgumentType.floatArg(-1, 512)).executes(c -> {   // 1.0.2g: -1 = de frente y acercandose
                    Entity t = EntityArgument.getEntity(c, "target");
                    VfxPayload p = new VfxPayload(VfxPayload.CINEMA, t.getId(), t.getX(), t.getY(), t.getZ(), 0, 0, 0, 0, IntegerArgumentType.getInteger(c, "back"),
                            IntegerArgumentType.getInteger(c, "focus"), 1, FloatArgumentType.getFloat(c, "desc"), FloatArgumentType.getFloat(c, "dist"), "");
                    for (var pl : EntityArgument.getPlayers(c, "players")) PacketDistributor.sendToPlayer(pl, p);
                    return 1;
                }))))))))
            .then(Commands.literal("cinestop").then(Commands.argument("players", EntityArgument.players()).executes(c -> {
                VfxPayload p = new VfxPayload(VfxPayload.CINEMA, 0, 0, 0, 0, 0, 0, 0, 0, 0f, 0, 2, 0f);
                for (var pl : EntityArgument.getPlayers(c, "players")) PacketDistributor.sendToPlayer(pl, p);
                return 1;
            })))
            // 1.0.2: figura de la invocacion (assets/dpb_ai/vfx_fig/<name>.txt) pegada a la entidad; fill 1 = silueta rellena
            .then(Commands.literal("figure").then(Commands.argument("target", EntityArgument.entity()).then(Commands.argument("name", StringArgumentType.word())
                .then(f("scale").then(i("fill").then(i("life").executes(c -> {
                    Entity t = EntityArgument.getEntity(c, "target");
                    return sendTo(t, new VfxPayload(VfxPayload.FIGURE, t.getId(), t.getX(), t.getY(), t.getZ(), 0, 0, 0, 0, FloatArgumentType.getFloat(c, "scale"),
                            IntegerArgumentType.getInteger(c, "life"), IntegerArgumentType.getInteger(c, "fill"), 0f, 0f, StringArgumentType.getString(c, "name")));
                })))))))
            // 1.0.2: ojo de fuego pegado a la entidad (lado "size", "life" ticks)
            .then(Commands.literal("eye").then(Commands.argument("target", EntityArgument.entity()).then(f("size").then(i("life").executes(c -> {
                Entity t = EntityArgument.getEntity(c, "target");
                return sendTo(t, new VfxPayload(VfxPayload.EYE, t.getId(), t.getX(), t.getY(), t.getZ(), 0, 0, 0, 0, FloatArgumentType.getFloat(c, "size"),
                        IntegerArgumentType.getInteger(c, "life"), 0, 0f));
            })))))
            // 1.0.2b: onda expansiva: anillos concentricos hasta "radius" (ground ya no se usa)
            // DPB mod 1.0.2h: /dpbvfx divewave <pos> <color> <radio> <vida>: onda de impacto de los dives (pixel art por el suelo con
            // cola de colores + anillo vertical que sube); solo visual: el dano y el empuje siguen en las funciones
            // DPB mod 1.0.4: [damage] opcional: la onda grande lleva el dano por toda la isla (dpb.ai.dragon.DiveWave; se esquiva saltando)
            .then(Commands.literal("divewave").then(Commands.argument("pos", Vec3Argument.vec3(false)).then(color().then(f("radius").then(i("life").executes(c -> diveWave(c, 0))
                .then(f("damage").executes(c -> diveWave(c, FloatArgumentType.getFloat(c, "damage")))))))))
            // DPB mod 1.0.3: /dpbvfx vfig <nombre> <nf>: un fotograma de las figuras de VIRTUE (puntos en dpb_vfig.txt) en la posicion y
            // giro del que lo ejecuta (los marcadores no llegan al cliente); nf 0 = sin los puntos que no salen en FURIOUS
            // DPB mod 1.0.6: DEATHSTRIKE. /dpbvfx dsline <desde> <hasta> <estilo> <ancho> <vida> y dslineto <desde> <entidad> ...:
            // estilo red|black (cinta), redground|blackground (marca pegada al suelo), redlaser|blacklaser (laser con brillo rojo/ultravioleta).
            // Repetirlo con los mismos extremos (o, en los lasers, el mismo origen) lo mantiene. /dpbvfx dskanji <pos> <tam> <vida>:
            // kanji 死 dibujado con lineas en el cielo, de cara al giro del que lo ejecuta, con dos anillos de runas.
            .then(Commands.literal("dsline").then(Commands.argument("from", Vec3Argument.vec3(false)).then(Commands.argument("to", Vec3Argument.vec3(false))
                .then(Commands.argument("style", StringArgumentType.word()).then(f("width").then(i("life").executes(c ->
                    dsLine(c, Vec3Argument.getVec3(c, "from"), Vec3Argument.getVec3(c, "to")))))))))
            .then(Commands.literal("dslineto").then(Commands.argument("from", Vec3Argument.vec3(false)).then(Commands.argument("target", EntityArgument.entity())
                .then(Commands.argument("style", StringArgumentType.word()).then(f("width").then(i("life").executes(c ->
                    dsLine(c, Vec3Argument.getVec3(c, "from"), EntityArgument.getEntity(c, "target").position()))))))))
            .then(Commands.literal("dskanji").then(Commands.argument("pos", Vec3Argument.vec3(false)).then(f("size").then(i("life").executes(c -> {
                Vec3 p = Vec3Argument.getVec3(c, "pos");
                return send(c, p, new VfxPayload(VfxPayload.DSKANJI, 0, p.x, p.y, p.z, 0, 0, 0, 0, FloatArgumentType.getFloat(c, "size"),
                        IntegerArgumentType.getInteger(c, "life"), 0, c.getSource().getRotation().y), true);
            })))))
            .then(Commands.literal("vfig").then(Commands.argument("name", StringArgumentType.word()).then(i("nf").executes(c -> {
                Vec3 p = c.getSource().getPosition();
                net.minecraft.world.phys.Vec2 r = c.getSource().getRotation();
                String n = StringArgumentType.getString(c, "name");
                return send(c, p, new VfxPayload(VfxPayload.VFIG, 0, p.x, p.y, p.z, r.y, r.x, 0, 0, 0,
                        n.endsWith("f4") || n.endsWith("g4") ? 4 : 2, IntegerArgumentType.getInteger(c, "nf"), 0f, 0f, n), false);
            }))))
            // DPB mod 1.0.3: /dpbvfx skyclear <0|1>: 1 = cielo limpio (sin niebla ni color cambiado: se ve la skybox), durante Prime
            .then(Commands.literal("skyclear").then(i("on").executes(c -> send(c, Vec3.ZERO,
                    new VfxPayload(VfxPayload.FOG, 0, 0, 0, 0, 0, 0, 0, 0, IntegerArgumentType.getInteger(c, "on"), 1, 2, 0), true))))
            .then(Commands.literal("shockwave").then(Commands.argument("pos", Vec3Argument.vec3(false)).then(Commands.argument("radius", FloatArgumentType.floatArg(0, 2048)).then(f("ground").then(i("life").executes(c -> {
                Vec3 p = Vec3Argument.getVec3(c, "pos");
                return send(c, p, new VfxPayload(VfxPayload.SHOCKWAVE, 0, p.x, p.y, p.z, 0, FloatArgumentType.getFloat(c, "ground"), 0, 0,
                        FloatArgumentType.getFloat(c, "radius"), IntegerArgumentType.getInteger(c, "life"), 0, 0f), true);
            }))))))
            // apaga con fade un tema en bucle (tex = ruta del sonido dke, p. ej. music.sof_r13) en "ticks" ticks, a todo el End
            .then(Commands.literal("musicfade").then(Commands.argument("sound", StringArgumentType.word()).then(i("ticks").executes(c -> {
                PacketDistributor.sendToPlayersInDimension(c.getSource().getLevel(), new VfxPayload(VfxPayload.MUSIC_FADE, 0, 0, 0, 0, 0, 0, 0, 0,
                        0f, IntegerArgumentType.getInteger(c, "ticks"), 0, 0f, 0f, StringArgumentType.getString(c, "sound")));
                return 1;
            }))))
            // jaula de la Chaos Prison: cubo de medio lado "half" centrado "lift" bloques sobre la entidad, girando "spin" grados/tick (life 0 = quitar)
            .then(Commands.literal("cage").then(Commands.argument("target", EntityArgument.entity()).then(f("half").then(f("lift").then(f("spin")
                .then(color().then(i("life").executes(c -> {
                    Entity t = EntityArgument.getEntity(c, "target");
                    PacketDistributor.sendToPlayersInDimension((ServerLevel) t.level(), new VfxPayload(VfxPayload.CAGE, t.getId(), 0, FloatArgumentType.getFloat(c, "lift"), 0,
                            FloatArgumentType.getFloat(c, "spin"), 0, 0, col(c), FloatArgumentType.getFloat(c, "half"), IntegerArgumentType.getInteger(c, "life"), 0, 0));
                    return 1;
                }))))))))
            // DPB mod 1.0.23: /dpbvfx puff (ver cabecera): sustituye a las particulas vanilla de los ataques
            .then(Commands.literal("puff").then(Commands.argument("style", StringArgumentType.word())
                .suggests((c, b) -> net.minecraft.commands.SharedSuggestionProvider.suggest(PUFFS, b))
                .then(Commands.argument("pos", Vec3Argument.vec3(false)).then(Commands.argument("dx", FloatArgumentType.floatArg(-64, 64))
                .then(Commands.argument("dy", FloatArgumentType.floatArg(-64, 64)).then(Commands.argument("dz", FloatArgumentType.floatArg(-64, 64))
                .then(f("speed").then(i("count").then(f("size").then(Commands.argument("color", StringArgumentType.greedyString()).executes(c -> {
                    int st = PUFFS.indexOf(StringArgumentType.getString(c, "style"));
                    if (st < 0) return 0;
                    Vec3 p = Vec3Argument.getVec3(c, "pos");
                    return send(c, p, new VfxPayload(VfxPayload.PUFF, 0, p.x, p.y, p.z, FloatArgumentType.getFloat(c, "dx"), FloatArgumentType.getFloat(c, "dy"),
                            FloatArgumentType.getFloat(c, "dz"), puffColor(StringArgumentType.getString(c, "color")), FloatArgumentType.getFloat(c, "size"),
                            IntegerArgumentType.getInteger(c, "count"), st, FloatArgumentType.getFloat(c, "speed")), false);
                })))))))))))
            // DPB mod 1.0.28: /dpbvfx lines <tipo> <pos> <a> <b> <color> <vida>: VFX de lineas de AttackLines (ver su cabecera). Clave para
            // refrescar = entidad que lo ejecuta; eje = su giro; tbeam busca aqui el choque del laser (a = largo maximo). Ejecutor: el del
            // ataque. Forzar: execute as @p at @s anchored eyes run dpbvfx lines tbeam ^ ^ ^1 64 0 FFFFFF 20
            // DPB mod 1.0.42: /dpbvfx orb <clave> <estilo> <pos> <color> <tamano> <vida> <intensidad>: orbe de OrbFx (vfx.Orbs). Ejecutor:
            // cualquiera (si es una entidad, el orbe la sigue). Forzar: execute as @p at @s run dpbvfx orb prueba vortex ~ ~3 ~ A040FF 1.5 200 1
            .then(Commands.literal("orb").then(Commands.argument("key", StringArgumentType.word()).then(Commands.argument("style", StringArgumentType.word())
                .suggests((c, sb) -> net.minecraft.commands.SharedSuggestionProvider.suggest(Orbs.STYLES.keySet(), sb))
                .then(Commands.argument("pos", Vec3Argument.vec3(false)).then(color().then(f("size").then(i("life").then(f("k").executes(c -> {
                    String key = StringArgumentType.getString(c, "key"), st = StringArgumentType.getString(c, "style");
                    if (st.equals("off")) { Orbs.off(c.getSource().getLevel(), key); return 1; }
                    Integer style = Orbs.STYLES.get(st);
                    if (style == null) return 0;
                    Vec3 p = Vec3Argument.getVec3(c, "pos");
                    Entity ex = c.getSource().getEntity();
                    if (ex instanceof net.minecraft.world.entity.Marker) ex = null;   // DPB mod 1.0.44: los marcadores no llegan al cliente: orbe fijo en pos
                    int life = IntegerArgumentType.getInteger(c, "life");
                    Orbs.send(c.getSource().getLevel(), key, ex, p, style, col(c), FloatArgumentType.getFloat(c, "size"), life == 0 ? -1 : life, FloatArgumentType.getFloat(c, "k"));
                    return 1;
                })))))))))
            .then(Commands.literal("lines").then(Commands.argument("kind", StringArgumentType.word())
                .suggests((c, sb) -> net.minecraft.commands.SharedSuggestionProvider.suggest(LINES, sb))
                .then(Commands.argument("pos", Vec3Argument.vec3(false)).then(Commands.argument("a", FloatArgumentType.floatArg(0, 512))
                .then(Commands.argument("b", FloatArgumentType.floatArg(-512, 512)).then(color().then(i("life").executes(c -> {
                    int kind = LINES.indexOf(StringArgumentType.getString(c, "kind"));
                    if (kind < 0) return 0;
                    Vec3 p = Vec3Argument.getVec3(c, "pos");
                    float a = FloatArgumentType.getFloat(c, "a"), b = FloatArgumentType.getFloat(c, "b");
                    var rot = c.getSource().getRotation();
                    Vec3 dv = Vec3.directionFromRotation(rot.x, rot.y);
                    if (kind == 9) {   // tbeam: hasta el primer bloque solido
                        var hit = c.getSource().getLevel().clip(new net.minecraft.world.level.ClipContext(p, p.add(dv.scale(Math.max(1, a))),
                                net.minecraft.world.level.ClipContext.Block.COLLIDER, net.minecraft.world.level.ClipContext.Fluid.NONE,
                                net.minecraft.world.phys.shapes.CollisionContext.empty()));
                        dv = hit.getLocation();
                        a = 1;
                    }
                    Entity ex = c.getSource().getEntity();
                    String tex = "";
                    // DPB mod 1.0.51: rbeam (21) y hbeam (22) hasta el primer bloque. aim (25): de pos al ejecutor. cbeam (26): de pos al dragon mas cercano.
                    // Ejecutor: el del ataque / forzar: /dpbvfx lines rbeam|hbeam|aim|cbeam ...
                    // DPB mod 1.0.53: orbit (31) y dlaser (32), laseres nuevos de la Chaos Prison (vfx.client.CpLasers): hasta el primer bloque;
                    // orbit que cruza a un jugador: a = 2 y tex = punto del choque / ejecutor: el del laser / forzar: /dpb attack cp/a4 | cp/a23
                    if (kind == 31 || kind == 32 || kind == 33 || kind == 34) {   // DPB mod 1.0.57: 34 telaser (TRU.E; el cliente lo recalcula desde el dragon)   // DPB mod 1.0.56: 33 hzray (rayos de la jaula)
                        var lvl = c.getSource().getLevel();
                        Vec3 end = p.add(dv.scale(Math.max(1, a)));
                        end = lvl.clip(new net.minecraft.world.level.ClipContext(p, end, net.minecraft.world.level.ClipContext.Block.COLLIDER,
                                net.minecraft.world.level.ClipContext.Fluid.NONE, net.minecraft.world.phys.shapes.CollisionContext.empty())).getLocation();
                        a = 1;
                        if (kind == 31 || kind == 33) {
                            double best = Double.MAX_VALUE;
                            for (var pl : lvl.players()) {
                                if (pl.isSpectator() || pl.distanceToSqr(p) > 200 * 200) continue;
                                if (kind == 33) {   // DPB mod 1.0.58: la misma columna de 3x3 que hace dano (toda la altura): antes fallaba en rayos sobre torres o el vacio
                                    if (Math.abs(pl.getX() - p.x) <= 2 && Math.abs(pl.getZ() - p.z) <= 2 && pl.getY() < p.y + 128 && pl.getY() > p.y - 128) {
                                        double dd = pl.distanceToSqr(p);
                                        if (dd < best) { best = dd; tex = pl.getX() + " " + (pl.getY() + 1) + " " + pl.getZ(); a = 2; }
                                    }
                                    continue;
                                }
                                var o = pl.getBoundingBox().inflate(0.4).clip(p, end);
                                if (o.isPresent() && o.get().distanceToSqr(p) < best) { best = o.get().distanceToSqr(p); tex = o.get().x + " " + o.get().y + " " + o.get().z; a = 2; }
                            }
                        }
                        dv = end;
                    } else if (kind == 21 || kind == 22) {
                        var lvl = c.getSource().getLevel();
                        Vec3 end = p.add(dv.scale(Math.max(1, a)));
                        var hit = lvl.clip(new net.minecraft.world.level.ClipContext(p, end, net.minecraft.world.level.ClipContext.Block.COLLIDER,
                                net.minecraft.world.level.ClipContext.Fluid.NONE, net.minecraft.world.phys.shapes.CollisionContext.empty()));
                        end = hit.getLocation();
                        a = 1;   // DPB mod 1.0.52: rbeam ya no cambia al tocar a un jugador
                        dv = end;
                    } else if (kind == 25) {
                        if (ex == null) return 0;
                        dv = ex.position();
                    } else if (kind == 26) {
                        var dr = c.getSource().getLevel().getEntitiesOfClass(net.minecraft.world.entity.boss.enderdragon.EnderDragon.class,
                                new net.minecraft.world.phys.AABB(p, p).inflate(220), e -> e.isAlive());
                        if (dr.isEmpty()) return 0;
                        dv = dr.get(0).position().add(0, 1.5, 0);
                    }
                    return send(c, p, new VfxPayload(VfxPayload.LINES, ex == null ? 0 : ex.getId(), p.x, p.y, p.z, dv.x, dv.y, dv.z,
                            puffColor(StringArgumentType.getString(c, "color")), a, IntegerArgumentType.getInteger(c, "life"), kind, 0f, b, tex), false);
                }))))))))
            // DPB mod 1.0.24: /dpbvfx shape (ver cabecera): figura de puntos de un ataque en un solo paquete. Ejecutor: el del ataque.
            // Forzar: /dpbvfx shape glow 1 1 FF00FF 0,0.2,0 1,0.2,0 2,0.2,0
            .then(Commands.literal("shape").then(Commands.argument("style", StringArgumentType.word())
                .suggests((c, b) -> net.minecraft.commands.SharedSuggestionProvider.suggest(PUFFS, b))
                .then(Commands.argument("size", FloatArgumentType.floatArg(0, 64)).then(Commands.argument("ground", IntegerArgumentType.integer(0, 2))
                .then(Commands.argument("rest", StringArgumentType.greedyString()).executes(VfxCommand::shape))))))
            .then(Commands.literal("burst").then(Commands.argument("pos", Vec3Argument.vec3(false)).then(color().then(f("size").executes(c -> {
                Vec3 p = Vec3Argument.getVec3(c, "pos");
                return send(c, p, new VfxPayload(VfxPayload.BURST, 0, p.x, p.y, p.z, 0, 0, 0, col(c), FloatArgumentType.getFloat(c, "size"), 0, 0, 0), false);
            }))))));
    }

    private static com.mojang.brigadier.builder.LiteralArgumentBuilder<CommandSourceStack> simple(String name, int kind) {
        return Commands.literal(name).then(Commands.argument("pos", Vec3Argument.vec3(false)).then(color().then(f("size").then(i("life").executes(c -> {
            Vec3 p = Vec3Argument.getVec3(c, "pos");
            return send(c, p, new VfxPayload(kind, 0, p.x, p.y, p.z, 0, 0, 0, col(c), FloatArgumentType.getFloat(c, "size"),
                    IntegerArgumentType.getInteger(c, "life"), 0, 0), false);
        })))));
    }

    /** DPB mod 1.0.23: estilos de /dpbvfx puff (el indice va en VfxPayload.count; los dibuja vfx.client.AttackFx.puff). */
    public static final java.util.List<String> PUFFS = java.util.List.of("glow", "spark", "star", "flame", "soul", "smoke", "shard", "portal", "flash", "boom", "sonic");
    /** DPB mod 1.0.28: tipos de /dpbvfx lines (mismo orden que AttackLines). */
    public static final java.util.List<String> LINES = java.util.List.of("spear", "drop", "mark", "hex", "ring", "implode", "blast", "wave", "nova", "tbeam", "xcut", "sqboom",   // DPB mod 1.0.32: + xcut, sqboom (UGLY IMPACT)
            "inkx", "charge", "crown", "zap", "atom", "uiring",   // DPB mod 1.0.33: X a pincel, carga de FISSION, corona, impacto electrico, atomo, aviso
            "flare", "eye",   // DPB mod 1.0.34
            "pdome",
            "rbeam", "hbeam", "lava", "sboom", "aim", "cbeam", "pbeam", "rods", "cross", "tnt",
            "orbit", "dlaser", "hzray", "telaser");   // DPB mod 1.0.53: laseres nuevos de la Chaos Prison (vfx.client.CpLasers): 31 orbit, 32 dlaser.   // DPB mod 1.0.51: rayos con textura y VFX de la Chaos Prison (vfx.client.TexBeams). DPB mod 1.0.44: explosion de la intro de Prime: llamarada que sale del suelo (magma del FURIOUS EYE DASH); aura del ojo de Set of Fools

    /** DPB mod 1.0.24: /dpbvfx shape: lee "color x,y,z[,dx,dy,dz,vel,n] ...", pasa los puntos a coordenadas del mundo (con suelo, la y
     *  va sobre el heightmap) y manda un ShapePayload. Ejecutor: el del ataque. Forzar: ver la cabecera. */
    private static int shape(CommandContext<CommandSourceStack> c) throws CommandSyntaxException {
        int st = PUFFS.indexOf(StringArgumentType.getString(c, "style"));
        if (st < 0) return 0;
        String[] tok = StringArgumentType.getString(c, "rest").trim().split("\\s+");
        int col = puffColor(tok[0]), g = IntegerArgumentType.getInteger(c, "ground");
        Vec3 o = c.getSource().getPosition();
        ServerLevel l = c.getSource().getLevel();
        if (c.getSource().getEntity() != null) l = (ServerLevel) c.getSource().getEntity().level();
        net.minecraft.world.level.levelgen.Heightmap.Types hm = g == 2 ? net.minecraft.world.level.levelgen.Heightmap.Types.MOTION_BLOCKING_NO_LEAVES
                : net.minecraft.world.level.levelgen.Heightmap.Types.MOTION_BLOCKING;
        int n = Math.min(4096, tok.length - 1);
        float[] d = new float[n * 8];
        try {
            for (int i = 0; i < n; i++) {
                String[] v = tok[i + 1].split(",");
                double x = o.x + Double.parseDouble(v[0]), y = Double.parseDouble(v[1]), z = o.z + Double.parseDouble(v[2]);
                y += g == 0 ? o.y : l.getHeight(hm, Mth.floor(x), Mth.floor(z));
                int k = i * 8;
                d[k] = (float) x; d[k + 1] = (float) y; d[k + 2] = (float) z; d[k + 7] = 1;
                if (v.length >= 8) for (int j = 3; j < 8; j++) d[k + j] = Float.parseFloat(v[j]);
            }
        } catch (RuntimeException e) {
            throw BAD_COLOR.create();
        }
        ShapePayload p = new ShapePayload(st, col, FloatArgumentType.getFloat(c, "size"), d);
        if (l.dimension() == net.minecraft.world.level.Level.END) PacketDistributor.sendToPlayersInDimension(l, p);
        else PacketDistributor.sendToPlayersNear(l, null, o.x, o.y, o.z, 256, p);
        return 1;
    }

    /** DPB mod 1.0.23: color de puff: RRGGBB o [r,g,b] con valores 0..1 (como el dust vanilla). */
    private static int puffColor(String s) throws CommandSyntaxException {
        s = s.trim();
        try {
            if (s.startsWith("[")) {
                String[] v = s.substring(1, s.length() - 1).split(",");
                int r = (int) (Mth.clamp(Float.parseFloat(v[0].trim()), 0, 1) * 255), g = (int) (Mth.clamp(Float.parseFloat(v[1].trim()), 0, 1) * 255),
                        b = (int) (Mth.clamp(Float.parseFloat(v[2].trim()), 0, 1) * 255);
                return r << 16 | g << 8 | b;
            }
            if (s.startsWith("#")) s = s.substring(1);
            if (s.length() != 6) throw BAD_COLOR.create();
            return Integer.parseInt(s, 16);
        } catch (RuntimeException e) {
            throw BAD_COLOR.create();
        }
    }

    private static int col(CommandContext<CommandSourceStack> c) throws CommandSyntaxException {
        String s = StringArgumentType.getString(c, "color");
        if (s.startsWith("#")) s = s.substring(1);
        try {
            if (s.length() != 6) throw BAD_COLOR.create();
            return Integer.parseInt(s, 16);
        } catch (NumberFormatException e) {
            throw BAD_COLOR.create();
        }
    }

    /** Oleada de ENDER GRID; last = la ultima del ataque (su huella dura el doble). */
    private static int grid(CommandContext<CommandSourceStack> c, boolean last) throws CommandSyntaxException {
        Vec3 o = Vec3Argument.getVec3(c, "offset");
        int hold = IntegerArgumentType.getInteger(c, "hold"), fall = IntegerArgumentType.getInteger(c, "fall");
        PacketDistributor.sendToPlayersInDimension(c.getSource().getLevel(), new VfxPayload(VfxPayload.GRID, 0, o.x, o.y, o.z, 0, FloatArgumentType.getFloat(c, "floor"), 0,
                col(c), hold, hold + fall, IntegerArgumentType.getInteger(c, "variant"), last ? 1 : 0, fall, ""));
        return 1;
    }

    /** 1.0.2c: a todos los de la dimension de la entidad (la funcion puede correr "en" el Overworld: sin at @s el paquete no llegaba al End). */
    /** 1.0.2g: estela de fuego de /dpbvfx firetrail con su tamano. */
    private static int fireTrail(CommandContext<CommandSourceStack> c, float size) throws com.mojang.brigadier.exceptions.CommandSyntaxException {
        int n = 0;
        for (Entity e : EntityArgument.getEntities(c, "targets")) {
            send(c, e.position(), new VfxPayload(VfxPayload.FIRETRAIL, e.getId(), 0, 0, 0, 0, 0, 0, 0xB04CFF, size,
                    IntegerArgumentType.getInteger(c, "life"), 0, 0), false);
            n++;
        }
        return n;
    }

    /** 1.0.12: /dpbvfx raid shot|fall <desde> <hasta> <color>. */
    private static com.mojang.brigadier.builder.LiteralArgumentBuilder<CommandSourceStack> raidLine(String name, int kind) {
        return Commands.literal(name).then(Commands.argument("from", Vec3Argument.vec3(false)).then(Commands.argument("to", Vec3Argument.vec3(false)).then(color().executes(c -> {
            Vec3 a = Vec3Argument.getVec3(c, "from"), b = Vec3Argument.getVec3(c, "to");
            return send(c, a, new VfxPayload(VfxPayload.RAIDFX, 0, a.x, a.y, a.z, b.x, b.y, b.z, col(c), 1, 0, kind, 0), false);
        }))));
    }

    private static int sendTo(Entity t, VfxPayload p) {
        PacketDistributor.sendToPlayersInDimension((ServerLevel) t.level(), p);
        return 1;
    }

    /** 1.0.4: /dpbvfx divewave: dibujo en todo el End y, con dano > 0, la onda que golpea (solo las grandes, radio >= 14). */
    private static int diveWave(CommandContext<CommandSourceStack> c, float dmg) throws CommandSyntaxException {
        Vec3 p = Vec3Argument.getVec3(c, "pos");
        float r = FloatArgumentType.getFloat(c, "radius");
        if (dmg > 0 && r >= 14) dpb.ai.dragon.DiveWave.start(p, dmg);
        return send(c, p, new VfxPayload(VfxPayload.DIVEWAVE, 0, p.x, p.y, p.z, 0, 0, 0, col(c),
                r, IntegerArgumentType.getInteger(c, "life"), 0, 0f), true);
    }

    /** 1.0.5: /dpbvfx comet <entidades> <tam> [color]: bola de fuego con cola corta del ancho del proyectil. */
    private static int comet(CommandContext<CommandSourceStack> c, int color) throws CommandSyntaxException {
        int n = 0;
        for (Entity e : EntityArgument.getEntities(c, "targets")) {
            send(c, e.position(), new VfxPayload(VfxPayload.COMET, e.getId(), 0, 0, 0, 0, 0, 0, color,
                    FloatArgumentType.getFloat(c, "size"), 7, 0, 0), true);
            n++;
        }
        return n;
    }

    /** 1.0.6: DEATHSTRIKE: linea / marca de suelo / laser (estilo en tex). */
    private static int dsLine(CommandContext<CommandSourceStack> c, Vec3 a, Vec3 b) {
        // 1.0.16: laser de un ghast mina: va ligado a el para que el cliente lo interpole al girar
        int ent = c.getSource().getEntity() instanceof net.minecraft.world.entity.Entity en
                && (en instanceof net.minecraft.world.entity.monster.Ghast || en instanceof net.minecraft.world.entity.Marker) ? en.getId() : 0;   // 1.0.17: + el marcador del laser de barrido
        return send(c, a, new VfxPayload(VfxPayload.DSLINE, ent, a.x, a.y, a.z, b.x, b.y, b.z, 0, FloatArgumentType.getFloat(c, "width"),
                IntegerArgumentType.getInteger(c, "life"), 0, 0f, 0f, StringArgumentType.getString(c, "style")), true);
    }

    private static int send(CommandContext<CommandSourceStack> c, Vec3 at, VfxPayload p, boolean wholeLevel) {
        ServerLevel level = c.getSource().getLevel();
        // 1.0.4: si el efecto va pegado a una entidad, va a la dimension de esa entidad (antes "execute as ... run dpbvfx" sin
        // "at" mandaba el paquete al Overworld y en el End no se veia: pilares y fuego de la invocacion de Prime invisibles)
        if (p.ent() != 0 && level.getEntity(p.ent()) == null)
            for (ServerLevel lv : level.getServer().getAllLevels()) if (lv.getEntity(p.ent()) != null) { level = lv; break; }
        if (p.ent() == 0 && c.getSource().getEntity() != null) level = (ServerLevel) c.getSource().getEntity().level();
        // 1.0.2h: en el End todas las animaciones llegan a todos los jugadores (aunque las provoque uno y esten lejos)
        if (wholeLevel || level.dimension() == net.minecraft.world.level.Level.END) PacketDistributor.sendToPlayersInDimension(level, p);
        else PacketDistributor.sendToPlayersNear(level, null, at.x, at.y, at.z, 256, p);
        return 1;
    }
}
