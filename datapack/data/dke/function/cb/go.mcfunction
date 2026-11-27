# mueve a Chimera en horizontal hacia el marcador dke.cb.tgt a $sp decimas de bloque/tick. $arr=1 si llego (caja de +-2 bloques)
scoreboard players set $arr dke.cb 0
execute store result storage dke:cb g.sp float 0.1 run scoreboard players get $sp dke.cb
execute as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] at @s run function dke:cb/go_m with storage dke:cb g
execute as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] at @e[type=minecraft:marker,tag=dke.cb.tgt,limit=1] positioned ~-2 -64 ~-2 if entity @s[dx=4,dy=400,dz=4] run scoreboard players set $arr dke.cb 1
