# YUNG's Better End Island — Dragon Prime Battle edition

Modified version of **YUNG's Better End Island** 3.1.2 (Minecraft 1.21.1) by **YUNGNICKYOUNG**,
licensed under the GNU LGPL v3 (see `LICENSE`). All credit for the original mod goes to its author.
This edition only exists to fit the Dragon Prime Battle datapack.

## Changes (3.1.2-dpb1)
- End pillars are placed 10 blocks further from the center (radius 54 -> 64) — `SpikeCacheLoader`.
- Pillars left at the old radius in existing worlds are removed on `/end_island reset` and when the dragon is re-summoned — `EndSpikeUtils.removeLegacyPillar`, `DragonRespawnStage`.
- The central tower is replaced by a bedrock spike buried in the ground (tip at portal Y + 21, same height as the original tower top), surrounded by a ring-shaped exit portal with a bedrock rim. The portal opens when the dragon dies and closes when it is re-summoned with 4 End Crystals on the rim — `BetterEndPodiumFeature`.
- The dragon egg is placed on the tip of the spike — `EndDragonFightMixin`.
- Summoning-crystal detection is slightly more tolerant in height — `EndCrystalUtils`.

## 3.1.2-dpb2
- End arrival point moved from (100, 50, 0) to (180, 56, 0), outside the main island (`world/DPBSpawn`, `mixin/EndPortalBlockMixin` redirects `ServerLevel.END_SPAWN_POINT` in `EndPortalBlock.getPortalDestination`; BEI platform reset/crying-obsidian code uses the new point).
- Bridge from the arrival platform to the island: end stone bricks, 5 wide (3 walkable + walls), end rods every 6 blocks, built once when the platform is created (`EndPlatformFeatureMixin`).
- No natural enderman spawns in `minecraft:the_end` (central island biome): NeoForge biome modifier `data/betterendisland/neoforge/biome_modifier/dpb_no_enderman.json`.
- No mutant enderman spawns there: adds `minecraft:the_end` to Mutant Monsters' tag `mutantmonsters:without_mutant_enderman_spawns`.

## 3.1.2-dpb3
- Pillar structures (`pillar_initial_*`, `pillar_guarded_*`, `pillar_broken_*`): the upper end stone brick ring (near the crystal on short pillars) is replaced by air; the base ring stays. It blocked part of the tower attacks of the Dragon Prime Battle datapack.

## 3.1.2-dpb4
- Pillar/tower clearing (`EndSpikeUtils.resetSpikes`, `removeLegacyPillar`, `DragonRespawnStage` SUMMONING_PILLARS, `BetterEndPodiumFeature.clearOldTower`) keeps the datapack garden island blocks (`EndSpikeUtils.keepIsland`: end stone, grass, dirt, glowstone, light blue wool, water, short grass, small flowers, pink petals, lily pads, logs, leaves).
- The explosion at the top of each pillar while it is summoned no longer breaks blocks (`ExplosionInteraction.NONE`; particles and sound kept).

## 3.1.2-dpb5
- Arrival point moved up to (180, 110, 0), above the crystals. The spawn platform template (`structure/spawn_platform.nbt`) is 4 blocks wider, longer and taller (11x26x11; columns 7 high).
- The bridge starts at the platform at y 108, has a short landing and goes down by end stone brick stairs (1 per block, with bricks below) to the island at y 54 (x 117). The dpb1-dpb4 flat bridge and the old platform are removed once.

## 3.1.2-dpb6
- Sonic Boom damage is halved only for the warden of the Dragon Prime Battle Set of Fools raid (entity tag `dke.rbw`); all other wardens are vanilla — `dpb/RaidWardenSonicBoom` (NeoForge `LivingIncomingDamageEvent`, registered in `BetterEndIslandNeoForge`).

## 3.1.2-dpb7
- The withers of the Dragon Prime Battle datapack (entity tags `dke.rbt` = Set of Fools raid, `dke.p1wt` = Chaos Prison intro) have no boss health bar; other withers are vanilla — `mixin/WitherBossMixin`.

## 3.1.2-dpb8
- Crystal summoning animation (`DragonRespawnStage.SUMMONING_PILLARS`) calls Dragon Prime Battle datapack functions for extra effects (`world/DPBHooks`): `dke:sm/next {i,n,x,y,z}` on the first tick of each spike, `dke:sm/on {i,x,y,z}` when its crystal is placed and `dke:sm/end` when all spikes are done. Nothing happens if the functions do not exist.

## 3.1.2-dpb9
- BEI's own dragon summoning is gone; the Dragon Prime Battle datapack does it (4 floating ender pearls on the rim + its intro animation):
  - no summoning crystals on the rim (`BetterEndPodiumFeature`), no initial summon when a player comes near the center (`ServerLevelMixin`), no summoning with End Crystals (`tryRespawn` does nothing) and no bell sound.
  - new command `/end_island dpb_summon` (`EndIslandCommand`, `EndDragonFightMixin.dpbInstantSummon`): rebuilds every pillar with its crystal instantly (`DragonRespawnStage.rebuildSpike`), removes summoning crystals, closes the exit portal and creates the dragon (same as the `END` stage). Only works when there is no dragon.
  - the `dke:sm/*` hooks (dpb8) are no longer called (the pillar animation never runs).

## 3.1.2-dpb10
- `/end_island dpb_summon` is silent: `DragonRespawnStage.DPB_QUIET` skips the END-stage explosions (portal+20 and the bottom); the datapack plays a single explosion.
