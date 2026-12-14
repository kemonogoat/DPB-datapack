# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v152: hacha lanzada por el dragon: posicion = objetivo (C +3 de alto) + (salida - objetivo) * r/40 + arco de 10 bloques (r = ticks que faltan para 160); gira de punta a mango 90 grados por tick. Ejecutor: item_display dke.ebl.ath. Forzar: /function dke:force/ender_blade
scoreboard players operation $k dke.ebl = @s dke.ebl
execute as @e[type=minecraft:marker,tag=dke.ebl.c] if score @s dke.ebl = $k dke.ebl run tag @s add dke.ebl.tg
execute unless entity @e[type=minecraft:marker,tag=dke.ebl.tg,limit=1] run return run kill @s
execute store result score $tx dke.ebx run data get entity @e[type=minecraft:marker,tag=dke.ebl.tg,limit=1] Pos[0] 1000
execute store result score $ty dke.ebx run data get entity @e[type=minecraft:marker,tag=dke.ebl.tg,limit=1] Pos[1] 1000
execute store result score $tz dke.ebx run data get entity @e[type=minecraft:marker,tag=dke.ebl.tg,limit=1] Pos[2] 1000
tag @e[type=minecraft:marker,tag=dke.ebl.tg] remove dke.ebl.tg
scoreboard players add $ty dke.ebx 3000
scoreboard players set $c40 dke.ebx 40
scoreboard players set $r dke.ebx 160
scoreboard players operation $r dke.ebx -= $t dke.ebl
scoreboard players set $a dke.ebx 40
scoreboard players operation $a dke.ebx -= $r dke.ebx
scoreboard players operation $a dke.ebx *= $r dke.ebx
scoreboard players set $c25 dke.ebx 25
scoreboard players operation $a dke.ebx *= $c25 dke.ebx
scoreboard players operation $d dke.ebx = @s dke.ebsx
scoreboard players operation $d dke.ebx -= $tx dke.ebx
scoreboard players operation $d dke.ebx *= $r dke.ebx
scoreboard players operation $d dke.ebx /= $c40 dke.ebx
scoreboard players operation $d dke.ebx += $tx dke.ebx
execute store result entity @s Pos[0] double 0.001 run scoreboard players get $d dke.ebx
scoreboard players operation $d dke.ebx = @s dke.ebsy
scoreboard players operation $d dke.ebx -= $ty dke.ebx
scoreboard players operation $d dke.ebx *= $r dke.ebx
scoreboard players operation $d dke.ebx /= $c40 dke.ebx
scoreboard players operation $d dke.ebx += $ty dke.ebx
scoreboard players operation $d dke.ebx += $a dke.ebx
execute store result entity @s Pos[1] double 0.001 run scoreboard players get $d dke.ebx
scoreboard players operation $d dke.ebx = @s dke.ebsz
scoreboard players operation $d dke.ebx -= $tz dke.ebx
scoreboard players operation $d dke.ebx *= $r dke.ebx
scoreboard players operation $d dke.ebx /= $c40 dke.ebx
scoreboard players operation $d dke.ebx += $tz dke.ebx
execute store result entity @s Pos[2] double 0.001 run scoreboard players get $d dke.ebx
scoreboard players operation $m dke.ebx = $t dke.ebl
scoreboard players set $c4 dke.ebx 4
scoreboard players operation $m dke.ebx %= $c4 dke.ebx
execute if score $m dke.ebx matches 0 run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{left_rotation:{angle:0f,axis:[1f,0f,0f]},right_rotation:{angle:1.5708f,axis:[0f,1f,0f]},scale:[8.4375f,8.4375f,8.4375f],translation:[0f,0f,0f]}}
execute if score $m dke.ebx matches 1 run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{left_rotation:{angle:1.5708f,axis:[1f,0f,0f]},right_rotation:{angle:1.5708f,axis:[0f,1f,0f]},scale:[8.4375f,8.4375f,8.4375f],translation:[0f,0f,0f]}}
execute if score $m dke.ebx matches 2 run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{left_rotation:{angle:3.1416f,axis:[1f,0f,0f]},right_rotation:{angle:1.5708f,axis:[0f,1f,0f]},scale:[8.4375f,8.4375f,8.4375f],translation:[0f,0f,0f]}}
execute if score $m dke.ebx matches 3 run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{left_rotation:{angle:4.7124f,axis:[1f,0f,0f]},right_rotation:{angle:1.5708f,axis:[0f,1f,0f]},scale:[8.4375f,8.4375f,8.4375f],translation:[0f,0f,0f]}}
execute at @s run dpbvfx shape portal 1 0 00E5FF 0,0,0,1,1,1,0.6,6
execute at @s run dpbvfx shape portal 1 0 00E5FF 0,0,0,0.4,0.4,0.4,0.02,4
execute if score $m dke.ebx matches 0 at @s run playsound minecraft:entity.player.attack.sweep hostile @a[distance=..64] ~ ~ ~ 1.6 0.5
# DPB mod 1.0: ultimo tick del vuelo: el hacha baja de golpe a C con la misma pose que el hacha clavada (cabeza hundida en el suelo); en 160 se cambia por la clavada sin salto / ejecutor: item_display dke.ebl.ath / forzar: /function dke:force/ender_blade
execute if score $t dke.ebl matches 159.. run function dke:ebl/ath_land
