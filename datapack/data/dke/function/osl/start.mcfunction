# Ultimate v202: OBSIDIAN SLASH (Prime, id 33): el dragon invoca un disco de obsidiana giratorio de 7 bloques a 1 bloque del suelo bajo el ($osa 30 ticks de invocacion; luego el ataque del dragon termina y el disco sigue solo) / ejecutor: dragon / forzar: /function dke:force/obsidian_slash
function dke:osl/clean
scoreboard players set $osa dke.osl 30
scoreboard players set $ph dke.osl 1
scoreboard players set $t dke.osl 0
scoreboard players set $n dke.osl 0
scoreboard players set $ln dke.osl 0
execute positioned over motion_blocking_no_leaves run summon minecraft:marker ~ ~1 ~ {Tags:["dke.osl.c"]}
execute as @e[type=minecraft:marker,tag=dke.osl.c,limit=1] at @s if entity @s[y=-200,dy=190] at @p[gamemode=!spectator] rotated ~ 0 positioned ^ ^ ^8 positioned over motion_blocking_no_leaves run tp @s ~ ~1 ~
execute at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] run function dke:osl/mk_disc
playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.7
execute at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] run playsound minecraft:block.respawn_anchor.charge hostile @a[distance=..96] ~ ~ ~ 3 0.5
execute at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] run playsound minecraft:block.end_portal.spawn hostile @a[distance=..96] ~ ~ ~ 1 1.6
