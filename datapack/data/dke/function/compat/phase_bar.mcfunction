# Como el dragon, cada tick: valor de la barra de color.
execute store result bossbar dke:phase value run data get entity @s Health
execute if score 20tick trueEnding_clock matches 1 run function dke:compat/phase_name
execute if score $bars dke.compat matches 1 if score 20tick trueEnding_clock matches 1 run function dke:compat/bar_show
