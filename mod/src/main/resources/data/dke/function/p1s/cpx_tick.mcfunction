# DPB mod 1.0.51: sin los anillos de particulas redondas (cpx_ring) alrededor del dragon al explotar al empezar la Chaos Prison / ejecutor: el de siempre / forzar: la intro de Chaos Prison (/dpb skip towers)
# Ultimate v191: explosion del inicio de Chaos Prison: 25 ticks de anillos que crecen 1,8 bloques por tick (horizontal morado + vertical blanco que gira) y 2 rafagas mas (ticks 4 y 8) / ejecutor: servidor (compat/phase_tick, si existe dke.cpx) / forzar: function dke:p1s/cpi_end
scoreboard players add $cxt dke.p1s 1
scoreboard players operation #r dke.p1s = $cxt dke.p1s
scoreboard players set #c dke.p1s 180
scoreboard players operation #r dke.p1s *= #c dke.p1s
execute store result storage dke:p1s cx.r double 0.01 run scoreboard players get #r dke.p1s
scoreboard players operation #y dke.p1s = $cxt dke.p1s
scoreboard players set #c dke.p1s 9
scoreboard players operation #y dke.p1s *= #c dke.p1s
execute store result storage dke:p1s cx.y int 1 run scoreboard players get #y dke.p1s
execute if score $cxt dke.p1s matches 4 as @e[type=minecraft:marker,tag=dke.cpx] at @s run function dke:p1s/cpx_burst
execute if score $cxt dke.p1s matches 8 as @e[type=minecraft:marker,tag=dke.cpx] at @s run function dke:p1s/cpx_burst
execute if score $cxt dke.p1s matches 25.. run kill @e[type=minecraft:marker,tag=dke.cpx]
