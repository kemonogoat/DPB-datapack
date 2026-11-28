# Ultimate v148: al terminar el hacha, el dueno pierde la inmunidad (ebl/q_done). Ejecutor: hacha dke.ebx. Forzar: /function dke:force/ender_blade
# Ultimate v145: hacha de canto. Ejecutor: hacha dke.ebx. Forzar: /function dke:ebl/x_land como el hacha
# Ultimate v143: el hacha cae sin lanzar: se queda clavada (sin dano ni explosion) y desaparece a los 30 ticks (ebl/x_stuck). Ejecutor: hacha dke.ebx. Forzar: /function dke:ebl/x_land como el hacha
scoreboard players operation $k dke.ebx = @s dke.ebqi
execute as @a[tag=dke.ebq.p] if score @s dke.ebqi = $k dke.ebx run function dke:ebl/q_done
tag @s add dke.ebx.st
scoreboard players set @s dke.ebx 200
data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:{angle:2.3562f,axis:[1f,0f,0f]},right_rotation:{angle:1.5708f,axis:[0f,1f,0f]},scale:[4f,4f,4f],translation:[0f,0f,0f]}}
playsound minecraft:item.trident.hit_ground hostile @a[distance=..32] ~ ~ ~ 1.5 0.6
particle minecraft:block{block_state:"minecraft:end_stone"} ~ ~-0.5 ~ 0.6 0.1 0.6 0.1 20 force @a[distance=..64]
