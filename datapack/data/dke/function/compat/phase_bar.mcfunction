# Como el dragon, cada tick: valor de la barra de color.
# Ultimate v174: Set of Fools (dke.phase 0): unica barra = torres activas (cristales dke.p1c) de 4; las demas fases, la vida del dragon / ejecutor: dragon / forzar: automatico
# DPB mod 1.0: durante la raid la barra de Set of Fools es la de la raid: enemigos que quedan en la oleada ($rtot max, #bv de raid/run); baja al matar / ejecutor: dragon / forzar: automatico
execute if score @s dke.phase matches 0 if score $rd dke.raid matches 1 store result bossbar dke:phase max run scoreboard players get $rtot dke.raid
execute if score @s dke.phase matches 0 if score $rd dke.raid matches 1 store result bossbar dke:phase value run scoreboard players get #bv dke.raid
execute if score @s dke.phase matches 0 unless score $rd dke.raid matches 1 run bossbar set dke:phase max 4
execute if score @s dke.phase matches 0 unless score $rd dke.raid matches 1 store result bossbar dke:phase value if entity @e[type=minecraft:end_crystal,tag=dke.p1c]
execute unless score @s dke.phase matches 0 store result bossbar dke:phase value run data get entity @s Health
execute if score 20tick trueEnding_clock matches 1 run function dke:compat/phase_name
execute if score $bars dke.compat matches 1 if score 20tick trueEnding_clock matches 1 run function dke:compat/bar_show
