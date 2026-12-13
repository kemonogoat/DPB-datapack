package dpb.island;

import dpb.core.Scores;
import dpb.vfx.VfxPayload;
import net.minecraft.core.registries.Registries;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.sounds.SoundEvents;
import net.minecraft.sounds.SoundSource;
import net.minecraft.world.damagesource.DamageSource;
import net.minecraft.world.damagesource.DamageTypes;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.entity.boss.enderdragon.EndCrystal;
import net.minecraft.world.level.Level;
import net.minecraft.world.phys.AABB;
import net.minecraft.world.phys.Vec3;
import net.neoforged.neoforge.network.PacketDistributor;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Optional;

/**
 * DPB mod 1.0.35: VFX y disparos de las torres de Chaos Prison. Lo dibuja vfx.client.TowerFx (VfxPayload.TOWERFX, count =
 * efecto: 0 torre rota, 1 torre que se regenera, 2 carga de ataque, 3 ojo, 4 flecha nueva, 5 flecha que acierta, 6 llave de la jaula).
 * - Torre rota: al romper un cristal del End, llamaradas 2D en la torre durante 15 s.
 * - Regeneracion: las torres marcadas con dke.f1next (f1/next_pick) son las proximas en regenerarse (f1/p2); el progreso es
 *   $p2 dke.f1 / 400 y se manda cada 10 ticks.
 * - Flechas de las torres: proyectiles del servidor que atraviesan bloques (/dpbhook tower shot); el cliente las simula igual.
 * Ejecutor: servidor (onServerTick, EntityLeaveLevelEvent y /dpbhook tower). Forzar: /dpbhook tower broken|charge|regen|shot|eye.
 */
public final class TowerFx {
    private TowerFx() {}

    public static final int BROKEN = 0, REGEN = 1, CHARGE = 2, EYE = 3, SHOT = 4, SHOT_HIT = 5, KEY = 6;
    private static final List<Shot> SHOTS = new ArrayList<>();
    private static int nextId = 1, forcedRegen;
    private static Vec3 forcedAt = Vec3.ZERO;

    private static final class Shot { int id, age, life; Vec3 pos, vel; float grav, dmg; }

    // DPB mod 1.0.35: cada tick: mueve las flechas y manda el estado de las torres que se regeneran / ejecutor: servidor
    // (DragonPrimeBattle.onServerTick) / forzar: /dpbhook tower regen y /dpbhook tower shot
    public static void tick(ServerLevel end) {
        shotsTick(end);
        if (end.getGameTime() % 10 != 0) return;
        if (forcedRegen > 0) {
            forcedRegen -= 10;
            send(end, REGEN, 0, forcedAt, Vec3.ZERO, 0, 1 - forcedRegen / 400f, 40);
        }
        if (end.getDragons().isEmpty()) return;
        int p2 = Scores.get(end.getServer(), "$p2", "dke.f1", 0);
        float prog = Math.min(1f, Math.max(0f, p2 / 900f));   // DPB mod 1.0.43: regeneracion cada 900 ticks (f1/passives)
        for (Entity m : end.getEntities(net.minecraft.world.entity.EntityType.MARKER, new AABB(-160, -64, -160, 160, 320, 160), x -> x.getTags().contains("dke.f1next")))
            send(end, REGEN, 0, m.position(), Vec3.ZERO, 0, prog, 40);
    }

    // DPB mod 1.0.35: un cristal del End muere (no al quitarlo con discard) con un dragon en el End: llamaradas en su torre
    // 15 s / ejecutor: servidor (EntityLeaveLevelEvent) / forzar: romper un cristal en la pelea, o /dpbhook tower broken
    public static void onLeave(Entity e) {
        if (!(e instanceof EndCrystal c) || !(c.level() instanceof ServerLevel l) || l.dimension() != Level.END) return;
        if (c.getRemovalReason() != Entity.RemovalReason.KILLED || l.getDragons().isEmpty()) return;
        if (c.getY() < IslandLayout.PILLAR_GROUND_Y + 4 || Math.abs(c.getX()) > 150 || Math.abs(c.getZ()) > 150) return;
        broken(l, c.position());
    }

    public static int broken(ServerLevel l, Vec3 at) { send(l, BROKEN, 0, at, Vec3.ZERO, 0xFF4FE0, 1, 300); return 1; }

    public static int charge(ServerLevel l, Vec3 at) { send(l, CHARGE, 0, at, Vec3.ZERO, 0, 1, 34); return 1; }

    public static int regen(ServerLevel l, Vec3 at) { forcedAt = at; forcedRegen = 400; return 1; }

    // DPB mod 1.0.35: ojo de ender disparado por una torre (crystals/launcher/fire): el cliente lo dibuja girando, con aura y
    // chispas mientras exista la entidad (su item_display va vacio) / ejecutor: servidor / forzar: /dpb attack cp/t3
    public static int eye(ServerLevel l, Entity e) { send(l, EYE, e.getId(), e.position(), Vec3.ZERO, 0x2BD9C4, 1, 400); return 1; }

    // DPB mod 1.0.35: llave de la jaula (p1s/pk_spawn; kind 0 trial key naranja, 1 ominosa celeste): el cliente la dibuja girando,
    // flotando y con brillo mientras exista su item_display vacio / ejecutor: servidor / forzar: entrar en la Chaos Prison
    public static int key(ServerLevel l, Entity e, int kind) { send(l, KEY, e.getId(), e.position(), Vec3.ZERO, kind == 0 ? 0xFF9E38 : 0x54EDFF, kind, 400); return 1; }

    /**
     * DPB mod 1.0.35: flecha de torre que atraviesa bloques: sale de pos hacia dir a speed bloques/tick, con gravedad grav y
     * dano de flecha vanilla (techo de speed*dmg). Ejecutor: /dpbhook tower shot (funciones f1/hc_arrow, tb_arrow, x6t_drop2).
     * Forzar: execute at @p rotated ~ 0 positioned ^ ^1 ^4 run dpbhook tower shot 1.5 2 0.05
     */
    public static int shot(ServerLevel l, Vec3 pos, Vec3 dir, float speed, float dmg, float grav) {
        if (SHOTS.size() > 300) return 0;
        Shot s = new Shot();
        s.id = nextId++; s.pos = pos; s.vel = dir.normalize().scale(speed); s.grav = grav; s.dmg = dmg; s.life = 120;
        SHOTS.add(s);
        send(l, SHOT, s.id, pos, s.vel, 0xC7F2FF, grav, s.life);
        return 1;
    }

    private static void shotsTick(ServerLevel end) {
        if (SHOTS.isEmpty()) return;
        var holder = end.registryAccess().registryOrThrow(Registries.DAMAGE_TYPE).getHolderOrThrow(DamageTypes.ARROW);
        for (Iterator<Shot> it = SHOTS.iterator(); it.hasNext(); ) {
            Shot s = it.next();
            Vec3 a = s.pos, b = a.add(s.vel);
            ServerPlayer hit = null;
            for (ServerPlayer p : end.players()) {
                if (p.isSpectator() || p.isCreative() || !p.isAlive()) continue;
                Optional<Vec3> c = p.getBoundingBox().inflate(0.3).clip(a, b);
                if (c.isPresent() || p.getBoundingBox().inflate(0.3).contains(a)) { hit = p; break; }
            }
            if (hit != null) {
                float dmg = (float) Math.ceil(Math.min(s.vel.length() * s.dmg, 2.147483647E9));
                hit.hurt(new DamageSource(holder), dmg);
                Vec3 kb = s.vel.multiply(1, 0, 1);
                if (kb.lengthSqr() > 1e-4) hit.push(kb.normalize().x * 0.3, 0.05, kb.normalize().z * 0.3);
                end.playSound(null, hit.getX(), hit.getY(), hit.getZ(), SoundEvents.ARROW_HIT_PLAYER, SoundSource.HOSTILE, 0.8f, 1f);
                send(end, SHOT_HIT, s.id, hit.position().add(0, 1.1, 0), s.vel, 0xC7F2FF, 1, 0);
                it.remove();
                continue;
            }
            s.pos = b;
            s.vel = s.vel.scale(0.99).add(0, -s.grav, 0);
            if (++s.age > s.life || s.pos.y < end.getMinBuildHeight()) it.remove();
        }
    }

    /** Quita todas las flechas (f1/off, tb_end). */
    public static int clearShots(ServerLevel l) {
        for (Shot s : SHOTS) send(l, SHOT_HIT, s.id, s.pos, Vec3.ZERO, 0, 0, 0);
        SHOTS.clear();
        return 1;
    }

    private static void send(ServerLevel l, int kind, int ent, Vec3 a, Vec3 b, int color, float size, int life) {
        PacketDistributor.sendToPlayersInDimension(l, new VfxPayload(VfxPayload.TOWERFX, ent, a.x, a.y, a.z, b.x, b.y, b.z, color, size, life, kind, 0));
    }
}
