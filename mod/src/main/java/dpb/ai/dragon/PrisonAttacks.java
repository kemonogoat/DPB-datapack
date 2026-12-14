package dpb.ai.dragon;

import dpb.core.Scores;
import dpb.island.TempBlocks;
import net.minecraft.core.BlockPos;
import net.minecraft.core.registries.BuiltInRegistries;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.sounds.SoundEvent;
import net.minecraft.sounds.SoundSource;
import net.minecraft.util.Mth;
import net.minecraft.util.RandomSource;
import net.minecraft.world.effect.MobEffectInstance;
import net.minecraft.world.effect.MobEffects;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.entity.EntityType;
import net.minecraft.world.entity.boss.enderdragon.EnderDragon;
import net.minecraft.world.level.block.Blocks;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.level.levelgen.Heightmap;
import net.minecraft.world.phys.Vec3;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.UUID;

/**
 * DPB mod 1.0.40: ataques de la Chaos Prison sacados de las variantes del DKE viejo (tanda 1), adaptados al dragon fijo en la jaula y
 * con VFX del mod. El ataque lo arranca cpn/a<id> con /dpbhook cpx <nombre> y acaba solo: pone $cpx dke.f1 a 0 y cpn/a<id> llama a
 * f1/atk_end. Si $a dke.f1 deja de ser su id (cp/stop, fin de fase) se corta y limpia.
 * 26 SLAM (Zombie/vanilla): 3 ondas que salen del suelo bajo la jaula; se esquivan saltando.
 * 27 METEORS (vanilla): 16 meteoritos con marca en el suelo, la mitad sobre jugadores.
 * 28 END RODS (vanilla): 3 anillos de varas del End que brotan del suelo hacia fuera.
 * 29 SIRVIENTES (Zombie, Skeletal, Nether, Tyrant, Desert, Moss): 3 sirvientes de un tipo al azar junto a cada jugador (max 3).
 * 30 REBOTE (Moss): 3 pulsos; quien esta en el suelo sale despedido hacia arriba.
 * 31 SONIC BOOM (Sculk): 3 rayos sonicos a jugadores en el suelo.
 * 32 IGLU (Frost): cupula de hielo sobre hasta 3 jugadores; al romperse congela a quien siga dentro.
 * DPB mod 1.0.41 (tanda 2):
 * 33 HECHIZO (Elder): uno al azar: colmillos que se cierran sobre cada jugador, levitacion o 3 vex por jugador.
 * 34 LASER (Beacon): 2 haces opuestos que barren el suelo dando una vuelta entera.
 * 35 BOLAS DE FUEGO (Desert): 10 bolas de fuego a los jugadores, estallan al chocar.
 * 36 RAYOS (Thunder): 3 tandas de rayos con marca previa sobre jugadores y al azar.
 * 37 MISILES (Artillery): 6 cohetes que suben y caen sobre marcas en el suelo (las minas ya estaban en la Chaos Prison).
 * 38 AMATISTAS (Last): 3 rafagas de amatistas que persiguen un poco a los jugadores.
 * 39 LASERES + ONDA (10k): un laser por jugador (max 5) que lo persigue con retraso y al final una onda desde la jaula.
 * Dano: f1/cph (magia, enfriamiento de 1 s). Ejecutor: servidor (tick). Forzar: /dpb attack cp/a26 ... cp/a32.
 */
public final class PrisonAttacks {
    private PrisonAttacks() {}

    public static final String[] NAMES = {"slam", "meteors", "rods", "servants", "bounce", "sonic", "igloo", "spell", "sweep", "fireballs", "thunder", "missiles", "amethysts", "lasers"};
    private static final int FIRST_ID = 26;
    private static final String[] SERVANTS = {"zombie", "skeletal", "nether", "tyrant", "desert", "moss"};
    private static final int[] SERVANT_COL = {0x3FA34D, 0xE8E2C8, 0xFF7A1A, 0x6A5A8C, 0xE0B060, 0x7CC24A};

    private static int kind = -1, t, sub;
    private static final List<double[]> EVENTS = new ArrayList<>();   // {tick, x, y, z, extra}
    private static final Set<UUID> HIT = new HashSet<>();
    private static final List<double[]> IGLOOS = new ArrayList<>();   // {tick fin, x, y, z}

    // DPB mod 1.0.40: arranca un ataque por nombre / ejecutor: cpn/a26..a32 (dragon) / forzar: /dpb attack cp/a26
    public static int start(ServerLevel end, String name) {
        int k = List.of(NAMES).indexOf(name.toLowerCase(Locale.ROOT));
        if (k < 0) return 0;
        clear(end);
        kind = k;
        t = 0;
        sub = end.random.nextInt(SERVANTS.length);
        Scores.set(end.getServer(), "$cpx", "dke.f1", 1);
        return 1;
    }

    // DPB mod 1.0.40: corta el ataque en curso / ejecutor: tick o /dpbhook cpx stop / forzar: /dpb attack cp/stop
    public static void clear(ServerLevel end) {
        kind = -1;
        for (Proj pr : PROJ) if (pr.e != null) pr.e.discard();
        PROJ.clear();
        LASERS.clear();
        EVENTS.clear();
        HIT.clear();
        Scores.set(end.getServer(), "$cpx", "dke.f1", 0);
    }

    public static void tick(ServerLevel end) {
        igloos(end);
        if (kind < 0) return;
        MinecraftServer srv = end.getServer();
        EnderDragon d = dragon(end);
        if (d == null || Scores.get(srv, "$a", "dke.f1", 0) != FIRST_ID + kind) { clear(end); return; }
        t++;
        Vec3 c = d.position();
        Vec3 g = ground(end, c.x, c.z);
        boolean done = switch (kind) {
            case 0 -> slam(end, d, c, g);
            case 1 -> meteors(end, d, c);
            case 2 -> rods(end, d, c, g);
            case 3 -> servants(end, d, c);
            case 4 -> bounce(end, d, c, g);
            case 5 -> sonic(end, d, c);
            case 6 -> igloo(end, d, c);
            case 7 -> spell(end, d, c);
            case 8 -> sweep(end, d, c);
            case 9 -> fireballs(end, d, c);
            case 10 -> thunder(end, d, c);
            case 11 -> missiles(end, d, c);
            case 12 -> amethysts(end, d, c);
            default -> lasers(end, d, c, g);
        };
        projectiles(end);
        if (done) clear(end);
    }

    // ---- 26 SLAM: ondas de 36 bloques en 40 ticks (radio con el mismo suavizado que "lines wave"); pega 6 en la banda si estas en el suelo
    private static boolean slam(ServerLevel end, EnderDragon d, Vec3 c, Vec3 g) {
        if (t == 1) { sound(end, c, "entity.ender_dragon.growl", 4f, 0.7f); fx(end, c, "lines charge %s 1.4 0 9B4DFF 30"); }
        if (t == 30 || t == 55 || t == 80) {
            EVENTS.add(new double[]{t, g.x, g.y, g.z, 0});
            sound(end, g, "entity.dragon_fireball.explode", 4f, 0.7f);
            fx(end, g, "lines wave %s 36 0 9B4DFF 40");
            fx(end, g, "puff boom %s 3 0.3 3 0 12 1.2 C9A0FF");
        }
        for (double[] e : EVENTS) {
            float q = (float) ((t - e[0]) / 40.0);
            if (q < 0 || q > 1) continue;
            double r = 36 * sm(q);
            for (ServerPlayer p : targets(end)) {
                if (!p.onGround() || Math.abs(p.getY() - e[2]) > 3) continue;
                double dist = Math.hypot(p.getX() - e[1], p.getZ() - e[3]);
                if (Math.abs(dist - r) > 1.3 || !HIT.add(key(p, (int) e[0]))) continue;
                hit(end, p, 6);
                p.setDeltaMovement(p.getDeltaMovement().add(0, 0.6, 0));
                p.hurtMarked = true;
            }
        }
        return t >= 125;
    }

    // ---- 27 METEORS: cada 8 ticks una marca; 24 ticks despues cae la columna de luz y estalla (7 en 3,5 bloques)
    private static boolean meteors(ServerLevel end, EnderDragon d, Vec3 c) {
        RandomSource r = end.random;
        if (t == 1) sound(end, c, "entity.ender_dragon.growl", 4f, 0.7f);
        if (t >= 20 && t <= 140 && t % 8 == 4) {
            List<ServerPlayer> ps = targets(end);
            double x, z;
            if (!ps.isEmpty() && r.nextBoolean()) {
                ServerPlayer p = ps.get(r.nextInt(ps.size()));
                x = p.getX() + r.nextGaussian() * 2.5; z = p.getZ() + r.nextGaussian() * 2.5;
            } else {
                double a = r.nextDouble() * Math.PI * 2, dd = 6 + r.nextDouble() * 34;
                x = c.x + Math.cos(a) * dd; z = c.z + Math.sin(a) * dd;
            }
            Vec3 m = ground(end, x, z);
            EVENTS.add(new double[]{t + 24, m.x, m.y, m.z, 0});
            fx(end, m, "lines mark %s 3 0 FF6A2A 26");
            sound(end, m, "entity.ender_dragon.shoot", 2f, 0.8f);
        }
        for (double[] e : EVENTS) {
            if ((int) e[0] != t) continue;
            Vec3 m = new Vec3(e[1], e[2], e[3]);
            fx(end, m, "lines drop %s 3 0 FF6A2A 20");
            fx(end, m, "blastwave %s 2.5");
            sound(end, m, "entity.generic.explode", 3f, 0.9f);
            for (ServerPlayer p : targets(end)) if (p.position().distanceTo(m) <= 3.5) hit(end, p, 7);
        }
        return t >= 180;
    }

    // ---- 28 END RODS: 3 anillos de 24 varas que avanzan 1 bloque cada 2 ticks hasta 40; cada vara pega 6 a 1,6 bloques
    // DPB mod 1.0.51: las varas ya no son bloques: el mod las dibuja como objetos 3D grandes que brotan del suelo (lines rods, un
    // paquete por anillo y paso) y pegan el doble (3 -> 6) / ejecutor: servidor (cpn/a28) / forzar: /dpbhook cpx rods
    private static boolean rods(ServerLevel end, EnderDragon d, Vec3 c, Vec3 g) {
        if (t == 1) { sound(end, c, "entity.ender_dragon.growl", 4f, 0.9f); fx(end, g, "lines ring %s 4 0 F2E6FF 20"); }
        for (int w = 0; w < 3; w++) {
            int s = t - 20 - w * 30;
            if (s < 0 || s % 2 != 0 || s / 2 > 40) continue;
            int dist = 3 + s / 2;
            if (dist % 4 == 0) sound(end, g, "block.amethyst_block.resonate", 2f, 1.6f);
            fx(end, g, "lines rods %s " + dist + " " + (w * 7.5) + " F2E6FF 12");
            for (int i = 0; i < 24; i++) {
                double a = Math.toRadians(i * 15 + w * 7.5);
                Vec3 p0 = ground(end, g.x + Math.cos(a) * dist, g.z + Math.sin(a) * dist);
                for (ServerPlayer p : targets(end))
                    if (Math.abs(p.getX() - p0.x) < 1.6 && Math.abs(p.getZ() - p0.z) < 1.6 && Math.abs(p.getY() - p0.y) < 2.6) hit(end, p, 6);
            }
        }
        return t >= 20 + 60 + 82 + 12;
    }

    // ---- 29 SIRVIENTES: aviso de sigilo en el suelo y a los 40 ticks 3 sirvientes del tipo elegido junto a cada jugador
    private static boolean servants(ServerLevel end, EnderDragon d, Vec3 c) {
        int col = SERVANT_COL[sub];
        String hex = String.format("%06X", col);
        if (t == 1) {
            sound(end, c, "entity.ender_dragon.growl", 4f, 0.65f);
            fx(end, c, "lines charge %s 1.2 0 " + hex + " 40");
            List<ServerPlayer> ps = targets(end);
            for (int i = 0; i < Math.min(3, ps.size()); i++) {
                ServerPlayer p = ps.get(i);
                for (int k = 0; k < 3; k++) {
                    double a = Math.toRadians(p.getYRot() + 90 + k * 120);
                    Vec3 s = ground(end, p.getX() + Math.cos(a) * 4, p.getZ() + Math.sin(a) * 4);
                    EVENTS.add(new double[]{41, s.x, s.y, s.z, 0});
                    fx(end, s, "sigil %s " + hex + " 1.6 42");
                }
            }
        }
        if (t == 41) {
            run(end, null, c, "kill @e[tag=dke.mob." + SERVANTS[sub] + "_servant,predicate=dke:dragon_lair]");
            for (double[] e : EVENTS) {
                Vec3 s = new Vec3(e[1], e[2], e[3]);
                fx(end, s, "raid hit %s " + hex + " 1.4");
                run(end, null, s, "function dke:spawns/" + SERVANTS[sub] + "_servant");
            }
            sound(end, c, "entity.evoker.prepare_summon", 4f, 0.7f);
        }
        return t >= 60;
    }

    // ---- 30 REBOTE: aviso en los pies de cada jugador y pulso verde; quien siga en el suelo sale despedido (4 de dano)
    private static boolean bounce(ServerLevel end, EnderDragon d, Vec3 c, Vec3 g) {
        if (t == 1) sound(end, c, "entity.ravager.roar", 4f, 0.65f);
        for (int pulse : new int[]{30, 60, 90}) {
            if (t == pulse - 18) for (ServerPlayer p : targets(end)) fx(end, p.position(), "lines ring %s 2.2 0 7CFF4D 18");
            if (t != pulse) continue;
            fx(end, g, "lines wave %s 40 0 7CFF4D 16");
            sound(end, g, "entity.slime.jump", 4f, 0.6f);
            for (ServerPlayer p : targets(end)) {
                if (!p.onGround()) continue;
                hit(end, p, 4);
                p.setDeltaMovement(p.getDeltaMovement().x, 1.3, p.getDeltaMovement().z);
                p.hurtMarked = true;
                p.addEffect(new MobEffectInstance(MobEffects.SLOW_FALLING, 30, 0, true, false));
                fx(end, p.position(), "puff glow %s 0.5 0.1 0.5 0.05 8 0.8 7CFF4D");
                sound(end, p.position(), "entity.ravager.stunned", 1f, 1.15f);
            }
        }
        return t >= 110;
    }

    // ---- 31 SONIC BOOM: carga y 3 rayos al jugador en el suelo mas cercano (7 en la linea y en 4 bloques del choque)
    private static boolean sonic(ServerLevel end, EnderDragon d, Vec3 c) {
        if (t == 1) { sound(end, c, "entity.warden.sonic_charge", 4f, 0.85f); fx(end, c, "lines charge %s 1.4 0 1FE0D0 40"); }
        if (t != 40 && t != 62 && t != 84) return t >= 100;
        ServerPlayer tg = null;
        for (ServerPlayer p : targets(end)) if (p.onGround() && (tg == null || p.distanceToSqr(c) < tg.distanceToSqr(c))) tg = p;
        if (tg == null) return false;
        Vec3 from = c.add(0, 1.5, 0), dir = tg.position().add(0, 1, 0).subtract(from).normalize(), at = from;
        for (int i = 0; i < 150; i++) {
            Vec3 n = at.add(dir);
            if (!end.getBlockState(BlockPos.containing(n)).getCollisionShape(end, BlockPos.containing(n)).isEmpty()) break;
            at = n;
        }
        sound(end, from, "entity.warden.sonic_boom", 4f, 0.85f);
        fx(end, from, "sonicburst %s 1.5");
        beam(end, from, at, "1FE0D0", 0.7f, 10);
        fx(end, at, "sonicburst %s 2.5");
        sound(end, at, "entity.generic.explode", 3f, 1.2f);
        for (ServerPlayer p : targets(end)) {
            Vec3 pp = p.position().add(0, 1, 0);
            double along = Mth.clamp(pp.subtract(from).dot(dir), 0, at.distanceTo(from));
            if (pp.distanceTo(at) <= 4 || pp.distanceTo(from.add(dir.scale(along))) <= 1.5) hit(end, p, 7);
        }
        return false;
    }

    // ---- 32 IGLU: aviso hexagonal y nevada 30 ticks; luego cupula de hielo compacto (radio 4) que dura 160 ticks
    private static boolean igloo(ServerLevel end, EnderDragon d, Vec3 c) {
        if (t == 1) {
            sound(end, c, "entity.ender_dragon.growl", 4f, 1.45f);
            List<ServerPlayer> ps = targets(end);
            for (int i = 0; i < Math.min(3, ps.size()); i++) {
                ServerPlayer p = ps.get(i);
                if (Math.abs(p.getX()) < 7 && Math.abs(p.getZ()) < 7) continue;
                Vec3 s = ground(end, p.getX(), p.getZ());
                EVENTS.add(new double[]{31, s.x, s.y, s.z, 0});
                fx(end, s, "lines hex %s 4.2 0 BFEFFF 32");
                sound(end, s, "block.snow.break", 2f, 0.85f);
            }
        }
        if (t == 31) for (double[] e : EVENTS) {
            BlockPos o = BlockPos.containing(e[1], e[2], e[3]);
            BlockState ice = Blocks.PACKED_ICE.defaultBlockState();
            for (int x = -4; x <= 4; x++) for (int y = 0; y <= 4; y++) for (int z = -4; z <= 4; z++) {
                double r = Math.sqrt(x * x + y * y + z * z);
                if (r < 3.5 || r > 4.5) continue;
                BlockPos bp = o.offset(x, y, z);
                if (end.getBlockState(bp).isAir()) TempBlocks.put(end, bp, ice, 160);
            }
            Vec3 s = new Vec3(e[1], e[2], e[3]);
            fx(end, s, "puff shard %s 2 2 2 0.05 20 1 BFEFFF");
            sound(end, s, "entity.dragon_fireball.explode", 2f, 1.7f);
            sound(end, s, "block.glass.break", 2f, 1.3f);
            IGLOOS.add(new double[]{end.getServer().getTickCount() + 160, e[1], e[2], e[3]});
        }
        return t >= 40;
    }

    // DPB mod 1.0.40: al romperse un iglu (TempBlocks ya lo quita) congela 6 a quien siga dentro / ejecutor: tick / forzar: cp/a32
    private static void igloos(ServerLevel end) {
        int now = end.getServer().getTickCount();
        IGLOOS.removeIf(e -> {
            if (now < e[0]) {
                if (now % 20 == 0) for (ServerPlayer p : targets(end))
                    if (p.position().distanceTo(new Vec3(e[1], e[2], e[3])) <= 4)
                        p.addEffect(new MobEffectInstance(MobEffects.MOVEMENT_SLOWDOWN, 30, 1, true, false));
                return false;
            }
            Vec3 s = new Vec3(e[1], e[2] + 1, e[3]);
            fx(end, s, "puff shard %s 2 2 2 0.05 30 1 BFEFFF");
            sound(end, s, "block.glass.break", 2f, 1f);
            for (ServerPlayer p : targets(end)) if (p.position().distanceTo(s) <= 5.5) hit(end, p, 6);
            return true;
        });
    }

    // ---- 33 HECHIZO: carga 40 ticks; colmillos (5 anillos que se cierran), levitacion o vex
    private static boolean spell(ServerLevel end, EnderDragon d, Vec3 c) {
        if (t == 1) {
            sound(end, c, "entity.evoker.prepare_spell", 4f, 0.85f);
            fx(end, c, "lines charge %s 1.3 0 E8E0FF 40");
            if (sub > 2) sub %= 3;
            if (sub == 0) for (ServerPlayer p : targets(end)) {
                Vec3 o = ground(end, p.getX(), p.getZ());
                EVENTS.add(new double[]{0, o.x, o.y, o.z, 0});
                fx(end, o, "lines ring %s 6 0 E8E0FF 40");
            }
        }
        if (t < 40) return false;
        if (t == 40) {
            sound(end, c, "entity.evoker.cast_spell", 4f, 0.85f);
            sound(end, c, "entity.ender_dragon.growl", 4f, 0.65f);
            if (sub == 1) for (ServerPlayer p : targets(end)) {
                if (!p.onGround()) continue;
                p.addEffect(new MobEffectInstance(MobEffects.LEVITATION, 40, 11, true, false));
                fx(end, p.position(), "puff portal %s 0.4 0.4 0.4 0.1 16 1 E8E0FF");
                sound(end, p.position(), "entity.shulker.shoot", 1f, 1.3f);
            }
            if (sub == 2) {
                List<ServerPlayer> ps = targets(end);
                for (int i = 0; i < Math.min(3, ps.size()); i++) {
                    Vec3 s = ps.get(i).position();
                    fx(end, s, "sigil %s E8E0FF 1.4 30");
                    run(end, null, s, "function dke:spawns/elder_servants");
                }
            }
        }
        if (sub == 0 && t <= 64 && (t - 40) % 6 == 0) {
            int ring = (t - 40) / 6;   // 0..4: radio 5, 4, 3, 2, 1
            double r = 5 - ring;
            for (double[] e : EVENTS) {
                int n = Math.max(4, (int) (r * 5));
                for (int i = 0; i < n; i++) {
                    double a = Math.PI * 2 * i / n + ring * 0.3;
                    Vec3 f = ground(end, e[1] + Math.cos(a) * r, e[3] + Math.sin(a) * r);
                    run(end, null, f, "summon evoker_fangs ~ ~ ~");
                }
                if (ring == 4) run(end, null, new Vec3(e[1], e[2], e[3]), "summon evoker_fangs ~ ~ ~");
            }
        }
        return t >= 80;
    }

    // DPB mod 1.0.53: los haces son el laser nuevo orbit (orbitBeam) / forzar: /dpb attack cp/a34
    // ---- 34 LASER: 2 haces opuestos que bajan del dragon al suelo (a 30 bloques) y giran 360 grados en 120 ticks; pegan 2 cada segundo
    private static boolean sweep(ServerLevel end, EnderDragon d, Vec3 c) {
        if (t == 1) { sound(end, c, "block.beacon.activate", 4f, 1.3f); fx(end, c, "lines charge %s 1.2 0 C4FFF7 30"); }
        if (t < 30 || t > 150) return t > 160;
        if (t % 10 == 0) sound(end, c, "block.beacon.ambient", 4f, 1.6f);
        Vec3 from = c.add(0, 1, 0);
        for (int k = 0; k < 2; k++) {
            double a = Math.PI * 2 * (t - 30) / 120.0 + k * Math.PI;
            Vec3 to = ground(end, c.x + Math.cos(a) * 30, c.z + Math.sin(a) * 30);
            orbitBeam(end, from, to, k);
            Vec3 dir = to.subtract(from);
            double len = dir.length();
            dir = dir.normalize();
            for (ServerPlayer p : targets(end)) {
                Vec3 pp = p.position().add(0, 0.9, 0);
                double along = Mth.clamp(pp.subtract(from).dot(dir), 0, len);
                if (pp.distanceTo(from.add(dir.scale(along))) <= 1.4) hit(end, p, 2);
            }
        }
        return false;
    }

    // ---- 35 BOLAS DE FUEGO: 10 bolas (una cada 8 ticks) hacia jugadores al azar; estallan al chocar (6 en 3 bloques)
    private static boolean fireballs(ServerLevel end, EnderDragon d, Vec3 c) {
        if (t == 1) sound(end, c, "entity.blaze.ambient", 4f, 0.85f);
        if (t >= 20 && t <= 92 && t % 8 == 4) {
            List<ServerPlayer> ps = targets(end);
            if (!ps.isEmpty()) {
                ServerPlayer p = ps.get(0);
                Vec3 from = c.add(0, 1, 0), dir = p.position().add(0, 1, 0).subtract(from).normalize();
                Proj pr = shoot(end, from, dir.scale(1.1), "minecraft:fire_charge", 1.6f, 0, 0, 6, 3);
                if (pr != null) run(end, null, from, "dpbvfx comet " + pr.e.getStringUUID() + " 1.2");
                sound(end, from, "entity.blaze.shoot", 3f, 0.8f);
            }
        }
        return t >= 100 && PROJ.isEmpty();
    }

    // ---- 36 RAYOS: 3 tandas (t20, t50, t80) de marcas; 14 ticks despues cae el rayo (solo visual) y pega 6 en 2,5 bloques
    private static boolean thunder(ServerLevel end, EnderDragon d, Vec3 c) {
        RandomSource r = end.random;
        if (t == 1) sound(end, c, "entity.lightning_bolt.thunder", 2f, 1f);
        if (t == 20 || t == 50 || t == 80) {
            List<Vec3> at = new ArrayList<>();
            for (ServerPlayer p : targets(end)) at.add(ground(end, p.getX(), p.getZ()));
            for (int i = 0; i < 6; i++) {
                double a = r.nextDouble() * Math.PI * 2, dd = 6 + r.nextDouble() * 34;
                at.add(ground(end, c.x + Math.cos(a) * dd, c.z + Math.sin(a) * dd));
            }
            for (Vec3 m : at) {
                EVENTS.add(new double[]{t + 14, m.x, m.y, m.z, 0});
                fx(end, m, "lines mark %s 2.5 0 FFF04D 16");
            }
        }
        for (double[] e : EVENTS) {
            if ((int) e[0] != t) continue;
            Vec3 m = new Vec3(e[1], e[2], e[3]);
            net.minecraft.world.entity.LightningBolt b = EntityType.LIGHTNING_BOLT.create(end);
            if (b != null) { b.moveTo(m); b.setVisualOnly(true); end.addFreshEntity(b); }
            fx(end, m, "lines zap %s 2 0 FFF04D 12");
            for (ServerPlayer p : targets(end)) if (Math.hypot(p.getX() - m.x, p.getZ() - m.z) <= 2.5 && Math.abs(p.getY() - m.y) < 4) hit(end, p, 6);
        }
        return t >= 100;
    }

    // ---- 37 MISILES: 6 cohetes que salen hacia arriba (20 ticks) y luego caen en picado sobre su marca (6 en 3,5 bloques)
    private static boolean missiles(ServerLevel end, EnderDragon d, Vec3 c) {
        RandomSource r = end.random;
        if (t == 1) sound(end, c, "block.dispenser.launch", 4f, 0.8f);
        if (t >= 10 && t <= 35 && t % 5 == 0) {
            List<ServerPlayer> ps = targets(end);
            Vec3 m;
            if (!ps.isEmpty() && r.nextInt(3) > 0) { ServerPlayer p = ps.get(0); m = ground(end, p.getX() + r.nextGaussian() * 2, p.getZ() + r.nextGaussian() * 2); }
            else { double a = r.nextDouble() * Math.PI * 2, dd = 6 + r.nextDouble() * 30; m = ground(end, c.x + Math.cos(a) * dd, c.z + Math.sin(a) * dd); }
            double a = Math.toRadians(t * 72);
            Proj pr = shoot(end, c.add(0, 2, 0), new Vec3(Math.cos(a) * 0.3, 1.2, Math.sin(a) * 0.3), "minecraft:firework_rocket", 1.4f, 0, 0, 6, 3.5);
            if (pr != null) {
                pr.target = m;
                pr.dive = 20;
                fx(end, m, "lines mark %s 3.5 0 FF4D4D 60");
                run(end, null, c, "dpbvfx trail " + pr.e.getStringUUID() + " FF7A3A 0.3 14 1");
            }
            sound(end, c, "entity.firework_rocket.launch", 3f, 0.65f);
        }
        return t >= 40 && PROJ.isEmpty();
    }

    // ---- 38 AMATISTAS: 3 rafagas (t20, t45, t70) de una amatista por jugador (max 5) que gira un poco hacia el (4 al dar)
    private static boolean amethysts(ServerLevel end, EnderDragon d, Vec3 c) {
        if (t == 1) sound(end, c, "block.amethyst_block.chime", 4f, 0.75f);
        if (t == 20 || t == 45 || t == 70) {
            List<ServerPlayer> ps = targets(end);
            sound(end, c, "block.amethyst_block.break", 4f, 0.75f);
            sound(end, c, "entity.ender_dragon.shoot", 2f, 1.7f);
            for (int i = 0; i < Math.min(5, ps.size()); i++) {
                ServerPlayer p = ps.get(i);
                Vec3 from = c.add(0, 1, 0), dir = p.position().add(0, 1, 0).subtract(from).normalize();
                Proj pr = shoot(end, from, dir.scale(0.9), "minecraft:amethyst_shard", 1.2f, 0, 0.06, 4, 0);
                if (pr != null) { pr.homing = p.getUUID(); run(end, null, from, "dpbvfx trail " + pr.e.getStringUUID() + " B061FF 0.25 12 1"); }
            }
        }
        return t >= 80 && PROJ.isEmpty();
    }

    // ---- 39 LASERES + ONDA: un laser por jugador (max 5) de t20 a t110 cuyo final persigue al jugador (3 cada segundo) y onda en t120
    private static final List<Object[]> LASERS = new ArrayList<>();   // {UUID jugador, Vec3 final}
    private static boolean lasers(ServerLevel end, EnderDragon d, Vec3 c, Vec3 g) {
        if (t == 1) { sound(end, c, "item.totem.use", 3f, 1.7f); fx(end, c, "lines charge %s 1.3 0 FF4DD2 20"); }
        if (t == 20) for (ServerPlayer p : targets(end)) { if (LASERS.size() < 5) LASERS.add(new Object[]{p.getUUID(), c}); }
        if (t >= 20 && t <= 110) {
            Vec3 from = c.add(0, 1, 0);
            if (t % 10 == 0) sound(end, c, "block.beacon.power_select", 3f, 2f);
            for (Object[] l : LASERS) {
                if (!(end.getEntity((UUID) l[0]) instanceof ServerPlayer p) || !p.isAlive()) continue;
                Vec3 e = (Vec3) l[1];
                e = e.add(p.position().add(0, 0.5, 0).subtract(e).scale(0.08));
                l[1] = e;
                beam(end, from, e, "FF4DD2", 0.35f, 2);
                if (t % 4 == 0) fx(end, e, "puff spark %s 0.2 0.2 0.2 0.05 2 0.5 FF4DD2");
                if (p.position().add(0, 0.5, 0).distanceTo(e) <= 1.5) hit(end, p, 3);
            }
        }
        if (t == 120) {
            LASERS.clear();
            EVENTS.add(new double[]{t, g.x, g.y, g.z, 0});
            sound(end, g, "entity.dragon_fireball.explode", 4f, 1.15f);
            fx(end, g, "lines wave %s 36 0 FF4DD2 40");
        }
        for (double[] e : EVENTS) {
            float q = (float) ((t - e[0]) / 40.0);
            if (q < 0 || q > 1) continue;
            double r = 36 * sm(q);
            for (ServerPlayer p : targets(end)) {
                if (!p.onGround() || Math.abs(p.getY() - e[2]) > 3) continue;
                if (Math.abs(Math.hypot(p.getX() - e[1], p.getZ() - e[3]) - r) > 1.3 || !HIT.add(key(p, (int) e[0]))) continue;
                hit(end, p, 6);
            }
        }
        return t >= 162;
    }

    // ---- proyectiles: item_display movido por el servidor (gravedad, giro hacia un jugador o picado a una marca); estallan al chocar
    private static final class Proj { Entity e; Vec3 pos, vel; double grav, turn, radius; int dmg, life, dive = -1; UUID homing; Vec3 target; }
    private static final List<Proj> PROJ = new ArrayList<>();

    private static Proj shoot(ServerLevel end, Vec3 from, Vec3 vel, String item, float scale, double grav, double turn, int dmg, double radius) {
        String nbt = "{id:\"minecraft:item_display\",Tags:[\"dke.cpn\",\"dke.cpxp\"],teleport_duration:1,billboard:\"center\",brightness:{block:15,sky:15},"
                + "item:{id:\"" + item + "\",count:1},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:["
                + scale + "f," + scale + "f," + scale + "f]}}";
        try {
            Entity e = EntityType.loadEntityRecursive(net.minecraft.nbt.TagParser.parseTag(nbt), end, x -> { x.moveTo(from.x, from.y, from.z, 0, 0); return x; });
            if (e == null || !end.addFreshEntity(e)) return null;
            Proj p = new Proj();
            p.e = e; p.pos = from; p.vel = vel; p.grav = grav; p.turn = turn; p.dmg = dmg; p.radius = radius;
            PROJ.add(p);
            return p;
        } catch (Exception ex) { return null; }
    }

    private static void projectiles(ServerLevel end) {
        PROJ.removeIf(p -> {
            p.life++;
            if (p.dive >= 0 && p.target != null) {
                if (--p.dive < 0) p.vel = p.target.subtract(p.pos).normalize().scale(1.6);
                else p.vel = p.vel.scale(0.9);
            }
            if (p.homing != null && end.getEntity(p.homing) instanceof ServerPlayer hp && hp.isAlive()) {
                Vec3 want = hp.position().add(0, 1, 0).subtract(p.pos).normalize().scale(p.vel.length());
                p.vel = p.vel.add(want.subtract(p.vel).scale(p.turn));
            }
            p.vel = p.vel.add(0, -p.grav, 0);
            Vec3 n = p.pos.add(p.vel);
            BlockPos bp = BlockPos.containing(n);
            boolean blocked = !end.getBlockState(bp).getCollisionShape(end, bp).isEmpty();
            ServerPlayer touched = null;
            for (ServerPlayer pl : targets(end)) if (pl.getBoundingBox().inflate(0.6).contains(n)) { touched = pl; break; }
            if (blocked || touched != null || p.life > 200) {
                if (p.life <= 200) {
                    fx(end, p.pos, p.radius > 0 ? "blastwave %s 1.6" : "puff shard %s 0.3 0.3 0.3 0.1 8 0.6 B061FF");
                    sound(end, p.pos, p.radius > 0 ? "entity.generic.explode" : "block.amethyst_block.break", 2.5f, 1.1f);
                    if (p.radius > 0) { for (ServerPlayer pl : targets(end)) if (pl.position().distanceTo(p.pos) <= p.radius) hit(end, pl, p.dmg); }
                    else if (touched != null) hit(end, touched, p.dmg);
                }
                p.e.discard();
                return true;
            }
            p.pos = n;
            p.e.teleportTo(n.x, n.y, n.z);
            return false;
        });
    }

    // DPB mod 1.0.53: laser que gira alrededor del centro con el laser nuevo (lines orbit, vfx.client.CpLasers): rojo fino; si cruza a un
    // jugador, grueso con estallido (VfxCommand mira la caja del jugador) / ejecutor: servidor (sweep) / forzar: /dpb attack cp/a34
    private static void orbitBeam(ServerLevel end, Vec3 a, Vec3 b, int k) {
        run(end, null, a, String.format(Locale.ROOT, "execute positioned %.2f %.2f %.2f facing %.2f %.2f %.2f run dpbvfx lines orbit ^ ^ ^ %.1f %d FF2030 3",
                a.x, a.y, a.z, b.x, b.y, b.z, a.distanceTo(b) + 1, k));
    }

    private static void beam(ServerLevel end, Vec3 a, Vec3 b, String col, float w, int life) {
        run(end, null, a, String.format(Locale.ROOT, "dpbvfx beam %.2f %.2f %.2f %.2f %.2f %.2f %s %.2f %d", a.x, a.y, a.z, b.x, b.y, b.z, col, w, life));
    }

    // ---- utilidades
    private static EnderDragon dragon(ServerLevel end) {
        for (EnderDragon d : end.getEntities(EntityType.ENDER_DRAGON, x -> x.getTags().contains("dke.started") && !x.getTags().contains("trueEnding_mirrordragon")))
            return d;
        return null;
    }

    private static List<ServerPlayer> targets(ServerLevel end) {
        List<ServerPlayer> l = new ArrayList<>();
        for (ServerPlayer p : end.players())
            if (!p.isSpectator() && !p.isCreative() && p.isAlive() && DragonTick.inLair(p)) l.add(p);
        java.util.Collections.shuffle(l, new java.util.Random(end.random.nextLong()));
        return l;
    }

    private static Vec3 ground(ServerLevel end, double x, double z) {
        return new Vec3(x, end.getHeight(Heightmap.Types.MOTION_BLOCKING, Mth.floor(x), Mth.floor(z)), z);
    }

    private static float sm(float x) { x = Mth.clamp(x, 0, 1); return x * x * (3 - 2 * x); }

    private static UUID key(ServerPlayer p, int n) { return new UUID(p.getUUID().getMostSignificantBits() ^ n, p.getUUID().getLeastSignificantBits()); }

    private static void hit(ServerLevel end, ServerPlayer p, int dmg) { run(end, p, p.position(), "function dke:f1/cph {d:" + dmg + "}"); }

    private static void fx(ServerLevel end, Vec3 at, String fmt) {
        run(end, null, at, "dpbvfx " + fmt.replace("%s", String.format(Locale.ROOT, "%.2f %.2f %.2f", at.x, at.y, at.z)));
    }

    private static void run(ServerLevel end, ServerPlayer as, Vec3 at, String cmd) {
        MinecraftServer srv = end.getServer();
        var src = srv.createCommandSourceStack().withSuppressedOutput().withPermission(4).withLevel(end).withPosition(at);
        if (as != null) src = src.withEntity(as);
        srv.getCommands().performPrefixedCommand(src, cmd);
    }

    private static void sound(ServerLevel end, Vec3 at, String id, float vol, float pitch) {
        SoundEvent s = BuiltInRegistries.SOUND_EVENT.get(ResourceLocation.withDefaultNamespace(id));
        if (s != null) end.playSound(null, at.x, at.y, at.z, s, SoundSource.HOSTILE, vol, pitch);
    }
}
