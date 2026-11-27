# Ultimate v133: taladro x2 inclinado a 75 grados (viene del lado del dragon). Antes v132: SOUL DRILL (id 31): el dragon lanza un taladro-piramide de obsidiana (filas que giran alternando sentido) que vuela sobre el jugador, cae recto, taladra 20 s haciendo grietas hacia el jugador (fuego, gateway cada 3 bloques: 20 de dano + quema) y lanza bloques (5 de dano). Ejecutor: dragon. Forzar: /function dke:force/soul_drill
execute if score $act dke.sd matches 1 run return 0
tag @a remove dke.sd.t
tag @p[gamemode=!spectator,predicate=dke:dragon_lair] add dke.sd.t
execute unless entity @a[tag=dke.sd.t] run return 0
function dke:sd/clean
tag @s add trueEnding_inattack
tag @s add dke.sd.mark
scoreboard players set $act dke.sd 1
scoreboard players set $ph dke.sd 1
scoreboard players set $t dke.sd 0
scoreboard players set $kn dke.sd 0
scoreboard players set $kl dke.sd 0
execute rotated ~ 0 positioned ^ ^1 ^-6 run summon minecraft:marker ~ ~ ~ {Tags:["dke.sd.c"]}
execute as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] at @s facing entity @a[tag=dke.sd.t,limit=1] feet run tp @s ~ ~ ~ ~ 75
execute at @a[tag=dke.sd.t,limit=1] positioned over motion_blocking rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] positioned ^ ^ ^-31 run summon minecraft:marker ~ ~ ~ {Tags:["dke.sd.a"]}
scoreboard players set $f dke.sd 0
scoreboard players set $pul dke.sd 0
scoreboard players set $fa dke.sd 0
scoreboard players set $fb dke.sd 0
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run function dke:sd/build
playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.7
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:block.respawn_anchor.charge hostile @a[distance=..96] ~ ~ ~ 3 0.5
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run particle minecraft:reverse_portal ~ ~-3 ~ 2 3 2 0.1 120 force @a[distance=..128]
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run particle minecraft:soul_fire_flame ~ ~-3 ~ 2 3 2 0.05 60 force @a[distance=..128]
