# Ultimate v202: invocacion: abre el disco (t2) y a los 30 ticks va a la torre (pilar dke.crystal) mas cercana al jugador / ejecutor: global / forzar: /function dke:force/obsidian_slash
execute if score $t dke.osl matches 2 run function dke:osl/grow
execute at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] run particle minecraft:dragon_breath ~ ~0.3 ~ 2 0.2 2 0.02 6 force @a[distance=..128]
execute if score $t dke.osl matches ..29 run return 0
tag @e[type=minecraft:marker,tag=dke.crystal] remove dke.osl.nx
execute at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] at @p[gamemode=!spectator] as @e[type=minecraft:marker,tag=dke.crystal,sort=nearest,limit=1] run tag @s add dke.osl.nx
execute unless entity @e[type=minecraft:marker,tag=dke.osl.nx,limit=1] run return run function dke:osl/vanish
execute as @e[type=minecraft:marker,tag=dke.osl.nx,limit=1] at @s run function dke:osl/aim
function dke:osl/go
