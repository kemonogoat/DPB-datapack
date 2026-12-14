# DPB mod 1.0.69: ATAQUE FANG WAVE | Torres (Chaos Prison y Prime) | id t8
# DPB mod 1.0.69: ATAQUE que hace: ola de colmillos que viaja de la torre al jugador / ejecutor: cristal torre / forzar: /dpb attack cp/t8
# Ola de fangs: una cabeza (marker) viaja de la torre hacia el jugador a 1 bloque/tick, pegada al suelo (heightmap), y sigue 5 bloques mas alla
execute if score $tt dke.f1 matches 1 run function dke:f1/t8_init
execute if score $tt dke.f1 matches 2.. as @e[type=minecraft:marker,tag=dke.f1fh] at @s run function dke:f1/t8_head
execute if score $tt dke.f1 matches 2.. unless entity @e[type=minecraft:marker,tag=dke.f1fh,limit=1] run function dke:f1/tower_end
execute if score $fe dke.f1 matches 6.. run function dke:f1/tower_end
execute if score $tt dke.f1 matches 140.. run function dke:f1/tower_end
