# DPB mod 1.0.69: ATAQUE ARROW RAIN | Chaos Prison (fase 1) | id a19
# DPB mod 1.0.69: ATAQUE que hace: marca 6 puntos y cae una lluvia de flechas en cada uno / ejecutor: dragon / forzar: /dpb attack arrow_rain_dragon
# v299 Dragon (ejecutor: dragon): marca 6 puntos cerca del jugador mas lejano (2 s) y despues caen 9 flechas (poder 4: damage 4.5) en cada punto, una tanda cada 0,1 s (2 ticks)
execute if score $t dke.f1 matches 1 run function dke:f1/x6d_init
# DPB mod 1.0.2i: circulo rojo pixelado del mod donde caen las flechas (sigue el relieve; sin particulas vanilla)
execute if score $t dke.f1 matches 1 as @e[type=minecraft:marker,tag=dke.f1xad] run dpbvfx groundring @s ff2a2a 1.2 42
execute if score $t dke.f1 matches 1..40 as @e[type=minecraft:marker,tag=dke.f1xad] at @s run function dke:f1/x6d_mark
execute if score $t dke.f1 matches 41 as @e[type=minecraft:marker,tag=dke.f1xad] at @s run function dke:f1/x6d_drop
execute if score $t dke.f1 matches 43 as @e[type=minecraft:marker,tag=dke.f1xad] at @s run function dke:f1/x6d_drop
execute if score $t dke.f1 matches 45 as @e[type=minecraft:marker,tag=dke.f1xad] at @s run function dke:f1/x6d_drop
execute if score $t dke.f1 matches 47 as @e[type=minecraft:marker,tag=dke.f1xad] at @s run function dke:f1/x6d_drop
execute if score $t dke.f1 matches 49 as @e[type=minecraft:marker,tag=dke.f1xad] at @s run function dke:f1/x6d_drop
execute if score $t dke.f1 matches 51 as @e[type=minecraft:marker,tag=dke.f1xad] at @s run function dke:f1/x6d_drop
execute if score $t dke.f1 matches 53 as @e[type=minecraft:marker,tag=dke.f1xad] at @s run function dke:f1/x6d_drop
execute if score $t dke.f1 matches 55 as @e[type=minecraft:marker,tag=dke.f1xad] at @s run function dke:f1/x6d_drop
execute if score $t dke.f1 matches 57 as @e[type=minecraft:marker,tag=dke.f1xad] at @s run function dke:f1/x6d_drop
execute if score $t dke.f1 matches 62.. run function dke:f1/x6d_end
