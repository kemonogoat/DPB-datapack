# ejecutor: Chimera. Un disparo de hielo (rayo tipo shocktrain, cr/ib_*) a la posicion BLOQUEADA 15 ticks antes (linea de aviso: hay que moverse)
function dke:cr/sh_new
execute if entity @e[type=minecraft:marker,tag=dke.cb.lk,limit=1] run function dke:cb/lk_aim
execute unless entity @e[type=minecraft:marker,tag=dke.cb.lk,limit=1] run function dke:cr/sh_track
playsound dke:cr.ice_crystal_shot hostile @a[distance=..80] ~ ~ ~ 1 1
particle minecraft:flash ~ ~1.2 ~ 0 0 0 0 1 force @a[distance=..64]
scoreboard players operation $t dke.cr = @s dke.crp
execute if entity @e[type=minecraft:marker,tag=dke.cb.lk,limit=1] run function dke:cb/ice_lk
execute unless entity @e[type=minecraft:marker,tag=dke.cb.lk,limit=1] as @n[type=minecraft:item_display,tag=dke.cr.h,distance=..4] at @s run function dke:cr/ib_spawn
kill @e[type=minecraft:item_display,tag=dke.cr.h,distance=..4]
kill @e[type=minecraft:marker,tag=dke.cb.lk]
