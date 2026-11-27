# ejecutor: centro del vortice (donde cayo el tridente), en su posicion. Edad en ticks desde la caida. Ciclo de 160 ticks, 2 veces: a los 3 s columna de humo + circulo de 5 beacons; 2 s despues se sueltan.
scoreboard players add @s dke.evt 1
scoreboard players operation $cv dke.ev = @s dke.evv
execute if score @s dke.evt matches 60..159 run particle minecraft:large_smoke ~ ~20 ~ 0.5 20 0.5 0 14 force
execute if score @s dke.evt matches 220..319 run particle minecraft:large_smoke ~ ~20 ~ 0.5 20 0.5 0 14 force
execute if score @s dke.evt matches 60 run function dke:ev/circle
execute if score @s dke.evt matches 220 run function dke:ev/circle
execute if score @s dke.evt matches 160 run function dke:ev/release
execute if score @s dke.evt matches 320 run function dke:ev/release
execute if score @s dke.evt matches 320 run function dke:ev/finish
# Ultimate v116: espiral, circulo magico, cierre, destello y camino de los brazos. Forzar: /function dke:force/evolved_vortex
function dke:ev/vfx
