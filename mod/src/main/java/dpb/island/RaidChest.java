package dpb.island;

import dpb.core.Scores;
import dpb.mixin.DisplayAccess;
import dpb.vfx.Orbs;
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
 * DPB mod 1.0.20: tambien invoca al warden y al wither ($rbs dke.raid, raid/bs_sum) y ataca cada 10 s (contados solo mientras
 * no invoca ni ataca): EYE DASH y FURIOUS EYE DASH (dke:rc/eye, antes de Prime), LASER y ESPADAS (dpb.island.ChestAttacks).
 * Sigue volando mientras invoca y ataca. Forzar un ataque: /dpbhook chest eye|feye|laser|swords
 */
public final class RaidChest {
    private RaidChest() {}

    public static final String TAG = "dke.rchest";
    /** Estados que se mandan al cliente (life del paquete RAIDFX 3). */
    public static final int FLY = 0, OPEN = 1, DIE = 2, LASER = 3, THROW = 4;
    // DPB mod 1.0.34: 5 apagado en el suelo (descanso), 6 carga energia en el suelo (ultimos 8 s del descanso, con la intro)
    public static final int REST = 5, CHARGE = 6, CHARGE_AT = 160, RISE_AT = 24;
    /** DPB mod 1.0.45: 7 RANDOM RAIN (sube mas, boca abajo y sigue al jugador). */
    public static final int RAIN = 7;   // 1.0.20: 3 laser (mira por donde dispara), 4 lanza (ojo, espadas)
    /** DPB mod 1.0.47: 8 = el cofre, ya en el suelo, se rompe en pedazos (en DIE cae vacio y apagado). */
    public static final int BREAK = 8;
    /** DPB mod 1.0.47: ticks de las llamaradas del final hasta el ojo del centro. */
    public static final int FIN_GO = 40;
    private static final int FIN_MAX = 140, FIN_FLARES = 26;
    private static int landT, brokeAt;
    private static boolean formed;
    private static Vec3 eyeAt = Vec3.ZERO;
    /** DPB mod 1.0.20: ataques del cofre y espera entre ellos (ticks). */
    private static final int A_EYE = 1, A_FEYE = 2, A_LASER = 3, A_SWORDS = 4, EVERY = 300;   // 1.0.21: 15 s
    // DPB mod 1.0.45: RANDOM RAIN, TORNADO HOLD, BUMERANXE y LITTLE SUPPORT (dpb.island.ChestAttacks)
    private static final int A_RAIN = 5, A_TORNADO = 6, A_AXE = 7, A_SUPPORT = 8, A_LAST = A_SUPPORT;
    private static int atk, atkT, last, cd = EVERY, lastEye = A_FEYE;   // DPB mod 1.0.34: lastEye = el eye dash usado la ultima vez (se alternan)
    /** Ticks de temblor antes de romperse. */
    public static final int SHAKE = 26;
    private static final double REACH = 66, WALL = 7;

    private static Display.ItemDisplay ent;
    private static Vec3 pos = Vec3.ZERO, vel = Vec3.ZERO, goal = Vec3.ZERO;
    private static double alt = 5;
    private static int state, age, goalAge, hover, closeIn, stuck, dying = -1;
    // DPB mod 1.0.42: orbe que golpea al cofre al empezar el descanso: hitT = ticks desde que aparece (-1 = no hay); carga
    // HIT_CHARGE ticks en el suelo y vuela HIT_FLY hasta el cofre
    private static final int HIT_CHARGE = 18, HIT_FLY = 10, GOLD = 0xFFC84A;
    private static int hitT = -1;
    private static Vec3 hitFrom = Vec3.ZERO;

    /** Uno guardado con el mundo (se cerro a mitad de la raid) no vuelve: se crea otro. */
    public static void onJoin(EntityJoinLevelEvent e) {
        if (!e.getLevel().isClientSide() && e.loadedFromDisk() && e.getEntity().getTags().contains(TAG)) e.setCanceled(true);
    }

    public static void tick(ServerLevel end) {
        if (ent != null && ent.level() != end) { ent = null; dying = -1; }        // otro mundo
        int rd = Scores.get(end.getServer(), "$rd", "dke.raid", 0);
        BossOrb.tick(end, pos, rd == 1 && ent != null);   // DPB mod 1.0.34: orbe del jefe (oleadas 5 y 7)
        if (dying >= 0 && ent != null && rd != 1) { die(end); return; }
        // DPB mod 1.0.47: raid superada sin cofre (saltada): el ojo del centro sale ya / ejecutor: servidor / forzar: /dpb skip raid
        if (rd == 2 && (ent == null || ent.isRemoved()) && Scores.get(end.getServer(), "$rfx", "dke.raid", 0) != 2)
            Scores.set(end.getServer(), "$rfx", "dke.raid", 2);
        if (rd != 1) {
            if (ent == null) return;
            ChestAttacks.clear();
            atk = 0;
            if (rd == 2 && !ent.isRemoved()) { dying = 0; die(end); } else remove();
            return;
        }
        if (dying >= 0) remove();
        ChestAttacks.tick(end);                            // 1.0.20: espadas en vuelo o clavadas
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
        // DPB mod 1.0.34: descanso ($rr 1, $rt > 0): corta cualquier ataque (tambien el eye dash), cae al suelo apagado, en los
        // ultimos CHARGE_AT ticks carga energia y a RISE_AT ticks de la oleada vuelve a volar / ejecutor: servidor / forzar: /dpb skip wave
        int rt = Scores.get(end.getServer(), "$rt", "dke.raid", 0);
        if (Scores.get(end.getServer(), "$rr", "dke.raid", 0) == 1 && rt > RISE_AT) {
            if (state != REST && state != CHARGE && hitT < 0) {
                if (atk != 0 && atk <= A_FEYE || Scores.get(end.getServer(), "$on", "dke.edh", 0) == 1) ChestAttacks.cmd(end, "function dke:edh/clean");
                atk = 0;
                ChestAttacks.clear();
                if (state != FLY) { state = FLY; send(end); }
                hitStart(end);
            }
            if (hitT >= 0) {                               // DPB mod 1.0.42: sigue volando hasta que le da el orbe
                cd = EVERY;
                if (!hitTick(end)) {
                    fly();
                    ent.setPos(pos);
                    if (age % 10 == 0) send(end);
                    return;
                }
                state = REST;
                send(end);
                sound(end, SoundEvents.BEACON_DEACTIVATE, 3, 0.7f);
            }
            if (state == REST && rt <= CHARGE_AT) {
                state = CHARGE;
                send(end);
                sound(end, SoundEvents.BEACON_POWER_SELECT, 3, 0.6f);
                sound(end, SoundEvents.PORTAL_TRIGGER, 1.5f, 1.6f);
            }
            cd = EVERY;
            fall();
            ent.setPos(pos);
            if (age % 10 == 0) send(end);
            return;
        }
        if (hitT >= 0) { hitT = -1; Orbs.off(end, "rchit"); }   // DPB mod 1.0.42: el descanso acabo antes del golpe
        if (state == REST || state == CHARGE) {
            state = FLY;
            hover = 0;
            pick();
            send(end);
            sound(end, SoundEvents.BEACON_ACTIVATE, 3, 1.2f);
            sound(end, SoundEvents.ILLUSIONER_MIRROR_MOVE, 2, 1.4f);
        }
        boolean out = Scores.get(end.getServer(), "$rt", "dke.raid", 0) == -1 && Scores.get(end.getServer(), "$rq", "dke.raid", 0) > 0;
        // 1.0.20: tambien invoca al warden/wither; mientras invoca no ataca (se corta el ataque en curso)
        // DPB mod 1.0.34: solo mientras estalla el orbe ($rbt > 0); antes con $rbs se quedaba abierto toda la oleada 5 y 7
        out |= Scores.get(end.getServer(), "$rbt", "dke.raid", 0) > 0;
        if (out && atk != 0) atk = 0;
        if (!out && atk != 0) {
            attack(end);
        } else if (out) {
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
        } else if (state == FLY && --cd <= 0) start(end, 0);
        fly();
        ent.setPos(pos);
        if (stuck > 60) { remove(); return; }              // encerrado: reaparece en el centro
        if (age % 10 == 0) send(end);                      // tambien para quien acaba de llegar
        if (state == FLY && end.random.nextInt(70) == 0) sound(end, SoundEvents.AMETHYST_BLOCK_CHIME, 1.4f, 1.3f + end.random.nextFloat() * 0.5f);
    }

    // DPB mod 1.0.46: cada oleada desbloquea un ataque del cofre (1 eye dash, 2 espadas, 3 laser, 4 tornado, 5 lluvia, 6 hacha,
    // 7 apoyo); lee $rw dke.raid / ejecutor: servidor (start) / forzar: /dpbhook chest <ataque> ignora el desbloqueo
    private static final int[] UNLOCK = {0, 1, 1, 3, 2, 5, 4, 6, 7};   // por id de ataque: oleada en que se desbloquea
    private static int unlockWave(int a) { return a < UNLOCK.length ? UNLOCK[a] : 99; }

    // DPB mod 1.0.45: + RANDOM RAIN, TORNADO HOLD, BUMERANXE y LITTLE SUPPORT en la bolsa / ejecutor: servidor / forzar: /dpbhook chest rain|tornado|axe|support
    /** DPB mod 1.0.20: empieza un ataque (which 0 = al azar, sin repetir el anterior; el eye dash no si ya hay uno en marcha).
     *  Ejecutor: servidor. Forzar: /dpbhook chest eye|feye|laser|swords */
    private static boolean start(ServerLevel end, int which) {
        cd = EVERY;
        boolean eyeFree = Scores.get(end.getServer(), "$on", "dke.edh", 0) != 1;
        if (which == 0) {
            int[] pool = new int[A_LAST];
            int n = 0;
            int rw = Math.max(1, Scores.get(end.getServer(), "$rw", "dke.raid", 1));
            for (int a = A_EYE; a <= A_LAST; a++) if (a != last && (eyeFree || a > A_FEYE) && unlockWave(a) <= rw) pool[n++] = a;
            if (n == 0) return false;
            which = pool[end.random.nextInt(n)];
            // DPB mod 1.0.34: si toca eye dash, se alternan normal y furioso (antes casi siempre salia el furioso) / ejecutor: servidor / forzar: /dpbhook chest eye|feye
            if (which <= A_FEYE) which = lastEye == A_FEYE ? A_EYE : A_FEYE;
        }
        if (which <= A_FEYE) lastEye = which;
        atk = last = which;
        atkT = 0;
        state = which == A_LASER ? LASER : which == A_RAIN ? RAIN : THROW;
        if (which <= A_FEYE)
            ChestAttacks.cmd(end, String.format(java.util.Locale.ROOT, "execute in minecraft:the_end positioned %.2f %.2f %.2f run function dke:rc/eye {f:%d}", pos.x, pos.y, pos.z, which == A_FEYE ? 1 : 0));
        attack(end);
        return true;
    }

    /** DPB mod 1.0.20: un tick del ataque en curso; al acabar cierra la tapa y vuelve a contar 10 s. Ejecutor: servidor. */
    private static void attack(ServerLevel end) {
        boolean more = switch (atk) {
            case A_LASER -> ChestAttacks.laser(end, ent, pos, atkT);
            case A_SWORDS -> ChestAttacks.swords(end, pos, atkT);
            case A_RAIN -> ChestAttacks.rain(end, pos, atkT);          // DPB mod 1.0.45
            case A_TORNADO -> ChestAttacks.tornado(end, pos, atkT);
            case A_AXE -> ChestAttacks.axe(end, pos, atkT);
            case A_SUPPORT -> ChestAttacks.support(end, pos, atkT);
            default -> eyeBusy(end, atkT);                 // 1.0.21: eye dash: termina cuando la rueda echa a correr
        };
        atkT++;
        if (more) { if (atkT == 1 || atk == A_LASER || atk == A_RAIN && atkT % 10 == 0) send(end); return; }
        atk = 0;
        cd = EVERY;
        state = FLY;
        hover = 0;
        pick();
        send(end);
        sound(end, SoundEvents.ENDER_CHEST_CLOSE, 3, 0.9f);
    }

    /** DPB mod 1.0.21: el EYE SPIN DASH sigue siendo ataque del cofre hasta que alguna rueda (dke.edh.w) empieza a moverse
     *  (estado dke.edh 4 carrera o mas) o ya no queda ojo ni rueda; tope de 30 s. Ejecutor: servidor (attack). */
    private static boolean eyeBusy(ServerLevel end, int t) {
        if (t < 10) return true;
        if (t > 600) return false;
        boolean any = false;
        for (var e : end.getAllEntities()) {
            if (e.getType() == net.minecraft.world.entity.EntityType.MARKER && e.getTags().contains("dke.edh.w")) {
                if (Scores.get(e, "dke.edh", 0) >= 4) return false;
                any = true;
            } else if (e.getType() == net.minecraft.world.entity.EntityType.ITEM_DISPLAY && e.getTags().contains("dke.edh.e")) any = true;
        }
        return any;
    }

    /** DPB mod 1.0.21: /dpbhook chest <ataque> (spikes; swords tambien vale). */
    public static int force(ServerLevel end, String name) {
        if (ent == null || ent.isRemoved() || dying >= 0 || state == OPEN || state == REST || state == CHARGE) return 0;   // DPB mod 1.0.34: ni en el descanso
        int w = switch (name) { case "eye" -> A_EYE; case "feye" -> A_FEYE; case "laser", "beam" -> A_LASER; case "spikes", "swords" -> A_SWORDS;
            case "rain" -> A_RAIN; case "tornado" -> A_TORNADO; case "axe" -> A_AXE; case "support" -> A_SUPPORT; default -> 0; };   // DPB mod 1.0.45
        if (w == 0) return 0;
        atk = 0;
        return start(end, w) ? 1 : 0;
    }

    private static boolean spawn(ServerLevel end) {
        double h = height(0.5, 0.5);
        if (Double.isNaN(h)) return false;
        Display.ItemDisplay d = EntityType.ITEM_DISPLAY.create(end);
        if (d == null) return false;
        pos = new Vec3(0.5, h + 7, 0.5);
        vel = Vec3.ZERO;
        state = FLY; age = 0; hover = 0; stuck = 0; dying = -1; atk = 0; cd = EVERY;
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
        hitT = -1;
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
        // DPB mod 1.0.21: mientras dispara el CHEST BEAM se queda quieto (frena en pocos ticks). Forzar: /dpbhook chest laser
        if (state == LASER) { vel = vel.scale(0.5); pos = pos.add(vel); return; }
        // DPB mod 1.0.45: RANDOM RAIN: va hacia encima del jugador mas cercano (despacio) / forzar: /dpbhook chest rain
        if (state == RAIN && rng != null) {
            var pl = ent != null && ent.level() instanceof ServerLevel sl ? ChestAttacks.nearest(sl, pos) : null;
            if (pl != null) { goal = new Vec3(pl.getX(), 0, pl.getZ()); hover = 0; goalAge = 0; }
        }
        double dx = goal.x - pos.x, dz = goal.z - pos.z, len = Math.sqrt(dx * dx + dz * dz);
        Vec3 want = Vec3.ZERO;
        if (state != DIE) {                                // 1.0.20: sigue volando tambien al invocar y al atacar (mas despacio)
            if (hover > 0) { if (--hover == 0) pick(); }
            else if (state == RAIN) { if (len > 0.5) want = new Vec3(dx / len, 0, dz / len).scale(Math.min(0.3, len * 0.1)); }
            else if (len < 4 || ++goalAge > 200) { if (rng.nextInt(3) == 0) hover = 16 + rng.nextInt(26); else pick(); }
            else {
                // va en eses: empuje de lado que cambia despacio, como un hada
                double sp = (0.4 + 0.2 * Math.sin(age * 0.043)) * (state == FLY ? 1 : 0.55), side = 0.34 * Math.sin(age * 0.11) + 0.16 * Math.sin(age * 0.047 + 2);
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
        double ty = low + (state == OPEN ? 5 : state == RAIN ? 13 : alt) + 1.1 * Math.sin(age * 0.09) + 0.5 * Math.sin(age * 0.23);
        want = want.add(0, Mth.clamp((ty - pos.y) * 0.12, -0.35, 0.45), 0);
        vel = vel.lerp(want, state == OPEN ? 0.16 : 0.09);
        pos = pos.add(vel);
        stuck = inside ? stuck + 1 : 0;
    }

    // DPB mod 1.0.42: aparece el orbe dorado (OrbFx STAR) en un punto al azar de la isla, a 14-40 bloques del centro / ejecutor:
    // servidor (tick, al empezar el descanso) / forzar: /dpb skip wave hasta acabar la 3 o la 5
    private static void hitStart(ServerLevel end) {
        hitT = 0;
        hitFrom = null;
        for (int i = 0; i < 12 && hitFrom == null; i++) {
            double an = rng.nextDouble() * Math.PI * 2, r = 14 + rng.nextDouble() * 26, x = Math.cos(an) * r, z = Math.sin(an) * r, h = height(x, z);
            if (!Double.isNaN(h) && h < IslandLayout.CENTER_Y + 13) hitFrom = new Vec3(x, h + 1.6, z);
        }
        if (hitFrom == null) hitFrom = new Vec3(12, IslandLayout.CENTER_Y + 2, 0);
        Orbs.send(end, "rchit", null, hitFrom, Orbs.STAR, GOLD, 0.8f, -1, 0.2f);
        end.playSound(null, hitFrom.x, hitFrom.y, hitFrom.z, SoundEvents.AMETHYST_BLOCK_RESONATE, SoundSource.HOSTILE, 3, 0.7f);
        end.playSound(null, hitFrom.x, hitFrom.y, hitFrom.z, SoundEvents.BEACON_POWER_SELECT, SoundSource.HOSTILE, 2, 1.6f);
    }

    // DPB mod 1.0.42: carga el orbe y vuela en arco hasta el cofre; true = le acaba de dar (golpe pequeno: sale hacia arriba y cae
    // con fisica, fall) / ejecutor: servidor (tick) / forzar: /dpb skip wave hasta acabar la 3 o la 5
    private static boolean hitTick(ServerLevel end) {
        hitT++;
        if (hitT <= HIT_CHARGE) {
            if (hitT % 3 == 0) Orbs.send(end, "rchit", null, hitFrom, Orbs.STAR, GOLD, 0.8f, -1, hitT / (float) HIT_CHARGE);
            if (hitT == HIT_CHARGE) end.playSound(null, hitFrom.x, hitFrom.y, hitFrom.z, SoundEvents.ILLUSIONER_CAST_SPELL, SoundSource.HOSTILE, 2.4f, 1.6f);
            return false;
        }
        float q = Math.min(1, (hitT - HIT_CHARGE) / (float) HIT_FLY);
        Vec3 o = hitFrom.lerp(pos, q * q).add(0, Math.sin(q * Math.PI) * 3, 0);
        Orbs.send(end, "rchit", null, o, Orbs.STAR, GOLD, 0.8f, -1, 1);
        if (q < 1) return false;
        hitT = -1;
        Orbs.off(end, "rchit");
        Orbs.send(end, "rchitb", null, pos, Orbs.BURST, GOLD, 1.3f, 14, 1);
        Vec3 d = new Vec3(pos.x - hitFrom.x, 0, pos.z - hitFrom.z);
        d = d.lengthSqr() < 1e-4 ? Vec3.ZERO : d.normalize();
        vel = new Vec3(d.x * 0.32, 0.95, d.z * 0.32);
        sound(end, SoundEvents.GENERIC_EXPLODE.value(), 1.6f, 1.6f);
        sound(end, SoundEvents.ALLAY_HURT, 3, 0.8f);
        sound(end, SoundEvents.ENDER_CHEST_CLOSE, 3, 0.7f);
        return true;
    }

    // DPB mod 1.0.34: caida con gravedad hasta el suelo (rebota un poco) durante el descanso / ejecutor: servidor (tick) / forzar: /dpb skip wave
    // DPB mod 1.0.42: rebota mas (0.45) tras el golpe del orbe
    private static void fall() {
        double h = height(pos.x, pos.z), floor = (Double.isNaN(h) ? IslandLayout.CENTER_Y : h) + 1.15;
        vel = new Vec3(vel.x * 0.85, vel.y - 0.06, vel.z * 0.85);
        pos = pos.add(vel);
        if (pos.y < floor) {
            pos = new Vec3(pos.x, floor, pos.z);
            vel = new Vec3(vel.x * 0.5, vel.y < -0.25 ? -vel.y * 0.45 : 0, vel.z * 0.5);
        }
    }

    // DPB mod 1.0.47: FINAL DE LA RAID (wither muerto, $rd 2): de las grietas de Dragon Blood salen a la vez llamaradas largas
    // hacia el centro (y una del propio cofre) que llegan en FIN_GO ticks y forman el ojo de ender (finale: $rfx dke.raid 2 ->
    // p1s/s1 llama a p1s/to_s2: outro de la raid y ojo). El cofre se queda vacio y apagado (DIE), cae al suelo y a los pocos
    // ticks de tocarlo se rompe en pedazos (BREAK + trozos de obsidiana) / ejecutor: servidor (tick) / forzar: /dpb skip raid
    private static void die(ServerLevel end) {
        if (dying == 0) {
            state = DIE;
            formed = false; landT = 0; brokeAt = -1;
            vel = new Vec3(vel.x * 0.3, Math.min(vel.y, 0.1), vel.z * 0.3);
            send(end);
            eyeAt = eye(end);
            flares(end);
            sound(end, SoundEvents.ALLAY_HURT, 3, 0.7f);
            sound(end, SoundEvents.BEACON_DEACTIVATE, 3, 0.6f);
            sound(end, SoundEvents.ENDER_CHEST_CLOSE, 3, 0.5f);
        }
        if (dying == FIN_GO || dying >= FIN_MAX) finale(end);
        if (ent != null && !ent.isRemoved() && state == DIE) {
            fall();
            ent.setPos(pos);
            double h = height(pos.x, pos.z), floor = (Double.isNaN(h) ? IslandLayout.CENTER_Y : h) + 1.15;
            if (pos.y <= floor + 0.02) landT++;
            if (landT == 1) { sound(end, SoundEvents.ANVIL_LAND, 1.6f, 0.6f); sound(end, SoundEvents.ENDER_CHEST_CLOSE, 3, 0.4f); }
            if (landT >= 7 || dying >= FIN_MAX) shatter(end);
        }
        dying++;
        if (formed && (brokeAt >= 0 && dying - brokeAt > 4 || ent.isRemoved())) remove();   // los pedazos los sigue dibujando el cliente
    }

    /** DPB mod 1.0.47: el ojo de ender del centro (donde lo pone p1s/eye_at). */
    private static Vec3 eye(ServerLevel end) {
        int h = end.getHeight(Heightmap.Types.MOTION_BLOCKING_NO_LEAVES, 0, 0);
        return new Vec3(0, (h <= end.getMinBuildHeight() + 1 ? IslandLayout.CENTER_Y : h) + 1.5, 0);
    }

    // DPB mod 1.0.47: llamaradas del final: una por cada tramo de grieta (FIN_FLARES sectores alrededor del centro) y la del cofre;
    // ent 1 en el paquete = llamarada larga que converge (BattleFx: sin charco, cola larga) / ejecutor: servidor (die)
    private static void flares(ServerLevel end) {
        Vec3[] best = new Vec3[FIN_FLARES];
        for (long col : Garden.Job.lavaPath.keySet()) {
            Vec3 a = CrackFlares.surface(end, col);
            if (a == null) continue;
            int sec = Math.floorMod((int) Math.floor(Math.atan2(a.z, a.x) / (Math.PI * 2) * FIN_FLARES), FIN_FLARES);
            if (best[sec] == null || a.horizontalDistanceSqr() > best[sec].horizontalDistanceSqr()) best[sec] = a;   // la mas lejana de cada sector
        }
        for (Vec3 a : best) if (a != null) flare(end, a, 0xB04CFF);
        flare(end, pos, 0x2CE0A8);
        end.playSound(null, eyeAt.x, eyeAt.y, eyeAt.z, SoundEvents.FIRECHARGE_USE, SoundSource.HOSTILE, 4, 0.4f);
        end.playSound(null, eyeAt.x, eyeAt.y, eyeAt.z, SoundEvents.BLAZE_SHOOT, SoundSource.HOSTILE, 4, 0.5f);
    }

    private static void flare(ServerLevel end, Vec3 a, int color) {
        double d = a.distanceTo(eyeAt);
        PacketDistributor.sendToPlayersInDimension(end, new VfxPayload(VfxPayload.BATTLEFX, 1, a.x, a.y, a.z, eyeAt.x, eyeAt.y, eyeAt.z,
                color, (float) (3 + d * 0.12), FIN_GO, 0, 0));
    }

    // DPB mod 1.0.47: las llamaradas llegan al centro: estallido y aviso a las funciones ($rfx 2: outro y ojo, p1s/s1) /
    // ejecutor: servidor (die) / forzar: /dpb skip raid
    private static void finale(ServerLevel end) {
        if (formed) return;
        formed = true;
        Scores.set(end.getServer(), "$rfx", "dke.raid", 2);
        Orbs.send(end, "rcfin", null, eyeAt, Orbs.BURST, 0xB04CFF, 2.4f, 18, 1);
        end.playSound(null, eyeAt.x, eyeAt.y, eyeAt.z, SoundEvents.END_PORTAL_FRAME_FILL, SoundSource.HOSTILE, 6, 0.6f);
        end.playSound(null, eyeAt.x, eyeAt.y, eyeAt.z, SoundEvents.GENERIC_EXPLODE.value(), SoundSource.HOSTILE, 3, 0.7f);
    }

    // DPB mod 1.0.47: el cofre se rompe en el suelo: estado BREAK (ChestFairy: pedazos del modelo) y trozos de obsidiana
    // (DebrisPayload) / ejecutor: servidor (die)
    private static void shatter(ServerLevel end) {
        if (brokeAt >= 0) return;
        brokeAt = dying;
        state = BREAK;
        send(end);
        java.util.List<dpb.vfx.DebrisPayload.Piece> bits = new java.util.ArrayList<>();
        var obs = net.minecraft.world.level.block.Blocks.OBSIDIAN.defaultBlockState();
        for (int i = 0; i < 12; i++) {
            double an = end.random.nextDouble() * Math.PI * 2, sp = 0.08 + end.random.nextDouble() * 0.22;
            bits.add(new dpb.vfx.DebrisPayload.Piece(pos.add(Math.cos(an) * 0.4, 0.2, Math.sin(an) * 0.4),
                    new Vec3(Math.cos(an) * sp, 0.25 + end.random.nextDouble() * 0.35, Math.sin(an) * sp), obs, 0.22f + end.random.nextFloat() * 0.25f, 50 + end.random.nextInt(30)));
        }
        PacketDistributor.sendToPlayersInDimension(end, new dpb.vfx.DebrisPayload(bits));
        sound(end, SoundEvents.ALLAY_DEATH, 3, 0.8f);
        sound(end, SoundEvents.GLASS_BREAK, 3, 0.6f);
        sound(end, SoundEvents.STONE_BREAK, 3, 0.5f);
        sound(end, SoundEvents.GENERIC_EXPLODE.value(), 1.6f, 1.4f);
    }

    private static void sound(ServerLevel end, net.minecraft.sounds.SoundEvent s, float vol, float pitch) {
        end.playSound(null, pos.x, pos.y, pos.z, s, SoundSource.HOSTILE, vol, pitch);
    }

    private static void send(ServerLevel end) {
        // 1.0.20: x2/y2 = giro y elevacion del laser (el cofre se da la vuelta y mira por donde dispara)
        PacketDistributor.sendToPlayersInDimension(end, new VfxPayload(VfxPayload.RAIDFX, ent.getId(), pos.x, pos.y, pos.z,
                ChestAttacks.laserYaw(), ChestAttacks.laserPitch(), 0, age == 0 ? 1 : 0, 0, state, 3, 0));   // DPB mod 1.0.34: color 1 = recien aparecido (ChestFx.birth)
    }
}
