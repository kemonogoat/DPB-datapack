# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v146: espada bloqueada expulsada: avanza hacia fuera (0,3 en X y Z por tick, lado segun dke.ebl.sbl/sbr), sube y cae en arco (dy +0,5 que baja 0,12 por tick) y gira 60 grados por tick en su plano. Al tocar el suelo (o en el tick 22) se clava (ebl/sb_land). Ejecutor: item_display dke.ebl.sbf. Forzar: /function dke:force/ender_blade y acertar el QTE
scoreboard players set $6 dke.ebx 6
scoreboard players operation $m dke.ebx = @s dke.ebx
scoreboard players operation $m dke.ebx %= $6 dke.ebx
execute if score $m dke.ebx matches 0 run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{left_rotation:{angle:0f,axis:[0f,0f,1f]},right_rotation:[0f,0f,0f,1f],scale:[3.5f,3.5f,3.5f],translation:[0f,0f,0f]}}
execute if score $m dke.ebx matches 1 run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{left_rotation:{angle:1.0472f,axis:[0f,0f,1f]},right_rotation:[0f,0f,0f,1f],scale:[3.5f,3.5f,3.5f],translation:[0f,0f,0f]}}
execute if score $m dke.ebx matches 2 run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{left_rotation:{angle:2.0944f,axis:[0f,0f,1f]},right_rotation:[0f,0f,0f,1f],scale:[3.5f,3.5f,3.5f],translation:[0f,0f,0f]}}
execute if score $m dke.ebx matches 3 run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{left_rotation:{angle:3.1416f,axis:[0f,0f,1f]},right_rotation:[0f,0f,0f,1f],scale:[3.5f,3.5f,3.5f],translation:[0f,0f,0f]}}
execute if score $m dke.ebx matches 4 run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{left_rotation:{angle:4.1888f,axis:[0f,0f,1f]},right_rotation:[0f,0f,0f,1f],scale:[3.5f,3.5f,3.5f],translation:[0f,0f,0f]}}
execute if score $m dke.ebx matches 5 run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{left_rotation:{angle:5.236f,axis:[0f,0f,1f]},right_rotation:[0f,0f,0f,1f],scale:[3.5f,3.5f,3.5f],translation:[0f,0f,0f]}}
execute if score @s dke.ebx matches 5 if entity @s[tag=dke.ebl.sbl] run tp @s ~0.3 ~0.5 ~-0.3
execute if score @s dke.ebx matches 5 if entity @s[tag=dke.ebl.sbr] run tp @s ~-0.3 ~0.5 ~-0.3
execute if score @s dke.ebx matches 6 if entity @s[tag=dke.ebl.sbl] run tp @s ~0.3 ~0.38 ~-0.3
execute if score @s dke.ebx matches 6 if entity @s[tag=dke.ebl.sbr] run tp @s ~-0.3 ~0.38 ~-0.3
execute if score @s dke.ebx matches 7 if entity @s[tag=dke.ebl.sbl] run tp @s ~0.3 ~0.26 ~-0.3
execute if score @s dke.ebx matches 7 if entity @s[tag=dke.ebl.sbr] run tp @s ~-0.3 ~0.26 ~-0.3
execute if score @s dke.ebx matches 8 if entity @s[tag=dke.ebl.sbl] run tp @s ~0.3 ~0.14 ~-0.3
execute if score @s dke.ebx matches 8 if entity @s[tag=dke.ebl.sbr] run tp @s ~-0.3 ~0.14 ~-0.3
execute if score @s dke.ebx matches 9 if entity @s[tag=dke.ebl.sbl] run tp @s ~0.3 ~0.02 ~-0.3
execute if score @s dke.ebx matches 9 if entity @s[tag=dke.ebl.sbr] run tp @s ~-0.3 ~0.02 ~-0.3
execute if score @s dke.ebx matches 10 if entity @s[tag=dke.ebl.sbl] run tp @s ~0.3 ~-0.1 ~-0.3
execute if score @s dke.ebx matches 10 if entity @s[tag=dke.ebl.sbr] run tp @s ~-0.3 ~-0.1 ~-0.3
execute if score @s dke.ebx matches 11 if entity @s[tag=dke.ebl.sbl] run tp @s ~0.3 ~-0.22 ~-0.3
execute if score @s dke.ebx matches 11 if entity @s[tag=dke.ebl.sbr] run tp @s ~-0.3 ~-0.22 ~-0.3
execute if score @s dke.ebx matches 12 if entity @s[tag=dke.ebl.sbl] run tp @s ~0.3 ~-0.34 ~-0.3
execute if score @s dke.ebx matches 12 if entity @s[tag=dke.ebl.sbr] run tp @s ~-0.3 ~-0.34 ~-0.3
execute if score @s dke.ebx matches 13 if entity @s[tag=dke.ebl.sbl] run tp @s ~0.3 ~-0.46 ~-0.3
execute if score @s dke.ebx matches 13 if entity @s[tag=dke.ebl.sbr] run tp @s ~-0.3 ~-0.46 ~-0.3
execute if score @s dke.ebx matches 14 if entity @s[tag=dke.ebl.sbl] run tp @s ~0.3 ~-0.58 ~-0.3
execute if score @s dke.ebx matches 14 if entity @s[tag=dke.ebl.sbr] run tp @s ~-0.3 ~-0.58 ~-0.3
execute if score @s dke.ebx matches 15 if entity @s[tag=dke.ebl.sbl] run tp @s ~0.3 ~-0.7 ~-0.3
execute if score @s dke.ebx matches 15 if entity @s[tag=dke.ebl.sbr] run tp @s ~-0.3 ~-0.7 ~-0.3
execute if score @s dke.ebx matches 16 if entity @s[tag=dke.ebl.sbl] run tp @s ~0.3 ~-0.82 ~-0.3
execute if score @s dke.ebx matches 16 if entity @s[tag=dke.ebl.sbr] run tp @s ~-0.3 ~-0.82 ~-0.3
execute if score @s dke.ebx matches 17 if entity @s[tag=dke.ebl.sbl] run tp @s ~0.3 ~-0.94 ~-0.3
execute if score @s dke.ebx matches 17 if entity @s[tag=dke.ebl.sbr] run tp @s ~-0.3 ~-0.94 ~-0.3
execute if score @s dke.ebx matches 18 if entity @s[tag=dke.ebl.sbl] run tp @s ~0.3 ~-1.06 ~-0.3
execute if score @s dke.ebx matches 18 if entity @s[tag=dke.ebl.sbr] run tp @s ~-0.3 ~-1.06 ~-0.3
execute if score @s dke.ebx matches 19 if entity @s[tag=dke.ebl.sbl] run tp @s ~0.3 ~-1.18 ~-0.3
execute if score @s dke.ebx matches 19 if entity @s[tag=dke.ebl.sbr] run tp @s ~-0.3 ~-1.18 ~-0.3
execute if score @s dke.ebx matches 20 if entity @s[tag=dke.ebl.sbl] run tp @s ~0.3 ~-1.3 ~-0.3
execute if score @s dke.ebx matches 20 if entity @s[tag=dke.ebl.sbr] run tp @s ~-0.3 ~-1.3 ~-0.3
execute if score @s dke.ebx matches 21 if entity @s[tag=dke.ebl.sbl] run tp @s ~0.3 ~-1.42 ~-0.3
execute if score @s dke.ebx matches 21 if entity @s[tag=dke.ebl.sbr] run tp @s ~-0.3 ~-1.42 ~-0.3
execute if score @s dke.ebx matches 22 if entity @s[tag=dke.ebl.sbl] run tp @s ~0.3 ~-1.54 ~-0.3
execute if score @s dke.ebx matches 22 if entity @s[tag=dke.ebl.sbr] run tp @s ~-0.3 ~-1.54 ~-0.3
dpbvfx shape glow 1.2 0 [0.0,0.898,1.0] 0,0,0,0.3,0.3,0.3,0,3
execute if score $m dke.ebx matches 0 run playsound minecraft:entity.player.attack.sweep hostile @a[distance=..32] ~ ~ ~ 0.7 1.4
execute if score @s dke.ebx matches 9.. at @s unless block ~ ~-1.4 ~ #minecraft:replaceable run return run function dke:ebl/sb_land
execute if score @s dke.ebx matches 22.. run function dke:ebl/sb_land
