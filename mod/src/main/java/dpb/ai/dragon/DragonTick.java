package dpb.ai.dragon;

import dpb.core.Scores;
import net.minecraft.core.BlockPos;
import net.minecraft.core.particles.BlockParticleOption;
import net.minecraft.core.particles.ParticleTypes;
import net.minecraft.core.registries.Registries;
import net.minecraft.resources.ResourceLocation;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.sounds.SoundEvents;
import net.minecraft.sounds.SoundSource;
import net.minecraft.tags.TagKey;
import net.minecraft.util.Mth;
import net.minecraft.world.entity.EntityType;
import net.minecraft.world.entity.boss.enderdragon.EndCrystal;
import net.minecraft.world.entity.boss.enderdragon.EnderDragon;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.level.block.Blocks;
import net.minecraft.world.level.block.LiquidBlock;
import net.minecraft.world.level.block.state.BlockState;

/**
 * DPB mod 1.0.39: tick del dragon en Java (sustituye a dragons/ender_dragon_start y dragons/dragon_tick del DKE viejo, sin variantes ni
 * dificultad). Inicio (cada segundo, dragon nuevo en la guarida sin dke.started): tags dke.entity/dke.ticking/dke.started, $$dke.global
 * dke.alive 1, dke.phase 1, marca los cristales con dke.end_crystal, compat/perch_raise y $dke.regen_cd 0. Cada tick (sin pausa $pz, sin
 * dke.seq 1 ni dke.ret, fase distinta de 0): borra el agua que cae cerca del dragon y los explosivos (#dke:explosives, camas) a su
 * alrededor, con chispa de cama y sonido. Ejecutor: servidor (onServerTick, solo con jugadores en el End). Forzar: /summon ender_dragon
 * en el End (o /dpb summon).
 */
public final class DragonTick {
    private DragonTick() {}

    private static final TagKey<Block> EXPLOSIVES = TagKey.create(Registries.BLOCK, ResourceLocation.fromNamespaceAndPath("dke", "explosives"));

    /** Guarida del dragon (predicado dke:dragon_lair): |x| y |z| <= 100 en el End. */
    public static boolean inLair(net.minecraft.world.entity.Entity e) {
        return Math.abs(e.getX()) <= 100 && Math.abs(e.getZ()) <= 100;
    }

    public static void tick(ServerLevel end) {
        MinecraftServer srv = end.getServer();
        boolean second = srv.getTickCount() % 20 == 0;
        boolean paused = Scores.get(srv, "$pz", "dke.compat", 0) >= 1;
        for (EnderDragon d : end.getEntities(EntityType.ENDER_DRAGON, DragonTick::inLair)) {
            if (d.getTags().contains("trueEnding_mirrordragon")) continue;
            d.addTag("dke.entity");
            d.addTag("dke.ticking");
            if (!d.getTags().contains("dke.started")) {
                if (second) start(srv, end, d);
                continue;
            }
            if (paused || Scores.get(d, "dke.seq", 0) == 1 || d.getTags().contains("dke.ret") || Scores.get(d, "dke.phase", 0) == 0) continue;
            clean(end, d);
        }
    }

    /** Inicio del dragon (antes dragons/ender_dragon_start); tambien /dpbhook dragonstart (si/finish). */
    public static void start(MinecraftServer srv, ServerLevel end, EnderDragon d) {
        if (d.getTags().contains("dke.started") || d.getTags().contains("trueEnding_mirrordragon")) return;
        d.addTag("dke.entity");
        d.addTag("dke.ticking");
        d.addTag("dke.started");
        Scores.set(srv, "$$dke.global", "dke.alive", 1);
        for (EndCrystal c : end.getEntities(EntityType.END_CRYSTAL, DragonTick::inLair)) c.addTag("dke.end_crystal");
        Scores.set(d, "dke.phase", 1);
        var src = srv.createCommandSourceStack().withSuppressedOutput().withPermission(4).withLevel(end)
                .withEntity(d).withPosition(d.position());
        srv.getCommands().performPrefixedCommand(src, "function dke:compat/perch_raise");
        Scores.set(srv, "$dke.regen_cd", "dke.compat", 0);
    }

    /** Agua que cae (nivel 8) y explosivos junto al dragon (antes el principio de dragons/dragon_tick y dragons/bed_destroyed). */
    private static void clean(ServerLevel end, EnderDragon d) {
        int x = Mth.floor(d.getX()), y = Mth.floor(d.getY()), z = Mth.floor(d.getZ());
        BlockPos.MutableBlockPos p = new BlockPos.MutableBlockPos();
        BlockState air = Blocks.AIR.defaultBlockState();
        for (int dy = -5; dy <= 10; dy++)
            for (int dx = -6; dx <= 6; dx++)
                for (int dz = -6; dz <= 6; dz++) {
                    p.set(x + dx, y + dy, z + dz);
                    BlockState s = end.getBlockState(p);
                    if (s.is(Blocks.WATER) && s.getValue(LiquidBlock.LEVEL) == 8) end.setBlock(p, air, Block.UPDATE_CLIENTS);
                }
        boolean hit = false;
        for (int dy = -5; dy <= 0; dy++)
            for (int dx = -5; dx <= 5; dx++)
                for (int dz = -5; dz <= 5; dz++) {
                    p.set(x + dx, y + dy, z + dz);
                    if (end.getBlockState(p).is(EXPLOSIVES)) { end.setBlock(p, air, Block.UPDATE_CLIENTS); hit = true; }
                }
        if (!hit) return;
        end.sendParticles(new BlockParticleOption(ParticleTypes.BLOCK, Blocks.WHITE_BED.defaultBlockState()), d.getX(), d.getY() - 3, d.getZ(), 5, 1, 0.3, 1, 0.05);
        end.playSound(null, d.getX(), d.getY(), d.getZ(), SoundEvents.WITHER_BREAK_BLOCK, SoundSource.HOSTILE, 0.7f, 1.4f);
    }
}
