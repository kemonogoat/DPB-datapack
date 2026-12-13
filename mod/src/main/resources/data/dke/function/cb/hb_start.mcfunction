# Blaze 11 de Crystal Raid: aparece justo donde va un cristal del End (marcador dke.crystal), preferente en una torre desactivada (sin cristal); hay que golpearlo 20 veces antes de 35 s o se activa Chimera Blaze (solo una vez por pelea)
scoreboard players set $pend dke.cb 0
scoreboard players set $done dke.cb 1
scoreboard players set $st dke.cb 1
execute in minecraft:the_end as @e[type=minecraft:marker,tag=dke.crystal] unless entity @e[type=minecraft:end_crystal,distance=..2,limit=1] run tag @s add dke.cb.cand
execute unless entity @e[type=minecraft:marker,tag=dke.cb.cand,limit=1] run tag @e[type=minecraft:marker,tag=dke.crystal] add dke.cb.cand
execute in minecraft:the_end as @e[type=minecraft:marker,tag=dke.cb.cand,sort=random,limit=1] at @s run function dke:cb/hb_mk
tag @e[type=minecraft:marker,tag=dke.cb.cand] remove dke.cb.cand
