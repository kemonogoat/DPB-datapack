# Ultimate v96: puntos mas separados (12 bloques) y flechas repartidas alrededor de cada punto (2,5 bloques). Ejecutor: cristal. Forzar: /function dke:force/cp/t29
# v299 Torre (ejecutor: cristal): marca 6 puntos cerca del jugador mas lejano (2 s) y despues caen 9 flechas (poder 4: damage 4.5) en cada punto, una tanda cada 0,1 s (2 ticks)
execute if score $tt dke.f1 matches 1 run function dke:f1/x6t_init
execute if score $tt dke.f1 matches 1..40 as @e[type=minecraft:marker,tag=dke.f1xat] at @s run function dke:f1/x6t_mark
execute if score $tt dke.f1 matches 41 as @e[type=minecraft:marker,tag=dke.f1xat] at @s run function dke:f1/x6t_drop
execute if score $tt dke.f1 matches 43 as @e[type=minecraft:marker,tag=dke.f1xat] at @s run function dke:f1/x6t_drop
execute if score $tt dke.f1 matches 45 as @e[type=minecraft:marker,tag=dke.f1xat] at @s run function dke:f1/x6t_drop
execute if score $tt dke.f1 matches 47 as @e[type=minecraft:marker,tag=dke.f1xat] at @s run function dke:f1/x6t_drop
execute if score $tt dke.f1 matches 49 as @e[type=minecraft:marker,tag=dke.f1xat] at @s run function dke:f1/x6t_drop
execute if score $tt dke.f1 matches 51 as @e[type=minecraft:marker,tag=dke.f1xat] at @s run function dke:f1/x6t_drop
execute if score $tt dke.f1 matches 53 as @e[type=minecraft:marker,tag=dke.f1xat] at @s run function dke:f1/x6t_drop
execute if score $tt dke.f1 matches 55 as @e[type=minecraft:marker,tag=dke.f1xat] at @s run function dke:f1/x6t_drop
execute if score $tt dke.f1 matches 57 as @e[type=minecraft:marker,tag=dke.f1xat] at @s run function dke:f1/x6t_drop
execute if score $tt dke.f1 matches 62.. run function dke:f1/x6t_end
