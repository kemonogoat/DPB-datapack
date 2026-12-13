# Beacon de la rafaga (ejecutor: el display, en su posicion): avanza 0,45 bloques/tick (9 b/s) en la direccion de su Rotation; vive 223 ticks (~100 bloques)
tp @s ^ ^ ^0.45
scoreboard players add @s dke.hzang 1
execute if score @s dke.hzang matches 223.. run return run kill @s
function dke:f1/bm_fire
# DPB mod 1.0.43: laser del mod (pilar con espiral y anillos) en vez del modelo de beacon / ejecutor: beacon dke.f1bm / forzar: /dpb attack cp/a<N>
execute if entity @s[tag=dke.f1bm_p] run dpbvfx pillar @s ff5cd8
execute if entity @s[tag=dke.f1bm_d] run dpbvfx pillar @s 6a2cff
tag @a remove dke.f1bhit
execute if entity @s[tag=dke.f1bm_p] positioned ~-1.5 -64 ~-1.5 as @a[dx=3,dy=400,dz=3,gamemode=!spectator,limit=1] at @s run function dke:f1/bm_hit_p
execute if entity @s[tag=dke.f1bm_d] positioned ~-1.5 -64 ~-1.5 as @a[dx=3,dy=400,dz=3,gamemode=!spectator,limit=1] at @s run function dke:f1/bm_hit_d
execute if entity @a[tag=dke.f1bhit,limit=1] run kill @s
tag @a remove dke.f1bhit
