# Como el dragon, cada tick: valor de la barra de color.
# Ultimate v174: Set of Fools (dke.phase 0): unica barra = torres activas (cristales dke.p1c) de 4; las demas fases, la vida del dragon / ejecutor: dragon / forzar: automatico
execute if score @s dke.phase matches 0 run bossbar set dke:phase max 4
execute if score @s dke.phase matches 0 store result bossbar dke:phase value if entity @e[type=minecraft:end_crystal,tag=dke.p1c]
execute unless score @s dke.phase matches 0 store result bossbar dke:phase value run data get entity @s Health
execute if score 20tick trueEnding_clock matches 1 run function dke:compat/phase_name
execute if score $bars dke.compat matches 1 if score 20tick trueEnding_clock matches 1 run function dke:compat/bar_show
