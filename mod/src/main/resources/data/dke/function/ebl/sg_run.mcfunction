# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# Ultimate v152: espadas que crecen girando antes de los 3 tajos ($t 50/70/90, corte en 60/80/100). Ejecutor: global (desde ebl/run). Forzar: /function dke:force/ender_blade
execute if score $t dke.ebl matches 50 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m1] at @s positioned ~ ~1 ~ run function dke:ebl/sg_l
execute if score $t dke.ebl matches 70 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m2] at @s positioned ~ ~1 ~ run function dke:ebl/sg_r
execute if score $t dke.ebl matches 90 as @e[type=minecraft:marker,tag=dke.ebl.c,tag=!dke.ebl.m3] at @s positioned ~ ~1 ~ run function dke:ebl/sg_l
scoreboard players operation $f dke.ebx = $t dke.ebl
scoreboard players set $c20 dke.ebx 20
scoreboard players operation $f dke.ebx %= $c20 dke.ebx
scoreboard players remove $f dke.ebx 10
execute if score $f dke.ebx matches 1..9 as @e[type=minecraft:marker,tag=dke.ebl.c] at @s positioned ~ ~1 ~ run function dke:ebl/sg_tick
