# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v148: al terminar el hacha, el dueno pierde la inmunidad (ebl/q_done). Ejecutor: hacha dke.ebx. Forzar: /function dke:force/ender_blade
# Ultimate v145: hacha de canto. Ejecutor: hacha dke.ebx. Forzar: /function dke:ebl/x_land como el hacha
# Ultimate v143: el hacha cae sin lanzar: se queda clavada (sin dano ni explosion) y desaparece a los 30 ticks (ebl/x_stuck). Ejecutor: hacha dke.ebx. Forzar: /function dke:ebl/x_land como el hacha
scoreboard players operation $k dke.ebx = @s dke.ebqi
execute as @a[tag=dke.ebq.p] if score @s dke.ebqi = $k dke.ebx run function dke:ebl/q_done
tag @s add dke.ebx.st
scoreboard players set @s dke.ebx 200
data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:{angle:2.3562f,axis:[1f,0f,0f]},right_rotation:{angle:1.5708f,axis:[0f,1f,0f]},scale:[4f,4f,4f],translation:[0f,0f,0f]}}
playsound minecraft:item.trident.hit_ground hostile @a[distance=..32] ~ ~ ~ 1.5 0.6
dpbvfx shape shard 1 0 FFA96A 0,-0.5,0,0.6,0.1,0.6,0.1,20
