# v299 Torre (ejecutor: cristal): 5 lineas de fangs de evoker seguidas (una cabeza viaja hacia el jugador mas lejano, pegada al suelo, y sigue 5 bloques mas; al acabar sale la siguiente)
execute if score $tt dke.f1 matches 1 run scoreboard players set $xlt dke.f1 0
execute as @e[type=minecraft:marker,tag=dke.f1xht] at @s run function dke:f1/x3t_head
execute if score $tt dke.f1 matches 1.. unless entity @e[type=minecraft:marker,tag=dke.f1xht,limit=1] if score $xlt dke.f1 matches ..4 run function dke:f1/x3t_new
execute if score $tt dke.f1 matches 2.. unless entity @e[type=minecraft:marker,tag=dke.f1xht,limit=1] if score $xlt dke.f1 matches 5.. run function dke:f1/x3t_end
execute if score $tt dke.f1 matches 600.. run function dke:f1/x3t_end
