package dpb.ai.blaze;

import com.mojang.brigadier.CommandDispatcher;
import com.mojang.brigadier.arguments.DoubleArgumentType;
import com.mojang.brigadier.context.CommandContext;
import com.mojang.brigadier.exceptions.CommandSyntaxException;
import net.minecraft.commands.CommandSourceStack;
import net.minecraft.commands.Commands;
import net.minecraft.commands.arguments.EntityArgument;
import net.minecraft.commands.arguments.coordinates.Vec3Argument;
import net.minecraft.nbt.CompoundTag;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.phys.Vec3;

import java.util.function.BiConsumer;

/**
 * /dpbai <entidades> roam | hover | off | goto <x y z> <vel> | orbit <centro> <radio> <grados/tick> | speed <mult> | box <desde> <hasta> | impulse <vx vy vz>
 * impulse suma a la velocidad (golpe de ala); no hace nada en goto.
 * Devuelve el numero de entidades cambiadas.
 */
public final class BlazeAiCommand {
    private BlazeAiCommand() {}

    public static void register(CommandDispatcher<CommandSourceStack> d) {
        d.register(Commands.literal("dpbai").requires(s -> s.hasPermission(2))
            .then(Commands.argument("targets", EntityArgument.entities())
                .then(Commands.literal("roam").executes(c -> mode(c, "roam")))
                .then(Commands.literal("off").executes(c -> mode(c, "off")))
                .then(Commands.literal("hover").executes(c -> apply(c, (e, s) -> {
                    s.putString("mode", "hover");
                    s.putDouble("hx", e.getX()); s.putDouble("hy", e.getY()); s.putDouble("hz", e.getZ());
                })))
                .then(Commands.literal("goto")
                    .then(Commands.argument("pos", Vec3Argument.vec3())
                        .then(Commands.argument("speed", DoubleArgumentType.doubleArg(0, 10))
                            .executes(c -> {
                                Vec3 p = Vec3Argument.getVec3(c, "pos");
                                double sp = DoubleArgumentType.getDouble(c, "speed");
                                return apply(c, (e, s) -> {
                                    s.putString("mode", "goto");
                                    s.putDouble("gx", p.x); s.putDouble("gy", p.y); s.putDouble("gz", p.z);
                                    s.putDouble("gs", sp);
                                });
                            }))))
                .then(Commands.literal("orbit")
                    .then(Commands.argument("center", Vec3Argument.vec3(false))
                        .then(Commands.argument("radius", DoubleArgumentType.doubleArg(0, 512))
                            .then(Commands.argument("deg", DoubleArgumentType.doubleArg(-30, 30))
                                .executes(c -> {
                                    Vec3 p = Vec3Argument.getVec3(c, "center");
                                    double r = DoubleArgumentType.getDouble(c, "radius"), w = DoubleArgumentType.getDouble(c, "deg");
                                    return apply(c, (e, s) -> {
                                        s.putString("mode", "orbit");
                                        s.putDouble("ocx", p.x); s.putDouble("ocy", p.y); s.putDouble("ocz", p.z);
                                        s.putDouble("or", r); s.putDouble("ow", w);
                                        s.remove("oa");
                                    });
                                })))))
                .then(Commands.literal("speed")
                    .then(Commands.argument("mult", DoubleArgumentType.doubleArg(0, 20))
                        .executes(c -> {
                            double m = DoubleArgumentType.getDouble(c, "mult");
                            return apply(c, (e, s) -> s.putDouble("mult", m));
                        })))
                .then(Commands.literal("impulse")
                    .then(Commands.argument("v", Vec3Argument.vec3(false))
                        .executes(c -> {
                            Vec3 v = Vec3Argument.getVec3(c, "v");
                            return apply(c, (e, s) -> {
                                if (s.getString("mode").equals("goto") || s.getString("mode").equals("off")) return;
                                s.putDouble("vx", s.getDouble("vx") + v.x);
                                s.putDouble("vy", s.getDouble("vy") + v.y);
                                s.putDouble("vz", s.getDouble("vz") + v.z);
                            });
                        })))
                .then(Commands.literal("box")
                    .then(Commands.argument("from", Vec3Argument.vec3())
                        .then(Commands.argument("to", Vec3Argument.vec3())
                            .executes(c -> {
                                Vec3 a = Vec3Argument.getVec3(c, "from"), b = Vec3Argument.getVec3(c, "to");
                                return apply(c, (e, s) -> {
                                    s.putDouble("x1", Math.min(a.x, b.x)); s.putDouble("x2", Math.max(a.x, b.x));
                                    s.putDouble("y1", Math.min(a.y, b.y)); s.putDouble("y2", Math.max(a.y, b.y));
                                    s.putDouble("z1", Math.min(a.z, b.z)); s.putDouble("z2", Math.max(a.z, b.z));
                                });
                            }))))));
    }

    private static int mode(CommandContext<CommandSourceStack> c, String m) throws CommandSyntaxException {
        return apply(c, (e, s) -> { s.putString("mode", m); s.putBoolean("wok", false); });
    }

    private static int apply(CommandContext<CommandSourceStack> c, BiConsumer<Entity, CompoundTag> f) throws CommandSyntaxException {
        int n = 0;
        for (Entity e : EntityArgument.getEntities(c, "targets")) {
            f.accept(e, BlazeFlight.state(e));
            n++;
        }
        return n;
    }
}
