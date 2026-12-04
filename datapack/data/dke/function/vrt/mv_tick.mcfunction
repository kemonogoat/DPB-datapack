# v95: beacon lanzado de VIRTUE-V. Ejecutor: el display, en su posicion. Avanza 0,45 b/tick en su Rotation, 223 ticks, rastro de fuego, explosion de creeper cargado al tocar a un jugador (columna de 3x3, cooldown dke.hzx).
execute if entity @s[tag=!dke.vrv.fu] run tp @s ^ ^ ^0.45
# v361: beacons del FURIOUS VIRTUE-V: el doble de rapido (0,9 b/tick) y 112 ticks (mismo recorrido)
execute if entity @s[tag=dke.vrv.fu] run tp @s ^ ^ ^0.9
scoreboard players add @s dke.hzang 1
# Ultimate v24: alcance ~230 bloques; si se aleja mas de 170 del centro de la isla desaparece
execute positioned 0 ~ 0 unless entity @s[distance=..170] run return run kill @s
execute if entity @s[tag=!dke.vrv.fu] if score @s dke.hzang matches 520.. run return run kill @s
execute if entity @s[tag=dke.vrv.fu] if score @s dke.hzang matches 260.. run return run kill @s
function dke:f1/bm_fire
tag @a remove dke.f1bhit
execute positioned ~-1.5 -64 ~-1.5 as @a[dx=3,dy=400,dz=3,gamemode=!spectator,limit=1] at @s run function dke:vrt/mv_hit
execute if entity @a[tag=dke.f1bhit,limit=1] run kill @s
tag @a remove dke.f1bhit
