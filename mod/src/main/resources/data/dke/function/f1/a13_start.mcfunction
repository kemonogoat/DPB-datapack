# DPB mod 1.0.69: parte de HYPERCHARGE (CP) (Chaos Prison)
# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
# 12 s sin destruir el ghast: desaparece; 3 laseres TE + rafaga de wither + escopeta warden; torres cubiertas de obsidiana
execute at @e[type=minecraft:ghast,tag=dke.f1gh] run particle minecraft:poof ~ ~1 ~ 1 1 1 0.05 40 force @a[distance=..96]
kill @e[type=minecraft:ghast,tag=dke.f1gh]
scoreboard players set $h dke.f1 2
scoreboard players set $k dke.f1 1
scoreboard players set $hl dke.f1 0
scoreboard players set $hn dke.f1 0
scoreboard players set $hs dke.f1 0
scoreboard players set $hk dke.f1 0
scoreboard players set @s trueEnding_bosstime 2001
kill @e[type=minecraft:marker,tag=dke.f1bpos]
execute as @e[type=minecraft:end_crystal,nbt={ShowBottom:1b},predicate=dke:dragon_lair] at @s run summon minecraft:marker ~ ~ ~ {Tags:["dke.f1bpos"]}
execute as @e[type=minecraft:marker,tag=dke.f1bpos] at @s run function dke:f1/walls_on_big
