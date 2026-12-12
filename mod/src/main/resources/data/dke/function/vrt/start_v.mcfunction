# VIRTUE-V: mismo ataque pero vertical (figura horizontal en el suelo, beacon 3 s y luego va hacia el jugador). Ejecutor: dragon real de fase 2. Forzar: /execute as @e[type=ender_dragon,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:vrt/start_v
function dke:vrt/start
execute if score $act dke.vrt matches 1 run scoreboard players set $v dke.vrt 1
