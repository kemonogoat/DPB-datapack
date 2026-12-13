# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v192: efectos de las llaves: remolino de 3 brazos que gira alrededor de cada una mientras bajan (100-149, key_sw) y estela (naranja / celeste) / ejecutor: servidor (s3 ticks 100-169) / forzar: automatico
scoreboard players operation #a dke.p1s = $p1i dke.p1s
scoreboard players set #c dke.p1s 24
scoreboard players operation #a dke.p1s *= #c dke.p1s
scoreboard players operation #a dke.p1s %= $360 dke.p1s
execute store result storage dke:p1s ks.a int 1 run scoreboard players get #a dke.p1s
scoreboard players add #a dke.p1s 120
execute store result storage dke:p1s ks.b int 1 run scoreboard players get #a dke.p1s
scoreboard players add #a dke.p1s 120
execute store result storage dke:p1s ks.c int 1 run scoreboard players get #a dke.p1s
data modify storage dke:p1s ks.col set value "1.0,0.55,0.15"
execute if score $p1i dke.p1s matches 100..149 as @e[type=minecraft:item_display,tag=dke.cpk1] at @s run function dke:p1s/key_sw with storage dke:p1s ks
data modify storage dke:p1s ks.col set value "0.35,0.8,1.0"
execute if score $p1i dke.p1s matches 100..149 as @e[type=minecraft:item_display,tag=dke.cpk2] at @s run function dke:p1s/key_sw with storage dke:p1s ks
execute as @e[type=minecraft:item_display,tag=dke.cpk1] at @s run dpbvfx shape glow 1.4 0 [1.0,0.55,0.15] 0,0,0,0.15,0.15,0.15,0,2
execute as @e[type=minecraft:item_display,tag=dke.cpk2] at @s run dpbvfx shape glow 1.4 0 [0.35,0.8,1.0] 0,0,0,0.15,0.15,0.15,0,2
execute if score $p1i dke.p1s matches 150.. as @e[type=minecraft:item_display,tag=dke.cpk] at @s run dpbvfx shape spark 1 0 FFFFFF 0,0,0,0.05,0.05,0.05,0.01,2
