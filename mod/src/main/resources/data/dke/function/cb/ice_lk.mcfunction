# crea la marca de destino (dke.cr.t) en el punto bloqueado y dispara desde la mano
kill @e[type=minecraft:marker,tag=dke.cr.t]
execute at @e[type=minecraft:marker,tag=dke.cb.lk,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["dke.cr.t"]}
execute as @n[type=minecraft:item_display,tag=dke.cr.h,distance=..4] at @s run function dke:cb/ib_spawn_lk
