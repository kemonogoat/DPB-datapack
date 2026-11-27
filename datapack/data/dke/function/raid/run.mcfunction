# Cada tick con la raid en curso. $rt > 0: cuenta atras a la siguiente oleada | $rt = -1: oleada activa
execute store result score $ra dke.raid if entity @e[tag=dke.raider]
function dke:raid/fence
execute if score $rt dke.raid matches 1.. run scoreboard players remove $rt dke.raid 1
# v330: la intro (8 s) empieza 8 s antes de la oleada 4 y de la 6
execute if score $rt dke.raid matches 0 run function dke:raid/next
execute if score $rt dke.raid matches -1 if score $ra dke.raid matches 0 run function dke:raid/cleared
# v332: reparto de objetivos cada 10 s y 0,5 s despues de salir cada oleada
execute if score $tgc dke.raid matches 1.. run scoreboard players remove $tgc dke.raid 1
execute if score $tgc dke.raid matches 0 if score $rt dke.raid matches -1 run function dke:raid/target
function dke:raid/rules
execute store result bossbar dke:raid value run scoreboard players get $ra dke.raid
