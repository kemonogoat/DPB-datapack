# DPB mod 1.0.69: ATAQUE GRAVITY-SHOCK | Prime (fase 3) | id 3
# DPB mod 1.0.69: ATAQUE que hace: dive de TRU.E; al tocar suelo, onda de gravedad que tira a los jugadores hacia el impacto / ejecutor: dragon / forzar: /dpb attack gravity_shock
# GRAVITY-SHOCK (v102). Ejecutor: dragon real de fase 2, en su posicion. Forzar: /execute as @e[type=ender_dragon,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:gsh/start
# Lanza el DIVE NORMAL de TRU.E (trueEnding_bosstime 1001, igual que la probabilidad de a_main). Al impactar en el suelo (gsh/run lo detecta) todos los jugadores reciben levitacion 75 x 1 s al instante.
execute if score $act dke.gs matches 1 run return 0
tag @e[type=minecraft:ender_dragon,tag=dke.gs.d] remove dke.gs.d
tag @s add dke.gs.d
tag @a remove dke.gs.up
tag @a remove dke.gs.t
# Ultimate v114: reinicia las marcas del aterrizaje
tag @a remove dke.gs.air
tag @a remove dke.gs.ld
scoreboard players set $act dke.gs 1
scoreboard players set $ph dke.gs 1
scoreboard players set $t dke.gs 0
scoreboard players set $it dke.gs 0
scoreboard players set @s trueEnding_bosstime 1001
# Ultimate v113: colores de los efectos. Ejecutor: dragon. Forzar: /function dke:force/gravity_shock
function dke:gsh/colors
