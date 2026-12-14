# DPB mod 1.0.69: ATAQUE VIRTUE-V | Prime (fase 3) | id 4
# DPB mod 1.0.69: ATAQUE que hace: figura en el suelo bajo el jugador, beacon de 3 s y luego el rayo avanza hacia el jugador / ejecutor: dragon / forzar: /dpb attack virtue_v
# VIRTUE-V: mismo ataque pero vertical (figura horizontal en el suelo, beacon 3 s y luego va hacia el jugador). Ejecutor: dragon real de fase 2. Forzar: /execute as @e[type=ender_dragon,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:vrt/start_v
function dke:vrt/start
execute if score $act dke.vrt matches 1 run scoreboard players set $v dke.vrt 1
