# Ultimate v172: RIO: un corte del rio (3 bloques de ancho) a la altura del suelo del centro; fuera de la isla o sobre bloques que no son suelo no hace nada (el agua cae al vacio por los extremos) / ejecutor: cursor, en el aire sobre el suelo, con su rotacion / forzar: function dke:isl/river_new
execute unless loaded ~ ~ ~ run return 0
execute unless block ~ ~-1 ~ #dke:isl_rvok run return run scoreboard players set #hp dke.isl -999
tp @e[type=minecraft:marker,tag=dke.isl.rvh,limit=1] ~ ~ ~
execute store result score #h dke.isl run data get entity @e[type=minecraft:marker,tag=dke.isl.rvh,limit=1] Pos[1]
execute if score #h dke.isl matches ..30 run return run scoreboard players set #hp dke.isl -999
execute if score $rvm dke.isl matches 2 run function dke:isl/rv_x
# Ultimate v173: modo 3 (Set of Fools): el agua del rio pasa a lana azul claro como los estanques; la cascada (fuera de la isla) no se toca y se seca sola / ejecutor: cursor / forzar: function dke:isl/rv_start {m:3}
execute if score $rvm dke.isl matches 3 run function dke:isl/rv_l
execute if score $rvm dke.isl matches 2..3 run return 0
execute positioned ^-1 ^ ^ run function dke:isl/rv_w
execute positioned ^-0.5 ^ ^ run function dke:isl/rv_w
function dke:isl/rv_w
execute positioned ^0.5 ^ ^ run function dke:isl/rv_w
execute positioned ^1 ^ ^ run function dke:isl/rv_w
execute positioned ^-1.6 ^ ^ run function dke:isl/rv_b
execute positioned ^1.6 ^ ^ run function dke:isl/rv_b
execute positioned ^-2.1 ^ ^ run function dke:isl/rv_b
execute positioned ^2.1 ^ ^ run function dke:isl/rv_b
scoreboard players operation #hp dke.isl = #h dke.isl
