package dpb.island;

import dpb.vfx.Fx;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.sounds.SoundEvent;
import net.minecraft.sounds.SoundEvents;
import net.minecraft.sounds.SoundSource;
import net.minecraft.util.Mth;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.level.ClipContext;
import net.minecraft.world.level.levelgen.Heightmap;
import net.minecraft.world.phys.BlockHitResult;
import net.minecraft.world.phys.HitResult;
import net.minecraft.world.phys.Vec3;
import net.minecraft.world.phys.shapes.CollisionContext;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import java.util.UUID;

/**
 * DPB mod 1.0.20: ataques propios del cofre de ender de la raid (dpb.island.RaidChest), solo contra jugadores (nunca contra
 * los mobs de la raid):
 *  - LASER: el mismo laser de barrido que la torre que invoca un cristal (f1/lc_*), pero desde el cofre: se da la vuelta con
 *    la boca abierta hacia abajo, carga 1 s y el haz sube de 90 grados (abajo) hasta -10 (un poco por encima del horizonte)
 *    hacia donde estaba el jugador; dano 16 (f1/cph) en el haz y 4,5 bloques alrededor del impacto (sin fuego de bloque: no quema a los mobs).
 *  - ESPADAS: 5 espadas de luz lanzadas en parabola hacia el jugador (la primera justo a el, las demas alrededor); 10 de dano
 *    (minecraft:player_attack) al tocarlo y se quedan clavadas 5 s (Fx.STUCK).
 * Todo lo dibuja vfx.client.ChestFx (Fx.CLASER y Fx.SWORD). Ejecutor: servidor (RaidChest.tick).
 * DPB mod 1.0.21: el laser se llama CHEST BEAM: verde, mucho mas grueso, barre de abajo hasta casi la vertical hacia arriba
 * (90 a -80 grados) sin cortarse fuera de la isla, y el cofre se queda quieto mientras dispara. Las espadas se llaman SPIKES:
 * 10, una cada 2 s, mas lentas (vuelo de 2 s), dibujadas con la espada de oro del juego.
 * Forzar: /dpbhook chest laser|spikes|eye|feye
 */
public final class ChestAttacks {
    private ChestAttacks() {}

    /** Gravedad de las espadas (bloques/tick^2): la misma en vfx.client.ChestFx. */
    public static final double G = 0.06;
    public static final int LASER_CHARGE = 20, SPIKES = 10, SPIKE_EVERY = 40, SWORDS_TIME = 8 + (SPIKES - 1) * SPIKE_EVERY + 2;
    private static final int LASER_COLOR = 0x4CFF2C, SWORD_COLOR = 0xFFC830;   // 1.0.21: beam verde, spikes de oro
    private static final float BEAM_SPEED = 1.25f, BEAM_END = -80;

    private static final class Sword { Vec3 a, v, b; int t, flight; final Set<UUID> hit = new HashSet<>(); }
    private static final List<Sword> SWORDS = new ArrayList<>();

    private static float yaw, pitch;

    /** Giro y elevacion del laser (grados de Minecraft) para dibujar el cofre mirando por donde dispara. */
    public static float laserYaw() { return yaw; }
    public static float laserPitch() { return pitch; }

    public static void clear() { SWORDS.clear(); ITEMS.clear(); tornado = null; axe = null; AXE_LIST.clear(); caught = null; hooked = null; }

    // ------------------------------------------------------------------ laser

    /** Un tick del laser (t desde 0). false = terminado. */
    public static boolean laser(ServerLevel l, Entity chest, Vec3 c, int t) {
        ServerPlayer p = nearest(l, c);
        if (t == 0) {
            pitch = 90;
            if (p != null) yaw = yawTo(c, p.position());
            Fx.send(l, Fx.CHARGE, null, c.add(0, -0.6, 0), c.add(0, -0.6, 0), LASER_COLOR, 2.2f, LASER_CHARGE);
            sound(l, c, SoundEvents.BELL_RESONATE, 5, 1.2f);
            sound(l, c, SoundEvents.ENDER_CHEST_OPEN, 3, 0.6f);
        }
        if (t == 2) sound(l, c, SoundEvents.ILLUSIONER_PREPARE_BLINDNESS, 5, 1.6f);
        if (t == 12) sound(l, c, SoundEvents.ILLUSIONER_PREPARE_BLINDNESS, 5, 1.1f);
        if (t < LASER_CHARGE) {
            if (p != null) yaw = yawTo(c, p.position());   // mientras carga sigue al jugador; al disparar se queda fija
            return true;
        }
        if (t == LASER_CHARGE) {
            sound(l, c, SoundEvents.EVOKER_PREPARE_SUMMON, 5, 0.5f);
            sound(l, c, SoundEvents.ENDERMAN_STARE, 5, 1.5f);
            sound(l, c, SoundEvents.ENDER_DRAGON_GROWL, 5, 0.5f);
        }
        pitch = 90 - BEAM_SPEED * (t - LASER_CHARGE);   // 1.0.21: hasta casi la vertical hacia arriba
        if (pitch < BEAM_END) return false;
        Vec3 d = Vec3.directionFromRotation(pitch, yaw), o = c.add(d.scale(1.3)), far = o.add(d.scale(230));
        BlockHitResult hit = l.clip(new ClipContext(o, far, ClipContext.Block.COLLIDER, ClipContext.Fluid.NONE, CollisionContext.empty()));
        boolean on = hit.getType() != HitResult.Type.MISS;
        Vec3 end = on ? hit.getLocation() : far;
        Fx.send(l, Fx.CLASER, chest, o, end, LASER_COLOR, 1.0f, 3);   // 1.0.21: mas grueso
        for (ServerPlayer pl : l.players()) {
            if (pl.isSpectator() || pl.distanceToSqr(c) > 250 * 250) continue;
            Vec3 body = pl.position().add(0, 0.9, 0);
            if (segDist(o, end, body) <= 2.3 || on && body.distanceTo(end) <= 4.5)
                cmd(l, "execute as " + pl.getStringUUID() + " at @s run function dke:f1/cph {d:16}");
        }
        if (on) {
            if (t % 5 == 0) l.playSound(null, end.x, end.y, end.z, SoundEvents.FIRECHARGE_USE, SoundSource.HOSTILE, 1.4f, 0.6f);
        }
        if (t % 8 == 0) sound(l, c, SoundEvents.BEACON_AMBIENT, 3, 1.8f);
        return true;
    }

    // ------------------------------------------------------------------ espadas

    /** DPB mod 1.0.21: un tick de SPIKES (t desde 0): 10 espadas, una cada 2 s. false = terminado (las espadas siguen solas). */
    public static boolean swords(ServerLevel l, Vec3 c, int t) {
        if (t == 0) sound(l, c, SoundEvents.ENDER_CHEST_OPEN, 3, 1.1f);
        if (t >= 8 && (t - 8) % SPIKE_EVERY == 0 && (t - 8) / SPIKE_EVERY < SPIKES) {
            ServerPlayer p = nearest(l, c);
            if (p != null) throwSword(l, c, p.position(), (t - 8) / SPIKE_EVERY);
        }
        return t < SWORDS_TIME;
    }

    private static void throwSword(ServerLevel l, Vec3 c, Vec3 at, int i) {
        double tx = at.x, tz = at.z;
        if (i % 3 == 2) {                                  // 1.0.21: casi todas a el; alguna cae cerca
            double an = l.random.nextDouble() * Math.PI * 2, r = 1.5 + 2.5 * l.random.nextDouble();
            tx += Math.cos(an) * r; tz += Math.sin(an) * r;
        }
        int h = l.getHeight(Heightmap.Types.MOTION_BLOCKING, Mth.floor(tx), Mth.floor(tz));
        double ty = h <= l.getMinBuildHeight() + 1 ? at.y : h;
        Sword s = new Sword();
        s.a = c.add(0, 0.6, 0);
        s.b = new Vec3(tx, ty + 0.05, tz);
        s.flight = 38 + l.random.nextInt(8);               // 1.0.21: mas lentas
        s.v = s.b.subtract(s.a).scale(1.0 / s.flight).add(0, 0.5 * G * s.flight, 0);
        SWORDS.add(s);
        Fx.send(l, Fx.SWORD, null, s.a, s.b, SWORD_COLOR, 1, s.flight);
        sound(l, c, SoundEvents.TRIDENT_THROW.value(), 2.5f, 0.7f + (i % 5) * 0.08f);
        sound(l, c, SoundEvents.PLAYER_ATTACK_SWEEP, 2, 1.3f);
    }

    private static Vec3 at(Sword s, double t) {
        return s.a.add(s.v.scale(t)).add(0, -0.5 * G * t * t, 0);
    }

    /** Vuelo, golpe y clavado de las espadas. Ejecutor: servidor (RaidChest.tick, con la raid en curso). */
    public static void tick(ServerLevel l) {
        for (Iterator<Sword> it = SWORDS.iterator(); it.hasNext(); ) {
            Sword s = it.next();
            s.t++;
            if (s.t <= s.flight) {
                Vec3 a = at(s, s.t - 1), b = at(s, s.t);
                for (ServerPlayer p : l.players()) {
                    if (p.isSpectator() || s.hit.contains(p.getUUID())) continue;
                    var box = p.getBoundingBox().inflate(0.35);
                    if (box.contains(b) || box.clip(a, b).isPresent() || s.t == s.flight && p.position().distanceTo(s.b) < 1.6) hurt(l, s, p);
                }
                if (s.t == s.flight) {
                    l.playSound(null, s.b.x, s.b.y, s.b.z, SoundEvents.TRIDENT_HIT_GROUND, SoundSource.HOSTILE, 2, 0.7f);
                    l.playSound(null, s.b.x, s.b.y, s.b.z, SoundEvents.ANVIL_LAND, SoundSource.HOSTILE, 0.6f, 1.8f);
                }
            } else if (s.t > s.flight + Fx.STUCK) it.remove();
        }
        // DPB mod 1.0.45: objetos del RANDOM RAIN: 2 de dano al tocar (los especiales no hacen dano y vuelven al cofre)
        for (Iterator<Drop> it = ITEMS.iterator(); it.hasNext(); ) {
            Drop d = it.next();
            d.t++;
            if (d.t > d.flight) { it.remove(); continue; }
            if (d.special) continue;
            Vec3 a = at(d, d.t - 1), b = at(d, d.t);
            for (ServerPlayer p : l.players()) {
                if (p.isSpectator() || d.hit.contains(p.getUUID())) continue;
                var box = p.getBoundingBox().inflate(0.3);
                if (box.contains(b) || box.clip(a, b).isPresent()) {
                    d.hit.add(p.getUUID());
                    cmd(l, "execute as " + p.getStringUUID() + " at @s run function dke:f1/cph {d:2}");
                }
            }
            if (d.t == d.flight && l.random.nextInt(4) == 0)
                l.playSound(null, d.b.x, d.b.y, d.b.z, SoundEvents.ITEM_FRAME_PLACE, SoundSource.HOSTILE, 0.8f, 0.6f + l.random.nextFloat() * 0.6f);
        }
    }

    private static void hurt(ServerLevel l, Sword s, ServerPlayer p) {
        s.hit.add(p.getUUID());
        cmd(l, "damage " + p.getStringUUID() + " 10 minecraft:player_attack");
        l.playSound(null, p.getX(), p.getY(), p.getZ(), SoundEvents.PLAYER_ATTACK_STRONG, SoundSource.HOSTILE, 1.5f, 0.8f);
    }

    // ------------------------------------------------------------------ DPB mod 1.0.45: RANDOM RAIN

    /** DPB mod 1.0.45: objetos del RANDOM RAIN (los ultimos SPECIAL los recupera el cofre; ChestFx los dibuja por indice). */
    public static final net.minecraft.world.item.Item[] RAIN_ITEMS = {
            net.minecraft.world.item.Items.STONE, net.minecraft.world.item.Items.COBBLESTONE, net.minecraft.world.item.Items.OAK_PLANKS,
            net.minecraft.world.item.Items.DIRT, net.minecraft.world.item.Items.END_STONE, net.minecraft.world.item.Items.OBSIDIAN,
            net.minecraft.world.item.Items.IRON_SWORD, net.minecraft.world.item.Items.DIAMOND_SWORD, net.minecraft.world.item.Items.STONE_AXE,
            net.minecraft.world.item.Items.BOW, net.minecraft.world.item.Items.TRIDENT, net.minecraft.world.item.Items.IRON_HELMET,
            net.minecraft.world.item.Items.GOLDEN_CHESTPLATE, net.minecraft.world.item.Items.CHAINMAIL_LEGGINGS, net.minecraft.world.item.Items.LEATHER_BOOTS,
            net.minecraft.world.item.Items.IRON_INGOT, net.minecraft.world.item.Items.GOLD_INGOT, net.minecraft.world.item.Items.COPPER_INGOT,
            net.minecraft.world.item.Items.NETHERITE_SCRAP, net.minecraft.world.item.Items.DIAMOND, net.minecraft.world.item.Items.EMERALD,
            net.minecraft.world.item.Items.COAL, net.minecraft.world.item.Items.REDSTONE, net.minecraft.world.item.Items.LAPIS_LAZULI,
            net.minecraft.world.item.Items.OAK_DOOR, net.minecraft.world.item.Items.IRON_DOOR, net.minecraft.world.item.Items.SPRUCE_DOOR,
            net.minecraft.world.item.Items.BUCKET, net.minecraft.world.item.Items.SHIELD, net.minecraft.world.item.Items.ANVIL,
            net.minecraft.world.item.Items.CAKE, net.minecraft.world.item.Items.FISHING_ROD, net.minecraft.world.item.Items.CLOCK,
            net.minecraft.world.item.Items.TOTEM_OF_UNDYING, net.minecraft.world.item.Items.GOLDEN_APPLE, net.minecraft.world.item.Items.ENCHANTED_GOLDEN_APPLE};
    public static final int SPECIAL = 3, RAIN_RISE = 50, RAIN_TIME = 290;   // DPB mod 1.0.47: sube mas (50) y llueve 10 s mas (290)
    /** DPB mod 1.0.47: gravedad de los objetos de la lluvia (mas lentos que las espadas); los especiales caen a la mitad. La misma en ChestFx. */
    public static final double G_RAIN = 0.022, G_SPECIAL = 0.5;
    private static final class Drop { Vec3 a, v, b; int t, flight; boolean special; double g; final Set<UUID> hit = new HashSet<>(); }
    private static final List<Drop> ITEMS = new ArrayList<>();
    private static int specials;

    // DPB mod 1.0.45: RANDOM RAIN: el cofre (estado RAIN, boca abajo) sube RAIN_RISE ticks y suelta 2 objetos por tick durante
    // RAIN_TIME ticks alrededor del jugador mas cercano (4 de cada 10 cerca de el); cada objeto hace 2 de dano (f1/cph). Hasta 3
    // veces cae un totem o una manzana dorada/encantada que el cofre recupera (sin dano). false = terminado (los que caen siguen
    // solos) / ejecutor: servidor (RaidChest.attack) / forzar: /dpbhook chest rain
    public static boolean rain(ServerLevel l, Vec3 c, int t) {
        if (t == 0) {
            specials = 0;
            pitch = 90;                                    // boca abajo (ChestFairy, estado RAIN)
            sound(l, c, SoundEvents.ENDER_CHEST_OPEN, 3, 0.7f);
            sound(l, c, SoundEvents.ILLUSIONER_MIRROR_MOVE, 3, 0.8f);
        }
        if (t == RAIN_RISE) { sound(l, c, SoundEvents.ITEM_PICKUP, 3, 0.5f); sound(l, c, SoundEvents.BUNDLE_DROP_CONTENTS, 3, 0.6f); }
        if (t >= RAIN_RISE && t < RAIN_RISE + RAIN_TIME) {
            ServerPlayer p = nearest(l, c);
            for (int k = 0; k < (t % 2 == 0 ? 2 : 1) && p != null; k++) drop(l, c, p.position(), t);   // DPB mod 1.0.47: 1,5 por tick (dura mas)
            if (t % 4 == 0) sound(l, c, SoundEvents.BUNDLE_DROP_CONTENTS, 1.6f, 0.8f + l.random.nextFloat() * 0.5f);
        }
        return t < RAIN_RISE + RAIN_TIME + 4;
    }

    // DPB mod 1.0.47: caen mas lentos (G_RAIN; los especiales a la mitad) y unos se dejan caer y otros salen lanzados hacia fuera /
    // ejecutor: servidor (rain) / forzar: /dpbhook chest rain
    private static void drop(ServerLevel l, Vec3 c, Vec3 at, int t) {
        double an = l.random.nextDouble() * Math.PI * 2, r = l.random.nextInt(10) < 4 ? l.random.nextDouble() * 2.5 : 2 + l.random.nextDouble() * 7;
        double tx = at.x + Math.cos(an) * r, tz = at.z + Math.sin(an) * r;
        int h = l.getHeight(Heightmap.Types.MOTION_BLOCKING, Mth.floor(tx), Mth.floor(tz));
        double ty = h <= l.getMinBuildHeight() + 1 ? at.y : h;
        Drop d = new Drop();
        d.a = c.add((l.random.nextDouble() - 0.5) * 0.8, -0.5, (l.random.nextDouble() - 0.5) * 0.8);
        d.b = new Vec3(tx, ty + 0.15, tz);
        // 3 especiales repartidos por la lluvia
        int idx;
        if (specials < SPECIAL && l.random.nextInt(120) == 0 || specials < SPECIAL && t == RAIN_RISE + RAIN_TIME - 1 - (SPECIAL - specials) * 12) {
            idx = RAIN_ITEMS.length - SPECIAL + specials++;
            d.special = true;
        } else idx = l.random.nextInt(RAIN_ITEMS.length - SPECIAL);
        float gm = d.special ? (float) G_SPECIAL : 1;
        d.g = G_RAIN * gm;
        double fall = Math.max(2, d.a.y - d.b.y);
        d.flight = Math.max(14, (int) Math.round(Math.sqrt(2 * fall / d.g)));
        if (!d.special && l.random.nextInt(3) == 0) d.flight = (int) (d.flight * 1.35);   // lanzado: sube un poco antes de caer
        d.v = d.b.subtract(d.a).scale(1.0 / d.flight).add(0, 0.5 * d.g * d.flight, 0);
        ITEMS.add(d);
        Fx.send(l, Fx.ITEM, null, d.a, d.b, idx, gm, d.flight);
    }

    private static Vec3 at(Drop d, double t) { return d.a.add(d.v.scale(t)).add(0, -0.5 * d.g * t * t, 0); }

    // ------------------------------------------------------------------ DPB mod 1.0.45: TORNADO HOLD

    public static final int TORNADO_KEY = 0x7DC0101, AXE_KEY = 0x7DC0102, T_HOLD = 50, T_MAX = 160;
    /** DPB mod 1.0.47: alto del tornado (antes 7: un 50 % mas grande). */
    private static final float T_SIZE = 10.5f;
    private static Vec3 tornado;
    private static ServerPlayer caught;
    private static int tCaught, tEnd;

    // DPB mod 1.0.45: TORNADO HOLD: un tornado pequeno sale bajo el cofre y persigue por el suelo al jugador mas cercano (0,3
    // bloques/tick, 8 s como mucho); si lo alcanza lo sube unos 10 bloques en T_HOLD ticks (2 de dano, f1/cph) y lo suelta con
    // caida lenta 4 s (para que la caida no haga mas dano). false = terminado / ejecutor: servidor (RaidChest.attack) /
    // forzar: /dpbhook chest tornado
    public static boolean tornado(ServerLevel l, Vec3 c, int t) {
        if (t == 0) {
            tornado = ground(l, c.x, c.z, c.y);
            caught = null; tCaught = 0; tEnd = 0;
            sound(l, tornado, SoundEvents.BREEZE_WIND_CHARGE_BURST.value(), 3, 0.6f);
            sound(l, tornado, SoundEvents.ELYTRA_FLYING, 2, 1.4f);
        }
        if (tornado == null) return false;
        if (tEnd > 0) {                                    // se deshace
            send(l, Fx.TORNADO, TORNADO_KEY, tornado, tornado, 0xCFEFFF, T_SIZE, 1);
            return ++tEnd < 4;
        }
        if (caught == null) {
            ServerPlayer p = nearest(l, tornado);
            if (p != null) {
                Vec3 d = new Vec3(p.getX() - tornado.x, 0, p.getZ() - tornado.z);
                double len = d.length();
                if (len < 2.1 && Math.abs(p.getY() - tornado.y) < 5) {   // DPB mod 1.0.47: tornado un 50 % mas grande
                    caught = p; tCaught = 0;
                    cmd(l, "execute as " + p.getStringUUID() + " at @s run function dke:f1/cph {d:2}");
                    sound(l, tornado, SoundEvents.BREEZE_JUMP, 3, 0.6f);
                    sound(l, tornado, SoundEvents.WIND_CHARGE_BURST.value(), 3, 0.7f);
                } else if (len > 0.01) {
                    Vec3 n = d.scale(Math.min(0.3, len) / len);
                    tornado = ground(l, tornado.x + n.x, tornado.z + n.z, tornado.y);
                }
            }
            if (t > T_MAX) tEnd = 1;
        } else {
            tCaught++;
            if (caught.isRemoved() || caught.isSpectator() || tCaught > T_HOLD) {
                if (!caught.isRemoved()) {
                    caught.addEffect(new net.minecraft.world.effect.MobEffectInstance(net.minecraft.world.effect.MobEffects.SLOW_FALLING, 80, 0, false, false));
                    caught.fallDistance = 0;
                }
                caught = null;
                tEnd = 1;
            } else {
                double top = tornado.y + 13, ang = tCaught * 0.45, rr = 0.9;
                Vec3 want = new Vec3(tornado.x + Math.cos(ang) * rr, Math.min(top, caught.getY() + 0.3), tornado.z + Math.sin(ang) * rr);
                Vec3 m = want.subtract(caught.position());
                caught.setDeltaMovement(m.x * 0.6, Mth.clamp(m.y * 0.9 + 0.08, -0.2, 0.42), m.z * 0.6);
                caught.hurtMarked = true;
                caught.fallDistance = 0;
            }
        }
        if (t % 12 == 0) sound(l, tornado, SoundEvents.ELYTRA_FLYING, 1.5f, 1.2f + l.random.nextFloat() * 0.4f);
        send(l, Fx.TORNADO, TORNADO_KEY, tornado, caught == null ? tornado : caught.position(), 0xCFEFFF, T_SIZE, 3);
        return true;
    }

    private static Vec3 ground(ServerLevel l, double x, double z, double fallback) {
        int h = l.getHeight(Heightmap.Types.MOTION_BLOCKING, Mth.floor(x), Mth.floor(z));
        return new Vec3(x, h <= l.getMinBuildHeight() + 1 ? fallback : h, z);
    }

    // ------------------------------------------------------------------ DPB mod 1.0.45: BUMERANXE

    public static final int AXE_OUT = 28, AXE_BACK = 70, AXES = 3, AXE_GAP = 12;
    /** DPB mod 1.0.47: un hacha del BUMERANXE (t0 = tick del ataque en que sale; key = AXE_KEY + indice). */
    private static final class Axe { Vec3 at, from, to, side; int t0, key; boolean done; }
    private static final List<Axe> AXE_LIST = new ArrayList<>();
    private static Axe axe;
    private static ServerPlayer hooked;

    // DPB mod 1.0.45: BUMERANXE: hacha que vuela en curva hasta donde estaba el jugador (AXE_OUT ticks) y vuelve al cofre por el
    // otro lado. Si toca a un jugador lo engancha y lo arrastra hasta el cofre, que lo muerde (10 de dano, f1/cph) y lo escupe.
    // DPB mod 1.0.47: lanza AXES hachas seguidas (una cada AXE_GAP ticks, curvas a lados alternos); solo una engancha a la vez y
    // las demas siguen su vuelo; false = terminado (todas de vuelta) / ejecutor: servidor (RaidChest.attack) / forzar: /dpbhook chest axe
    public static boolean axe(ServerLevel l, Vec3 c, int t) {
        if (t == 0) { AXE_LIST.clear(); hooked = null; axe = null; sound(l, c, SoundEvents.ENDER_CHEST_OPEN, 3, 0.9f); }
        if (t % AXE_GAP == 0 && t / AXE_GAP < AXES) {
            ServerPlayer p = nearest(l, c);
            if (p == null) { if (t == 0) return false; }
            else {
                Axe a = new Axe();
                a.from = c; a.to = p.position().add(0, 1, 0); a.at = c; a.t0 = t; a.key = AXE_KEY + AXE_LIST.size();
                Vec3 d = a.to.subtract(c);
                a.side = new Vec3(-d.z, 0, d.x).normalize().scale(Math.min(6, 1.5 + d.length() * 0.25) * (AXE_LIST.size() % 2 == 0 ? 1 : -1));
                AXE_LIST.add(a);
                sound(l, c, SoundEvents.TRIDENT_THROW.value(), 3, 0.6f + AXE_LIST.size() * 0.08f);
            }
        }
        boolean any = false;
        for (Axe a : AXE_LIST) {
            if (a.done) continue;
            if (axeStep(l, c, t - a.t0, a)) any = true;
            else a.done = true;
        }
        if (!any && t / AXE_GAP >= AXES - 1) { AXE_LIST.clear(); axe = null; return false; }
        return true;
    }

    private static boolean axeStep(ServerLevel l, Vec3 c, int t, Axe a) {
        Vec3 prev = a.at;
        if (hooked != null && axe == a) {                  // vuelve con el jugador enganchado
            Vec3 d = c.subtract(a.at);
            double len = d.length();
            a.at = len < 0.8 ? c : a.at.add(d.scale(0.8 / len));
            if (hooked.isRemoved() || hooked.isSpectator()) { hooked = null; axe = null; send(l, Fx.AXE, a.key, c, c, 0, 1, 1); return false; }
            Vec3 at = a.at.add(0, -1.2, 0);
            hooked.teleportTo(at.x, at.y, at.z);
            hooked.setDeltaMovement(Vec3.ZERO);
            hooked.hurtMarked = true;
            hooked.fallDistance = 0;
            if (len < 2.2) { bite(l, c, a); return false; }
            if (t % 6 == 0) sound(l, a.at, SoundEvents.CHAIN_STEP, 2, 0.7f);
        } else {
            if (t <= AXE_OUT) {
                double s = t / (double) AXE_OUT;
                a.at = a.from.lerp(a.to, 1 - (1 - s) * (1 - s)).add(a.side.scale(Math.sin(s * Math.PI)));
            } else {
                double s = Math.min(1, (t - AXE_OUT) / (double) (AXE_OUT + 4));
                a.at = a.to.lerp(c, s * s).subtract(a.side.scale(Math.sin(s * Math.PI)));
                if (s >= 1 || t > AXE_BACK) {
                    send(l, Fx.AXE, a.key, c, c, 0, 1, 1);
                    sound(l, c, SoundEvents.ENDER_CHEST_CLOSE, 2, 1.3f);
                    return false;
                }
            }
            if (hooked == null) for (ServerPlayer p : l.players()) {
                if (p.isSpectator()) continue;
                var box = p.getBoundingBox().inflate(0.45);
                if (box.contains(a.at) || box.clip(prev, a.at).isPresent()) {
                    hooked = p;
                    axe = a;
                    sound(l, a.at, SoundEvents.TRIDENT_HIT, 3, 0.6f);
                    sound(l, a.at, SoundEvents.CHAIN_PLACE, 3, 0.6f);
                    break;
                }
            }
            if (t % 5 == 0) sound(l, a.at, SoundEvents.PLAYER_ATTACK_SWEEP, 1.4f, 1.5f);
        }
        send(l, Fx.AXE, a.key, a.at, c, hooked != null && axe == a ? 1 : 0, 1, 3);
        return true;
    }

    private static void bite(ServerLevel l, Vec3 c, Axe a) {
        ServerPlayer p = hooked;
        hooked = null;
        send(l, Fx.AXE, a.key, c, c, 0, 1, 1);
        axe = null;
        cmd(l, "execute as " + p.getStringUUID() + " at @s run function dke:f1/cph {d:10}");
        Vec3 out = p.position().subtract(c).multiply(1, 0, 1);
        out = out.lengthSqr() < 1e-4 ? new Vec3(1, 0, 0) : out.normalize();
        p.setDeltaMovement(out.x * 0.9, 0.45, out.z * 0.9);
        p.hurtMarked = true;
        dpb.vfx.Orbs.send(l, "rcbite", null, c, dpb.vfx.Orbs.BURST, 0xFF3A5A, 1.4f, 12, 1);
        sound(l, c, SoundEvents.ENDER_CHEST_CLOSE, 3, 0.5f);
        sound(l, c, SoundEvents.EVOKER_FANGS_ATTACK, 3, 0.8f);
        sound(l, c, SoundEvents.PLAYER_ATTACK_CRIT, 3, 0.7f);
    }

    // ------------------------------------------------------------------ DPB mod 1.0.45: LITTLE SUPPORT

    public static final int SUPPORT_T = 100;
    private static final float SUPPORT_R = 6;
    private static Vec3 zone;

    // DPB mod 1.0.45: LITTLE SUPPORT: marca un circulo de radio 6 bajo el jugador mas cercano; a los 5 s cura del todo a los
    // mobs de la raid (dke.raider) que esten dentro (orbe BURST verde en cada uno). false = terminado / ejecutor: servidor
    // (RaidChest.attack) / forzar: /dpbhook chest support
    public static boolean support(ServerLevel l, Vec3 c, int t) {
        if (t == 0) {
            ServerPlayer p = nearest(l, c);
            if (p == null) return false;
            zone = ground(l, p.getX(), p.getZ(), p.getY());
            Fx.send(l, Fx.SUPPORT, null, zone, zone, 0x9CFF2C, SUPPORT_R, SUPPORT_T);
            sound(l, c, SoundEvents.ENDER_CHEST_OPEN, 3, 1.2f);
            sound(l, zone, SoundEvents.BEACON_ACTIVATE, 3, 1.6f);
            sound(l, zone, SoundEvents.AMETHYST_BLOCK_RESONATE, 3, 1.2f);
        }
        if (zone == null) return false;
        if (t % 20 == 10 && t < SUPPORT_T) sound(l, zone, SoundEvents.AMETHYST_BLOCK_CHIME, 2, 1.2f + t * 0.006f);
        if (t < SUPPORT_T) return true;
        int n = 0;
        for (net.minecraft.world.entity.LivingEntity m : l.getEntitiesOfClass(net.minecraft.world.entity.LivingEntity.class,
                new net.minecraft.world.phys.AABB(zone.x - SUPPORT_R, zone.y - 4, zone.z - SUPPORT_R, zone.x + SUPPORT_R, zone.y + 8, zone.z + SUPPORT_R),
                e -> e.getTags().contains("dke.raider") && e.isAlive())) {
            if (Mth.square(m.getX() - zone.x) + Mth.square(m.getZ() - zone.z) > SUPPORT_R * SUPPORT_R) continue;
            m.setHealth(m.getMaxHealth());
            dpb.vfx.Orbs.send(l, "rcheal" + m.getId(), null, m.position().add(0, m.getBbHeight() * 0.5, 0), dpb.vfx.Orbs.BURST, 0x9CFF2C, 1.1f, 14, 1);
            n++;
        }
        sound(l, zone, SoundEvents.BEACON_POWER_SELECT, 3, 1.5f);
        sound(l, zone, n > 0 ? SoundEvents.PLAYER_LEVELUP : SoundEvents.AMETHYST_BLOCK_BREAK, 2, 1.4f);
        zone = null;
        return false;
    }

    private static void send(ServerLevel l, int kind, int key, Vec3 a, Vec3 b, int color, float size, int life) {
        net.neoforged.neoforge.network.PacketDistributor.sendToPlayersInDimension(l, new dpb.vfx.VfxPayload(dpb.vfx.VfxPayload.BATTLEFX, key,
                a.x, a.y, a.z, b.x, b.y, b.z, color, size, life, kind, 0f));
    }

    // ------------------------------------------------------------------ comun

    static ServerPlayer nearest(ServerLevel l, Vec3 c) {
        ServerPlayer best = null;
        double bd = 120 * 120;
        for (ServerPlayer p : l.players()) {
            if (p.isSpectator()) continue;
            double d = p.distanceToSqr(c);
            if (d < bd) { bd = d; best = p; }
        }
        return best;
    }

    private static float yawTo(Vec3 c, Vec3 t) {
        return (float) Math.toDegrees(Math.atan2(-(t.x - c.x), t.z - c.z));
    }

    private static double segDist(Vec3 a, Vec3 b, Vec3 p) {
        Vec3 ab = b.subtract(a);
        double k = ab.lengthSqr() < 1e-6 ? 0 : Mth.clamp(p.subtract(a).dot(ab) / ab.lengthSqr(), 0, 1);
        return a.add(ab.scale(k)).distanceTo(p);
    }

    static void cmd(ServerLevel l, String s) {
        l.getServer().getCommands().performPrefixedCommand(l.getServer().createCommandSourceStack().withLevel(l).withSuppressedOutput(), s);
    }

    private static void sound(ServerLevel l, Vec3 c, SoundEvent s, float vol, float pitch) {
        l.playSound(null, c.x, c.y, c.z, s, SoundSource.HOSTILE, vol, pitch);
    }
}
