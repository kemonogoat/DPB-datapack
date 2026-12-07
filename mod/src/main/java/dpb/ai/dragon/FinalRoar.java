package dpb.ai.dragon;

import dpb.island.IslandLayout;
import dpb.vfx.VfxPayload;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.sounds.SoundEvents;
import net.minecraft.sounds.SoundSource;
import net.minecraft.tags.DamageTypeTags;
import net.minecraft.util.Mth;
import net.minecraft.world.InteractionHand;
import net.minecraft.world.damagesource.DamageSource;
import net.minecraft.world.effect.MobEffectInstance;
import net.minecraft.world.effect.MobEffects;
import net.minecraft.world.entity.EntityType;
import net.minecraft.world.entity.LightningBolt;
import net.minecraft.world.entity.boss.enderdragon.EnderDragon;
import net.minecraft.world.entity.boss.enderdragon.phases.EnderDragonPhase;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.network.PacketDistributor;

import java.util.HashMap;
import java.util.Map;
import java.util.UUID;

/**
 * THE FINAL ROAR (fase 4): al perder Prime el dragon no muere.
 * <ol>
 *   <li>RISE: le sale la luz de dentro (rayos como al morir) y vuela hasta flotar sobre el centro (ritual de TRU.E).</li>
 *   <li>ARRIVE: temblor de pantalla, rugido enorme con rayos y un empujon que aleja a todos (se puede caer de la isla).</li>
 *   <li>HOLD: suspendido en un pilar de luz; quien entra al pilar sube flotando hasta su altura. Lanza sin parar la espiral
 *       de pilares hacia fuera ({@link RoarSpiral}). Solo muere con un golpe cuerpo a cuerpo de un jugador.</li>
 * </ol>
 * Lo empieza el datapack (compat/final_roar_start -> /dpbhook roar) y el dragon lleva el tag {@link #TAG}.
 */
public final class FinalRoar {
    public static final String TAG = "dke.fr";
    private static final int RISE = 90, ARRIVE = 30;
    private static final double HOVER = 22, PILLAR_R = 4.0;

    private static final class State {
        int t;
        Vec3 from;
        long spiralStart = -1;
    }

    private static final Map<UUID, State> STATES = new HashMap<>();

    private FinalRoar() {}

    public static void begin(EnderDragon d) {
        d.addTag(TAG);
        d.addTag("trueEnding_dragon_noAI");   // TRU.E deja de mover y de atacar con el dragon
        d.setItemInHand(InteractionHand.MAIN_HAND, ItemStack.EMPTY);   // sin totem: el golpe final lo mata
        State s = new State();
        s.from = d.position();
        STATES.put(d.getUUID(), s);
        send((ServerLevel) d.level(), new VfxPayload(VfxPayload.DEATHRAYS, d.getId(), 0, 0, 0, 0, 0, 0, 0xE9B8FF, 1f, RISE + ARRIVE, 0, 0));
    }

    private static Vec3 target() {
        return new Vec3(0.5, IslandLayout.CENTER_Y + HOVER, 0.5);
    }

    private static boolean holding(EnderDragon d) {
        State s = STATES.get(d.getUUID());
        return s != null && s.t > RISE + ARRIVE;
    }

    /** Cada tick del dragon con el tag (DragonPrimeBattle). */
    public static void tick(EnderDragon d) {
        ServerLevel l = (ServerLevel) d.level();
        State s = STATES.computeIfAbsent(d.getUUID(), k -> {
            State n = new State();
            n.from = d.position();
            n.t = RISE + ARRIVE;   // el servidor se reinicio a mitad: sigue suspendido
            return n;
        });
        s.t++;
        if (d.getPhaseManager().getCurrentPhase().getPhase() != EnderDragonPhase.HOVERING) d.getPhaseManager().setPhase(EnderDragonPhase.HOVERING);
        d.setDeltaMovement(Vec3.ZERO);
        Vec3 tg = target();
        if (s.t <= RISE) {
            double f = s.t / (double) RISE, e = f * f * (3 - 2 * f);
            Vec3 p = s.from.lerp(tg, e).add(0, Math.sin(f * Math.PI) * 10, 0);   // sube en arco
            Vec3 mv = p.subtract(d.position());
            d.setInvulnerable(true);
            place(d, p, mv.horizontalDistanceSqr() > 1e-4 ? yawTo(mv) : d.getYRot());
            if (s.t % 8 == 0) l.playSound(null, d.blockPosition(), SoundEvents.ENDER_DRAGON_FLAP, SoundSource.HOSTILE, 4f, 0.7f);
            return;
        }
        if (s.t == RISE + 1) arrive(l, d);
        if (s.t <= RISE + ARRIVE) {
            d.setInvulnerable(true);
            place(d, tg, d.getYRot() + 2f);
            return;
        }
        // suspendido
        d.setInvulnerable(false);
        Player near = l.getNearestPlayer(d, 160);
        float yaw = d.getYRot();
        if (near != null) {
            float want = yawTo(near.position().subtract(d.position()));
            yaw = yaw + Mth.wrapDegrees(want - yaw) * 0.05f;
        }
        place(d, tg.add(0, Math.sin(s.t * 0.05) * 0.6, 0), yaw);
        if (s.spiralStart < 0) s.spiralStart = l.getGameTime();
        long st = s.spiralStart;
        if ((s.t - RISE - ARRIVE) % 40 == 1) {
            send(l, new VfxPayload(VfxPayload.SPIRAL, 0, tg.x, IslandLayout.CENTER_Y, tg.z, 0, tg.y, 0, 0xD9A6FF, (float) PILLAR_R, 60, (int) st, 0));
        }
        lift(l, d);
        spiralHits(l, d, st);
        if (s.t % 60 == 0) l.playSound(null, d.blockPosition(), SoundEvents.ENDER_DRAGON_GROWL, SoundSource.HOSTILE, 5f, 0.55f);
    }

    /** Llega al centro: temblor, rugido, rayos alrededor y empujon hacia fuera. */
    private static void arrive(ServerLevel l, EnderDragon d) {
        send(l, new VfxPayload(VfxPayload.SHAKE, 0, 0, 0, 0, 0, 0, 0, 0, 1.6f, 50, 0, 0));
        for (ServerPlayer p : l.players()) {
            l.playSound(null, p.blockPosition(), SoundEvents.ENDER_DRAGON_GROWL, SoundSource.HOSTILE, 10f, 0.45f);
            l.playSound(null, p.blockPosition(), SoundEvents.ENDER_DRAGON_DEATH, SoundSource.HOSTILE, 3f, 0.6f);
            l.playSound(null, p.blockPosition(), SoundEvents.LIGHTNING_BOLT_THUNDER, SoundSource.WEATHER, 6f, 0.6f);
            Vec3 off = new Vec3(p.getX(), 0, p.getZ());
            double dist = off.length();
            if (dist > 90 || p.isSpectator()) continue;
            Vec3 dir = dist < 0.5 ? new Vec3(1, 0, 0) : off.scale(1 / dist);
            double k = 1.0 + 1.1 * (1 - dist / 90);   // fuerte cerca, suave lejos: puede caer, pero no sale disparado
            p.setDeltaMovement(dir.x * k, 0.55, dir.z * k);
            p.hurtMarked = true;
        }
        for (int i = 0; i < 10; i++) {
            double a = i * Math.PI * 2 / 10 + l.random.nextDouble() * 0.3, r = 10 + l.random.nextDouble() * 30;
            int x = Mth.floor(Math.cos(a) * r), z = Mth.floor(Math.sin(a) * r);
            LightningBolt b = EntityType.LIGHTNING_BOLT.create(l);
            if (b == null) continue;
            b.moveTo(x + 0.5, l.getHeight(net.minecraft.world.level.levelgen.Heightmap.Types.MOTION_BLOCKING, x, z), z + 0.5);
            b.setVisualOnly(true);
            l.addFreshEntity(b);
        }
    }

    /** Quien esta dentro del pilar central sube flotando hasta la altura del dragon y se queda ahi. */
    private static void lift(ServerLevel l, EnderDragon d) {
        double top = d.getY() + 1.0;
        for (ServerPlayer p : l.players()) {
            if (p.isSpectator() || Mth.square(p.getX() - 0.5) + Mth.square(p.getZ() - 0.5) > PILLAR_R * PILLAR_R || p.getY() > top + 3) continue;
            Vec3 v = p.getDeltaMovement();
            double vy = p.getY() < top - 0.4 ? Math.min(0.55, (top - p.getY()) * 0.12 + 0.12) : (p.isShiftKeyDown() ? -0.15 : 0.0);
            p.setDeltaMovement(v.x, vy, v.z);
            p.hurtMarked = true;
            p.fallDistance = 0;
            if (p.tickCount % 20 == 0) p.addEffect(new MobEffectInstance(MobEffects.SLOW_FALLING, 60, 0, true, false, false));
        }
    }

    private static void spiralHits(ServerLevel l, EnderDragon d, long start) {
        double t = l.getGameTime() - start;
        for (ServerPlayer p : l.players()) {
            if (p.isSpectator() || p.isCreative() || p.invulnerableTime > 0) continue;
            double px = p.getX() - 0.5, pz = p.getZ() - 0.5, rr = Math.sqrt(px * px + pz * pz);
            if (rr < RoarSpiral.R0 - 2 || rr > RoarSpiral.RMAX + 2) continue;
            boolean[] hit = {false};
            RoarSpiral.forEach(t, (x, z, age, id) -> {
                if (!hit[0] && Mth.square(x - px) + Mth.square(z - pz) < RoarSpiral.HIT * RoarSpiral.HIT) hit[0] = true;
            });
            if (hit[0]) p.hurt(l.damageSources().indirectMagic(d, d), 6f);
        }
    }

    /** Daño al dragon (DragonPrimeBattle): en el ritual nada le hace dano; suspendido solo el golpe cuerpo a cuerpo de un jugador, que lo mata. */
    public static boolean allowDamage(EnderDragon d, DamageSource src) {
        if (!holding(d)) return false;
        return src.getEntity() instanceof Player p && src.getDirectEntity() == p && !src.is(DamageTypeTags.IS_PROJECTILE);
    }

    /** El dragon murio o desaparecio: se apagan la espiral y el pilar. */
    public static void end(EnderDragon d) {
        if (STATES.remove(d.getUUID()) == null) return;
        d.removeTag(TAG);
        send((ServerLevel) d.level(), new VfxPayload(VfxPayload.SPIRAL, 0, 0, 0, 0, 0, 0, 0, 0, 0f, 0, 0, 0));
    }

    private static void place(EnderDragon d, Vec3 p, float yaw) {
        d.moveTo(p.x, p.y, p.z, yaw, 0f);
        d.yBodyRot = yaw;
        d.yHeadRot = yaw;
    }

    /** Giro del dragon para mirar en la direccion v (el modelo del dragon mira al reves que el resto de entidades). */
    private static float yawTo(Vec3 v) {
        return (float) (180.0 - Mth.atan2(v.x, v.z) * (180.0 / Math.PI));
    }

    private static void send(ServerLevel l, VfxPayload p) {
        PacketDistributor.sendToPlayersInDimension(l, p);
    }

    public static boolean active(EnderDragon d) {
        return d.getTags().contains(TAG);
    }
}
