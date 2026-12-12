# ejecutor: pivote. Capas de torbellino (estilo del golpe de gracia de TRU.E): brazos de dust de varios colores + enchant/portal/aliento/alma convergiendo, a varias alturas
function dke:compat/yaw_add {d:1400}
scoreboard players operation #vr dke.compat = $qt dke.compat
scoreboard players remove #vr dke.compat 1749
scoreboard players operation #vr dke.compat *= #60 dke.compat
scoreboard players operation #vr dke.compat /= #227 dke.compat
scoreboard players operation #vv dke.compat = #90 dke.compat
scoreboard players operation #vv dke.compat -= #vr dke.compat
execute store result storage dke:sp vr double 0.1 run scoreboard players get #vv dke.compat
function dke:compat/sp_vx with storage dke:sp
execute positioned ~ ~4 ~ run particle minecraft:enchant ~ ~ ~ 7 3 7 1.2 30 force @a[distance=..150]
execute positioned ~ ~12 ~ run particle minecraft:portal ~ ~ ~ 6 3 6 0.8 30 force @a[distance=..150]
execute positioned ~ ~18 ~ run particle minecraft:enchant ~ ~ ~ 6 3 6 1.2 25 force @a[distance=..150]
execute positioned ~ ~24 ~ run particle minecraft:reverse_portal ~ ~ ~ 5 3 5 0.6 25 force @a[distance=..150]
execute positioned ~ ~8 ~ run particle minecraft:dragon_breath ~ ~ ~ 4 2 4 0.03 8 force @a[distance=..150]
execute positioned ~ ~16 ~ run particle minecraft:squid_ink ~ ~ ~ 3 3 3 0.05 4 force @a[distance=..150]
execute positioned ~ ~22 ~ run particle minecraft:end_rod ~ ~ ~ 3 3 3 0.15 4 force @a[distance=..150]
execute positioned ~ ~28 ~ run particle minecraft:witch ~ ~ ~ 4 2 4 0.1 6 force @a[distance=..150]
execute if score $qt dke.compat matches 1930.. positioned ~ ~14 ~ run particle minecraft:flash ~ ~ ~ 5 8 5 0 1 force @a[distance=..150]
# v56: mas capas con la paleta de los beacons (blanco, rosa, magenta, purpura oscuro, negro)
execute positioned ~ ~6 ~ run particle minecraft:dust{color:[0.88,0.49,0.91],scale:2.0} ~ ~ ~ 5 3 5 0 8 force @a[distance=..150]
execute positioned ~ ~10 ~ run particle minecraft:dust{color:[0.85,0.33,0.93],scale:2.0} ~ ~ ~ 5 3 5 0 8 force @a[distance=..150]
execute positioned ~ ~14 ~ run particle minecraft:dust{color:[1.0,1.0,1.0],scale:2.0} ~ ~ ~ 5 3 5 0 8 force @a[distance=..150]
execute positioned ~ ~18 ~ run particle minecraft:dust{color:[0.33,0.11,0.40],scale:2.0} ~ ~ ~ 5 3 5 0 8 force @a[distance=..150]
execute positioned ~ ~20 ~ run particle minecraft:dust{color:[0.02,0.0,0.04],scale:2.2} ~ ~ ~ 5 3 5 0 8 force @a[distance=..150]
execute positioned ~ ~26 ~ run particle minecraft:squid_ink ~ ~ ~ 4 3 4 0.05 4 force @a[distance=..150]
