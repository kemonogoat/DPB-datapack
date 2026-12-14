# DPB mod 1.0.69: ATAQUE FANG LINES | Chaos Prison (fase 1) | id a16
# DPB mod 1.0.69: ATAQUE que hace: 5 lineas de colmillos de evoker hacia el jugador mas lejano / ejecutor: dragon / forzar: /dpb attack fang_lines_dragon
# v299 Dragon (ejecutor: dragon): 5 lineas de fangs de evoker seguidas (una cabeza viaja hacia el jugador mas lejano, pegada al suelo, y sigue 5 bloques mas; al acabar sale la siguiente)
execute if score $t dke.f1 matches 1 run scoreboard players set $xld dke.f1 0
execute as @e[type=minecraft:marker,tag=dke.f1xhd] at @s run function dke:f1/x3d_head
execute if score $t dke.f1 matches 1.. unless entity @e[type=minecraft:marker,tag=dke.f1xhd,limit=1] if score $xld dke.f1 matches ..4 run function dke:f1/x3d_new
execute if score $t dke.f1 matches 2.. unless entity @e[type=minecraft:marker,tag=dke.f1xhd,limit=1] if score $xld dke.f1 matches 5.. run function dke:f1/x3d_end
execute if score $t dke.f1 matches 600.. run function dke:f1/x3d_end
