# DPB mod 1.0.69: parte de EVOLVED VORTEX (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 2EFFD9, blanco -> FF2E4D; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v116: efectos del vortice por tick: espiral central y portal (carga), circulo magico (cada 2 ticks), cierre (ultimos 20 ticks) y destello al soltar. Ejecutor: marcador dke.ev.c. Forzar: /function dke:force/evolved_vortex
scoreboard players operation $vq dke.ev = @s dke.evt
scoreboard players set $16 dke.ev 16
scoreboard players operation $vq dke.ev %= $16 dke.ev
execute store result storage dke:ev fx.k int 1 run scoreboard players get $vq dke.ev
scoreboard players operation $vc dke.ev = @s dke.evt
scoreboard players remove $vc dke.ev 60
scoreboard players set $160 dke.ev 160
scoreboard players operation $vc dke.ev %= $160 dke.ev
# $vc: 0..99 carga del vortice, 100..159 brazos sueltos
scoreboard players operation $vh dke.ev = $vc dke.ev
scoreboard players remove $vh dke.ev 80
scoreboard players set $2 dke.ev 2
scoreboard players operation $vh dke.ev /= $2 dke.ev
execute if score $vh dke.ev matches ..-1 run scoreboard players set $vh dke.ev 0
execute if score $vh dke.ev matches 10.. run scoreboard players set $vh dke.ev 9
# $(d): ticks que faltan para soltar (el camino se adelanta lo que girara el brazo hasta entonces)
scoreboard players set $vd dke.ev 100
scoreboard players operation $vd dke.ev -= $vc dke.ev
execute store result storage dke:ev fx.d int 1 run scoreboard players get $vd dke.ev
execute store result storage dke:ev fx.c int 1 run scoreboard players get $vh dke.ev
execute if score @s dke.evt matches 60..319 if score $vc dke.ev matches 0..99 run function dke:ev/vfx_m with storage dke:ev fx
execute if score @s dke.evt matches 60..319 if score $vc dke.ev matches 0..99 run dpbvfx shape portal 1 0 2EFFD9 0,2,0,2,3,2,0.6,6
execute if score @s dke.evt matches 60..319 if score $vc dke.ev matches 0..99 run dpbvfx shape portal 1 0 2EFFD9 0,0.5,0,1,0.2,1,0.25,4
execute if score @s dke.evt matches 60..319 if score $vc dke.ev matches 99 run function dke:ev/rel_fx with storage dke:ev fx
execute if score @s dke.evt matches 60..319 if score $vc dke.ev matches 70..98 if score $vq dke.ev matches 0 as @e[type=minecraft:marker,tag=dke.ev.arm] if score @s dke.evv = $cv dke.ev at @s run function dke:ev/path with storage dke:ev fx
execute if score @s dke.evt matches 60..319 if score $vc dke.ev matches 70..98 if score $vq dke.ev matches 5 as @e[type=minecraft:marker,tag=dke.ev.arm] if score @s dke.evv = $cv dke.ev at @s run function dke:ev/path with storage dke:ev fx
execute if score @s dke.evt matches 60..319 if score $vc dke.ev matches 70..98 if score $vq dke.ev matches 10 as @e[type=minecraft:marker,tag=dke.ev.arm] if score @s dke.evv = $cv dke.ev at @s run function dke:ev/path with storage dke:ev fx
