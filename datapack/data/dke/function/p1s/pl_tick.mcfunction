# Ultimate v155: vuelo de la perla: 60 ticks en arco (10 bloques de alto) hasta el centro; luego flota alli girando hasta explotar con el ojo (to_s4). Gira 90 grados cada 5 ticks (se ve el grosor de 1 pixel) / ejecutor: perla dke.rpe / forzar: automatico (p1s/tick)
scoreboard players add @s dke.rpt 1
scoreboard players set #pt dke.p1s 60
scoreboard players operation #pt dke.p1s < @s dke.rpt
# x
scoreboard players operation #a dke.p1s = @s dke.rex
scoreboard players operation #a dke.p1s -= @s dke.rsx
scoreboard players operation #a dke.p1s *= #pt dke.p1s
scoreboard players operation #a dke.p1s /= $60 dke.p1s
scoreboard players operation #a dke.p1s += @s dke.rsx
execute store result storage dke:p1s pl.x double 0.01 run scoreboard players get #a dke.p1s
# z
scoreboard players operation #a dke.p1s = @s dke.rez
scoreboard players operation #a dke.p1s -= @s dke.rsz
scoreboard players operation #a dke.p1s *= #pt dke.p1s
scoreboard players operation #a dke.p1s /= $60 dke.p1s
scoreboard players operation #a dke.p1s += @s dke.rsz
execute store result storage dke:p1s pl.z double 0.01 run scoreboard players get #a dke.p1s
# y + arco: t*(60-t)*10/9 (centesimas de bloque, maximo 10 bloques)
scoreboard players operation #a dke.p1s = @s dke.rey
scoreboard players operation #a dke.p1s -= @s dke.rsy
scoreboard players operation #a dke.p1s *= #pt dke.p1s
scoreboard players operation #a dke.p1s /= $60 dke.p1s
scoreboard players operation #a dke.p1s += @s dke.rsy
scoreboard players operation #b dke.p1s = $60 dke.p1s
scoreboard players operation #b dke.p1s -= #pt dke.p1s
scoreboard players operation #b dke.p1s *= #pt dke.p1s
scoreboard players operation #b dke.p1s *= $10 dke.p1s
scoreboard players operation #b dke.p1s /= $9 dke.p1s
scoreboard players operation #a dke.p1s += #b dke.p1s
execute store result storage dke:p1s pl.y double 0.01 run scoreboard players get #a dke.p1s
function dke:p1s/pl_tp with storage dke:p1s pl
# giro
scoreboard players operation #m dke.p1s = @s dke.rpt
scoreboard players operation #m dke.p1s %= $5 dke.p1s
execute if score #m dke.p1s matches 0 run function dke:p1s/pl_spin
execute at @s run particle minecraft:reverse_portal ~ ~ ~ 0.15 0.15 0.15 0.02 3 force @a[distance=..160]
execute at @s run particle minecraft:dust{color:[0.6,0.15,0.9],scale:1.4} ~ ~ ~ 0.1 0.1 0.1 0 2 force @a[distance=..160]
