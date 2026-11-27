# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
# 12 balas de shulker en anillo (radio 16, +4 de altura: fuera del hitbox del dragon) hacia jugadores al azar. Sin sonido de disparo.
function dke:fx/cp/void
execute rotated ~0 0 run summon shulker_bullet ^ ^4 ^16 {Steps:128,Tags:[dke.fxt,dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
execute rotated ~30 0 run summon shulker_bullet ^ ^4 ^16 {Steps:128,Tags:[dke.fxt,dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
execute rotated ~60 0 run summon shulker_bullet ^ ^4 ^16 {Steps:128,Tags:[dke.fxt,dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
execute rotated ~90 0 run summon shulker_bullet ^ ^4 ^16 {Steps:128,Tags:[dke.fxt,dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
execute rotated ~120 0 run summon shulker_bullet ^ ^4 ^16 {Steps:128,Tags:[dke.fxt,dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
execute rotated ~150 0 run summon shulker_bullet ^ ^4 ^16 {Steps:128,Tags:[dke.fxt,dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
execute rotated ~180 0 run summon shulker_bullet ^ ^4 ^16 {Steps:128,Tags:[dke.fxt,dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
execute rotated ~210 0 run summon shulker_bullet ^ ^4 ^16 {Steps:128,Tags:[dke.fxt,dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
execute rotated ~240 0 run summon shulker_bullet ^ ^4 ^16 {Steps:128,Tags:[dke.fxt,dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
execute rotated ~270 0 run summon shulker_bullet ^ ^4 ^16 {Steps:128,Tags:[dke.fxt,dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
execute rotated ~300 0 run summon shulker_bullet ^ ^4 ^16 {Steps:128,Tags:[dke.fxt,dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
execute rotated ~330 0 run summon shulker_bullet ^ ^4 ^16 {Steps:128,Tags:[dke.fxt,dke.bullet,dke.entity,dke.requires_dragon],Invulnerable:1b}
execute as @e[type=minecraft:shulker_bullet,tag=dke.bullet] run data modify entity @s Target set from entity @a[limit=1,sort=random,gamemode=!creative,gamemode=!spectator,predicate=dke:dragon_lair] UUID
execute unless entity @a[gamemode=!creative,gamemode=!spectator,predicate=dke:dragon_lair] run kill @e[type=minecraft:shulker_bullet,tag=dke.bullet]
