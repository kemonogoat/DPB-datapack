package dpb.island;

import it.unimi.dsi.fastutil.longs.Long2ObjectOpenHashMap;
import it.unimi.dsi.fastutil.objects.ObjectIterator;
import net.minecraft.core.BlockPos;
import net.minecraft.core.particles.ParticleTypes;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.sounds.SoundEvents;
import net.minecraft.sounds.SoundSource;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.level.Level;
import net.minecraft.world.level.LevelAccessor;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.level.block.Blocks;
import net.minecraft.world.level.block.state.BlockState;
import net.neoforged.neoforge.common.NeoForge;
import net.neoforged.neoforge.common.util.BlockSnapshot;
import net.neoforged.neoforge.event.entity.EntityMobGriefingEvent;
import net.neoforged.neoforge.event.level.BlockEvent;
import net.neoforged.neoforge.event.level.ExplosionEvent;

/**
 * Proteccion de la isla del End:
 * <ul>
 *   <li>Nadie rompe bloques en ninguna fase: ni jugadores (menos en creativo), ni mobs, ni el dragon, ni explosiones ni
 *       proyectiles (radio {@link #PROTECT_R}, incluye los islotes flotantes).</li>
 *   <li>Lo que se pone en la isla principal (radio {@link #ARENA_R}: bloques y cubos) desaparece a los 30 s. Mientras
 *       tanto quien lo puso lo puede volver a quitar.</li>
 * </ul>
 */
public final class ArenaGuard {
    static final int PROTECT_R = 250;
    static final int ARENA_R = 160;
    private static final int LIFE = 20 * 30;

    /** Bloques puestos: posicion -> (bloque, tick en que se va). */
    private record Placed(Block block, long expires) {}

    private static final Long2ObjectOpenHashMap<Placed> PLACED = new Long2ObjectOpenHashMap<>();

    private ArenaGuard() {}

    public static void register() {
        NeoForge.EVENT_BUS.addListener(ArenaGuard::onBreak);
        NeoForge.EVENT_BUS.addListener(ArenaGuard::onPlace);
        NeoForge.EVENT_BUS.addListener(ArenaGuard::onGrief);
        NeoForge.EVENT_BUS.addListener(ArenaGuard::onExplosion);
        NeoForge.EVENT_BUS.addListener(ArenaGuard::onSpawn);   // 1.0.5
    }

    /** 1.0.5: hay pelea (dragon, invocacion o Set of Fools): solo entonces puede haber mobs hostiles en la isla principal. */
    private static boolean fight(ServerLevel end) {
        return !end.getDragons().isEmpty() || dpb.core.Scores.get(end.getServer(), "$si", "dke.si", 0) > 0
                || dpb.core.Scores.get(end.getServer(), "$p1s", "dke.compat", 0) > 0;
    }

    /** 1.0.5: mob hostil o enderman de la naturaleza (sin etiquetas de las funciones ni nombre). */
    private static boolean wildHostile(net.minecraft.world.entity.Entity e) {
        if (!(e instanceof net.minecraft.world.entity.monster.Enemy) && !(e instanceof net.minecraft.world.entity.monster.EnderMan)) return false;
        if (e instanceof net.minecraft.world.entity.boss.enderdragon.EnderDragon || e.hasCustomName()) return false;
        for (String t : e.getTags()) if (t.startsWith("dke") || t.startsWith("trueEnding") || t.startsWith("bl_") || t.startsWith("tl_")) return false;
        return true;
    }

    /** 1.0.5: sin pelea no aparecen mobs hostiles ni endermans en la isla principal (el resto del End, normal). */
    private static void onSpawn(net.neoforged.neoforge.event.entity.living.FinalizeSpawnEvent e) {
        if (!(e.getLevel().getLevel() instanceof ServerLevel end) || end.dimension() != Level.END) return;
        var t = e.getSpawnType();
        if (t != net.minecraft.world.entity.MobSpawnType.NATURAL && t != net.minecraft.world.entity.MobSpawnType.CHUNK_GENERATION) return;
        if (!within(e.getX(), e.getZ(), ARENA_R) || !wildHostile(e.getEntity()) || fight(end)) return;
        e.setSpawnCancelled(true);
    }

    /** 1.0.5: cada segundo, sin pelea, los mobs hostiles y endermans que queden en la isla principal se van (nube de portal). */
    private static void clearHostiles(ServerLevel end) {
        if (fight(end)) return;
        for (var en : end.getEntities((net.minecraft.world.entity.Entity) null, new net.minecraft.world.phys.AABB(-ARENA_R, -64, -ARENA_R, ARENA_R, 320, ARENA_R), ArenaGuard::wildHostile)) {
            if (!within(en.getX(), en.getZ(), ARENA_R)) continue;
            end.sendParticles(ParticleTypes.REVERSE_PORTAL, en.getX(), en.getY() + 1, en.getZ(), 20, .4, .8, .4, .1);
            en.discard();
        }
    }

    private static boolean inEnd(LevelAccessor l) {
        return l instanceof Level lv && lv.dimension() == Level.END;
    }

    private static boolean within(double x, double z, int r) {
        return x * x + z * z < (double) r * r;
    }

    private static void onBreak(BlockEvent.BreakEvent e) {
        Player p = e.getPlayer();
        if (!inEnd(e.getLevel()) || p.isCreative() || !within(e.getPos().getX(), e.getPos().getZ(), PROTECT_R)) return;
        if (PLACED.remove(e.getPos().asLong()) != null) return; // lo puso un jugador: se puede quitar
        e.setCanceled(true);
    }

    private static void onPlace(BlockEvent.EntityPlaceEvent e) {
        if (!(e.getEntity() instanceof Player) || !inEnd(e.getLevel())) return;
        long until = ((Level) e.getLevel()).getGameTime() + LIFE;
        if (e instanceof BlockEvent.EntityMultiPlaceEvent m) {
            for (BlockSnapshot s : m.getReplacedBlockSnapshots()) track(s.getPos(), s.getCurrentState().getBlock(), until);
        } else {
            track(e.getPos(), e.getPlacedBlock().getBlock(), until);
        }
    }

    /** Liquido vaciado con un cubo por un jugador (BucketItemMixin). */
    public static void bucket(Level l, BlockPos pos) {
        if (l.dimension() != Level.END) return;
        track(pos, l.getBlockState(pos).getBlock(), l.getGameTime() + LIFE);
    }

    private static void track(BlockPos pos, Block b, long until) {
        if (within(pos.getX(), pos.getZ(), ARENA_R)) PLACED.put(pos.asLong(), new Placed(b, until));
    }

    private static void onGrief(EntityMobGriefingEvent e) {
        if (inEnd(e.getEntity().level()) && within(e.getEntity().getX(), e.getEntity().getZ(), PROTECT_R)) e.setCanGrief(false);
    }

    private static void onExplosion(ExplosionEvent.Detonate e) {
        if (!inEnd(e.getLevel())) return;
        e.getAffectedBlocks().removeIf(p -> within(p.getX(), p.getZ(), PROTECT_R));
    }

    /** Cada segundo (DragonPrimeBattle): quita lo que lleva 30 s puesto, si sigue ahi. */
    public static void tick(ServerLevel end) {
        clearHostiles(end);   // 1.0.5
        if (PLACED.isEmpty()) return;
        long now = end.getGameTime();
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        for (ObjectIterator<Long2ObjectOpenHashMap.Entry<Placed>> it = PLACED.long2ObjectEntrySet().fastIterator(); it.hasNext(); ) {
            Long2ObjectOpenHashMap.Entry<Placed> en = it.next();
            Placed pl = en.getValue();
            // el fastIterator reutiliza la entrada: tras it.remove() su valor puede ser null (crash 1.0.0). Leer antes.
            if (pl == null) { it.remove(); continue; }
            if (pl.expires() > now) continue;
            long key = en.getLongKey();
            it.remove();
            p.set(key);
            if (!end.isLoaded(p)) continue;
            BlockState s = end.getBlockState(p);
            if (!s.is(pl.block())) continue;
            end.setBlock(p, Blocks.AIR.defaultBlockState(), Block.UPDATE_ALL);
            end.sendParticles(ParticleTypes.REVERSE_PORTAL, p.getX() + .5, p.getY() + .5, p.getZ() + .5, 8, .3, .3, .3, .05);
            if (end.random.nextInt(3) == 0) end.playSound(null, p, SoundEvents.CHORUS_FRUIT_TELEPORT, SoundSource.BLOCKS, 0.4f, 1.6f);
        }
    }
}
