package dpb.island;

import dpb.core.Scores;
import dpb.mixin.DisplayAccess;
import dpb.vfx.VfxPayload;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.sounds.SoundEvents;
import net.minecraft.sounds.SoundSource;
import net.minecraft.util.Mth;
import net.minecraft.util.RandomSource;
import net.minecraft.world.entity.Display;
import net.minecraft.world.entity.EntityType;
import net.minecraft.world.level.levelgen.Heightmap;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.event.entity.EntityJoinLevelEvent;
import net.neoforged.neoforge.network.PacketDistributor;

import java.util.function.DoubleBinaryOperator;

/**
 * DPB mod 1.0.13: cofre de ender de la raid de Set of Fools. Vuela como un hada por toda la isla (curvas, paradas cortas,
 * sube y baja con el terreno y rodea torres y pincho) mientras la raid esta en curso ($rd dke.raid 1). Al empezar cada
 * oleada frena y abre la tapa hasta que sale el ultimo mob de la cola ($rq): las chispas de invocacion nacen dentro
 * (raid/so_go). Con la raid superada ($rd 2) tiembla y se rompe. Es un item_display vacio (no se le puede golpear) con el
 * tag dke.rchest; lo dibuja dpb.vfx.client.ChestFairy. Ejecutor: servidor (DragonPrimeBattle).
 * Forzar: /function dke:force/wave_skip (siguiente oleada) y /function dke:force/raid_skip (muerte del cofre)
 */
public final class RaidChest {
    private RaidChest() {}

    public static final String TAG = "dke.rchest";
    /** Estados que se mandan al cliente (life del paquete RAIDFX 3). */
    public static final int FLY = 0, OPEN = 1, DIE = 2;
    /** Ticks de temblor antes de romperse. */
    public static final int SHAKE = 26;
    private static final double REACH = 66, WALL = 7;

    private static Display.ItemDisplay ent;
    private static Vec3 pos = Vec3.ZERO, vel = Vec3.ZERO, goal = Vec3.ZERO;
    private static double alt = 5;
    private static int state, age, goalAge, hover, closeIn, stuck, dying = -1;

    /** Uno guardado con el mundo (se cerro a mitad de la raid) no vuelve: se crea otro. */
    public static void onJoin(EntityJoinLevelEvent e) {
        if (!e.getLevel().isClientSide() && e.loadedFromDisk() && e.getEntity().getTags().contains(TAG)) e.setCanceled(true);
    }

    public static void tick(ServerLevel end) {
        if (ent != null && ent.level() != end) { ent = null; dying = -1; }        // otro mundo
        int rd = Scores.get(end.getServer(), "$rd", "dke.raid", 0);
        if (dying >= 0 && ent != null && rd != 1) { die(end); return; }
        if (rd != 1) {
            if (ent == null) return;
            if (rd == 2 && !ent.isRemoved()) { dying = 0; die(end); } else remove();
            return;
        }
        if (dying >= 0) remove();
        rng = end.random;
        ground = (x, z) -> {
            int h = end.getHeight(Heightmap.Types.MOTION_BLOCKING, Mth.floor(x), Mth.floor(z));
            return h <= end.getMinBuildHeight() + 1 ? Double.NaN : h;
        };
        if (ent == null || ent.isRemoved()) {
            ent = null;
            if (end.players().isEmpty() || !spawn(end)) return;
        }
        age++;
        boolean out = Scores.get(end.getServer(), "$rt", "dke.raid", 0) == -1 && Scores.get(end.getServer(), "$rq", "dke.raid", 0) > 0;
        if (out) {
            closeIn = 26;                                  // la ultima chispa sale con la tapa abierta
            if (state != OPEN) {
                state = OPEN;
                send(end);
                sound(end, SoundEvents.ENDER_CHEST_OPEN, 3, 0.8f);
                sound(end, SoundEvents.ILLUSIONER_PREPARE_BLINDNESS, 1.6f, 1.5f);
            }
        } else if (state == OPEN && --closeIn <= 0) {
            state = FLY;
            hover = 0;
            pick();
            send(end);
            sound(end, SoundEvents.ENDER_CHEST_CLOSE, 3, 0.9f);
        }
        fly();
        ent.setPos(pos);
        if (stuck > 60) { remove(); return; }              // encerrado: reaparece en el centro
        if (age % 10 == 0) send(end);                      // tambien para quien acaba de llegar
        if (state == FLY && end.random.nextInt(70) == 0) sound(end, SoundEvents.AMETHYST_BLOCK_CHIME, 1.4f, 1.3f + end.random.nextFloat() * 0.5f);
    }

    private static boolean spawn(ServerLevel end) {
        double h = height(0.5, 0.5);
        if (Double.isNaN(h)) return false;
        Display.ItemDisplay d = EntityType.ITEM_DISPLAY.create(end);
        if (d == null) return false;
        pos = new Vec3(0.5, h + 7, 0.5);
        vel = Vec3.ZERO;
        state = FLY; age = 0; hover = 0; stuck = 0; dying = -1;
        d.addTag(TAG);
        d.setPos(pos);
        ((DisplayAccess) d).dpb$setTeleportDuration(1);
        if (!end.addFreshEntity(d)) return false;
        ent = d;
        pick();
        send(end);
        sound(end, SoundEvents.ILLUSIONER_MIRROR_MOVE, 2, 1.4f);
        return true;
    }

    private static void remove() {
        if (ent != null) ent.discard();
        ent = null;
        dying = -1;
    }

    /** Altura del terreno (con torres y arboles); NaN fuera de la isla. */
    private static DoubleBinaryOperator ground;
    private static RandomSource rng;

    private static double height(double x, double z) { return ground.applyAsDouble(x, z); }

    /** Nuevo destino al azar en la isla, con camino despejado (sin torres ni pincho por medio). */
    private static void pick() {
        RandomSource r = rng;
        goalAge = 0;
        alt = 2.6 + 5.5 * r.nextDouble();
        for (int k = 0; k < 16; k++) {
            double an = r.nextDouble() * Math.PI * 2, d = 9 + (REACH - 9) * Math.sqrt(r.nextDouble());
            Vec3 g = new Vec3(Math.cos(an) * d, 0, Math.sin(an) * d);
            double dx = g.x - pos.x, dz = g.z - pos.z, len = Math.sqrt(dx * dx + dz * dz);
            goal = g;
            if (len > 14 && clear(dx, dz, len)) return;
        }
    }

    private static boolean clear(double dx, double dz, double len) {
        for (double s = 4; s <= len + 3; s += 2.5) {
            double h = height(pos.x + dx / len * s, pos.z + dz / len * s);
            if (Double.isNaN(h) || h > IslandLayout.CENTER_Y + 13) return false;
        }
        return true;
    }

    private static void fly() {
        double dx = goal.x - pos.x, dz = goal.z - pos.z, len = Math.sqrt(dx * dx + dz * dz);
        Vec3 want = Vec3.ZERO;
        if (state == FLY) {
            if (hover > 0) { if (--hover == 0) pick(); }
            else if (len < 4 || ++goalAge > 200) { if (rng.nextInt(3) == 0) hover = 16 + rng.nextInt(26); else pick(); }
            else {
                // va en eses: empuje de lado que cambia despacio, como un hada
                double sp = 0.4 + 0.2 * Math.sin(age * 0.043), side = 0.34 * Math.sin(age * 0.11) + 0.16 * Math.sin(age * 0.047 + 2);
                want = new Vec3(dx / len * sp - dz / len * side, 0, dz / len * sp + dx / len * side);
            }
        }
        // terreno alrededor: lo bajo marca la altura; lo alto (torres, pincho) y el vacio empujan
        double low = Double.NaN;
        Vec3 push = Vec3.ZERO;
        for (int ring = 0; ring < 2; ring++) for (int i = 0; i < 8; i++) {
            double an = i * Math.PI / 4, rr = ring == 0 ? 2.2 : 5, ox = Math.cos(an) * rr, oz = Math.sin(an) * rr, h = height(pos.x + ox, pos.z + oz);
            if (Double.isNaN(h) || h > pos.y + WALL) push = push.add(-ox / rr, 0, -oz / rr);
            else if (Double.isNaN(low) || h > low) low = h;
        }
        double here = height(pos.x, pos.z);
        boolean inside = Double.isNaN(here) || here > pos.y + WALL;
        if (push.lengthSqr() > 0.01) want = want.add(push.normalize().scale(0.5));
        else if (inside) want = want.add(new Vec3(-pos.x, 0, -pos.z).normalize().scale(0.5));
        if (Double.isNaN(low)) low = IslandLayout.CENTER_Y;
        double ty = low + (state == OPEN ? 5 : alt) + 1.1 * Math.sin(age * 0.09) + 0.5 * Math.sin(age * 0.23);
        want = want.add(0, Mth.clamp((ty - pos.y) * 0.12, -0.35, 0.45), 0);
        vel = vel.lerp(want, state == OPEN ? 0.16 : 0.09);
        pos = pos.add(vel);
        stuck = inside ? stuck + 1 : 0;
    }

    private static void die(ServerLevel end) {
        if (ent.isRemoved()) { remove(); return; }
        if (dying == 0) {
            state = DIE;
            send(end);
            sound(end, SoundEvents.ALLAY_HURT, 3, 0.7f);
            sound(end, SoundEvents.WARDEN_SONIC_CHARGE, 2.4f, 1.5f);
        }
        if (dying < SHAKE && dying % 6 == 3) sound(end, dying % 12 == 3 ? SoundEvents.ENDER_CHEST_OPEN : SoundEvents.ENDER_CHEST_CLOSE, 2, 1.2f + dying * 0.02f);
        if (dying == SHAKE) {
            sound(end, SoundEvents.ALLAY_DEATH, 3, 0.8f);
            sound(end, SoundEvents.ENDER_EYE_DEATH, 3, 0.7f);
            sound(end, SoundEvents.GLASS_BREAK, 3, 0.6f);
            sound(end, SoundEvents.GENERIC_EXPLODE.value(), 2.4f, 1.3f);
        }
        vel = vel.scale(0.8);
        if (dying < SHAKE) { pos = pos.add(vel).add(0, 0.05, 0); ent.setPos(pos); }
        if (++dying > SHAKE + 4) remove();                 // los trozos los sigue dibujando el cliente
    }

    private static void sound(ServerLevel end, net.minecraft.sounds.SoundEvent s, float vol, float pitch) {
        end.playSound(null, pos.x, pos.y, pos.z, s, SoundSource.HOSTILE, vol, pitch);
    }

    private static void send(ServerLevel end) {
        PacketDistributor.sendToPlayersInDimension(end, new VfxPayload(VfxPayload.RAIDFX, ent.getId(), pos.x, pos.y, pos.z, 0, 0, 0, 0, 0, state, 3, 0));
    }
}
