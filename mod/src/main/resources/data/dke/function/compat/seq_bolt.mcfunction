# rayo en un punto aleatorio de la isla (hasta 48 bloques del centro), nunca a menos de 8 bloques de un jugador
execute in minecraft:the_end positioned 0 64 0 run summon minecraft:marker ~ ~ ~ {Tags:["dke.bolt"]}
execute in minecraft:the_end run spreadplayers 0 0 8 48 false @e[type=minecraft:marker,tag=dke.bolt]
execute in minecraft:the_end as @e[type=minecraft:marker,tag=dke.bolt] at @s unless entity @a[distance=..8,limit=1] unless entity @e[tag=dke.seqmob,distance=..9,limit=1] unless entity @e[type=minecraft:ender_dragon,tag=dke.seqd,distance=..9,limit=1] positioned over motion_blocking run function dke:compat/neon_bolt
kill @e[type=minecraft:marker,tag=dke.bolt]
