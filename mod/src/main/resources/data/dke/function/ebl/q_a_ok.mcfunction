# Ultimate v143: QTE del hacha superado (solo sale con las 3 espadas bloqueadas): su marcador recibe dke.ebl.cb; en $t 160 el hacha no golpea, sube y cae (ebl/x_start). Ejecutor: jugador (lo llama el mod). Forzar: /function dke:ebl/q_a_ok entre $t 149 y 159
execute unless score $t dke.ebl matches 140..159 run return 0
scoreboard players operation $k dke.ebl = @s dke.ebl
execute as @e[type=minecraft:marker,tag=dke.ebl.c] if score @s dke.ebl = $k dke.ebl run tag @s add dke.ebl.cb
function dke:ebl/parry_fx
