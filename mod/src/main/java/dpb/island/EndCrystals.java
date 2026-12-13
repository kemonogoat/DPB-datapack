package dpb.island;

import dpb.ai.dragon.DragonTick;
import dpb.core.Scores;
import net.minecraft.nbt.CompoundTag;
import net.minecraft.nbt.TagParser;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.sounds.SoundEvents;
import net.minecraft.sounds.SoundSource;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.entity.EntityType;
import net.minecraft.world.entity.Marker;
import net.minecraft.world.entity.boss.enderdragon.EndCrystal;
import net.minecraft.world.phys.AABB;

import java.util.List;

/**
 * DPB mod 1.0.39: cristales del End en Java (sustituye a crystals/end_crystal_tick, crystals/end_crystal_1s, crystals/regenerate,
 * tick_1s_entities/direct_end_crystal y el marcado de tag_entities; sin los tipos de cristal del DKE, que iban con las variantes).
 * - Cada tick: los cristales con base (ShowBottom) de la guarida llevan dke.entity/dke.ticking; en Set of Fools con $p1h 1 baja el
 *   dke.time de los cristales dke.end_crystal que no estan cargando (dke.charging), como antes.
 * - Cada segundo: baja $dke.regen_cd; cada cristal con base tiene su marcador dke.crystal (punto de regeneracion); un marcador sin
 *   cristal cuenta dke.time y, fuera de Chaos Prison, monologo, Set of Fools y Prime ($dke.f1, $seq, $p1s, $p3) y sin $dke.regen_cd,
 *   regenera el cristal (1 % por segundo entre 5 y 14 s, seguro a los 15 s; como mucho 2 veces por marcador, dke.state).
 * Las torres de DPB siguen regenerando con f1/regen_one, f1/a13_regen_one y compat/seq_regen_one.
 * Ejecutor: servidor (onServerTick, solo con jugadores en el End). Forzar: romper un cristal con base fuera de esas fases.
 */
public final class EndCrystals {
    private EndCrystals() {}

    private static final String MARKER = "{Tags:[\"dke.crystal\",\"dke.requires_dragon\",\"dke.entity\",\"dke.ticking\",\"dke.entity.technical\","
            + "\"smithed.entity\",\"smithed.strict\"],CustomName:'{\"translate\":\"entity.minecraft.end_crystal\"}',id:\"minecraft:marker\"}";

    public static void tick(ServerLevel end) {
        MinecraftServer srv = end.getServer();
        boolean timer = Scores.get(srv, "$p1s", "dke.compat", 0) == 1 && Scores.get(srv, "$p1h", "dke.compat", 0) == 1;
        List<? extends EndCrystal> crystals = end.getEntities(EntityType.END_CRYSTAL, DragonTick::inLair);
        for (EndCrystal c : crystals) {
            if (c.showsBottom()) { c.addTag("dke.entity"); c.addTag("dke.ticking"); }
            if (timer && c.getTags().contains("dke.end_crystal") && !c.getTags().contains("dke.charging")) {
                int v = Scores.get(c, "dke.time", 0);
                if (v >= 1) Scores.set(c, "dke.time", v - 1);
            }
        }
        if (srv.getTickCount() % 20 == 0) second(srv, end, crystals);
    }

    private static void second(MinecraftServer srv, ServerLevel end, List<? extends EndCrystal> crystals) {
        int cd = Scores.get(srv, "$dke.regen_cd", "dke.compat", 0);
        if (cd >= 1) Scores.set(srv, "$dke.regen_cd", "dke.compat", --cd);
        for (EndCrystal c : crystals)
            if (c.showsBottom() && end.getEntities(EntityType.MARKER, c.getBoundingBox().inflate(2), m -> m.getTags().contains("dke.crystal")
                    && m.distanceToSqr(c) <= 4).isEmpty()) spawnMarker(end, c);
        boolean blocked = Scores.get(srv, "$dke.f1", "dke.compat", 0) == 1 || Scores.get(srv, "$seq", "dke.compat", 0) == 1
                || Scores.get(srv, "$p1s", "dke.compat", 0) == 1 || Scores.get(srv, "$p3", "dke.compat", 0) == 1;
        for (Marker m : end.getEntities(EntityType.MARKER, e -> e.getTags().contains("dke.crystal"))) {
            if (!end.getEntities(EntityType.END_CRYSTAL, new AABB(m.position(), m.position()).inflate(2), e -> e.distanceToSqr(m) <= 4).isEmpty()) continue;
            int time = Scores.get(m, "dke.time", 0) + 1, state = Scores.get(m, "dke.state", 0);
            Scores.set(m, "dke.time", time);
            if (blocked || cd >= 1 || state > 1) continue;
            if (time >= 15 || (time >= 5 && end.random.nextFloat() < 0.01f)) { regenerate(srv, end, m, state); cd = 20; }
        }
    }

    private static void spawnMarker(ServerLevel end, EndCrystal c) {
        try {
            CompoundTag tag = TagParser.parseTag(MARKER);
            Entity e = EntityType.loadEntityRecursive(tag, end, x -> { x.moveTo(c.getX(), c.getY(), c.getZ(), 0, 0); return x; });
            if (e != null) end.addFreshEntity(e);
        } catch (Exception ignored) {}
    }

    /** Regenera el cristal del marcador (antes crystals/regenerate + regenerate/end_crystal_effects). */
    private static void regenerate(MinecraftServer srv, ServerLevel end, Marker m, int state) {
        Scores.set(srv, "$dke.regen_cd", "dke.compat", 20);
        Scores.set(m, "dke.time", 0);
        Scores.set(m, "dke.state", state + 1);
        EndCrystal c = new EndCrystal(end, m.getX(), m.getY(), m.getZ());
        c.setShowBottom(true);
        for (String t : new String[]{"dke.end_crystal", "dke.entity", "dke.ticking", "smithed.entity", "smithed.strict"}) c.addTag(t);
        end.addFreshEntity(c);
        for (var pl : end.players())
            if (DragonTick.inLair(pl)) {
                pl.playNotifySound(SoundEvents.ENCHANTMENT_TABLE_USE, SoundSource.HOSTILE, 0.7f, 0.7f);
                pl.playNotifySound(SoundEvents.GENERIC_EXPLODE.value(), SoundSource.HOSTILE, 0.455f, 1.2f);
            }
        var src = srv.createCommandSourceStack().withSuppressedOutput().withPermission(4).withLevel(end).withPosition(m.position());
        srv.getCommands().performPrefixedCommand(src, "dpbvfx puff boom ~ ~1.5 ~ 3 3 3 0 10 1 FFD0A0");
    }
}
