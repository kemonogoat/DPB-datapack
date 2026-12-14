# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# Ultimate v143: QTE de espada superado: el tajo que viene no le hace dano (tag dke.ebl.b1/b2/b3 segun $t) y suma 1 bloqueo (dke.eblq). Ejecutor: jugador (lo llama el mod). Forzar: /function dke:ebl/q_s_ok durante el ataque
# Ultimate v148: si el jugador esta en el QTE del hacha, es el tajo sorpresa (ebl/q_s2_ok). Ejecutor: jugador. Forzar: /function dke:ebl/q_s_ok
execute if entity @s[tag=dke.ebq.p] run return run function dke:ebl/q_s2_ok
# Ultimate v145: ademas marca su marcador (dke.ebl.m1/m2/m3) para que su espada haga la animacion de bloqueo en vez del tajo. Ejecutor: jugador. Forzar: /function dke:ebl/q_s_ok
execute if score $t dke.ebl matches 40..64 run tag @s add dke.ebl.b1
execute if score $t dke.ebl matches 65..84 run tag @s add dke.ebl.b2
execute if score $t dke.ebl matches 85..104 run tag @s add dke.ebl.b3
execute if score $t dke.ebl matches 40..104 run scoreboard players add @s dke.eblq 1
execute if score $t dke.ebl matches 60..64 run function dke:ebl/parry_fx
execute if score $t dke.ebl matches 80..84 run function dke:ebl/parry_fx
execute if score $t dke.ebl matches 100..104 run function dke:ebl/parry_fx
scoreboard players operation $k dke.ebl = @s dke.ebl
execute if score $t dke.ebl matches 40..64 as @e[type=minecraft:marker,tag=dke.ebl.c] if score @s dke.ebl = $k dke.ebl run tag @s add dke.ebl.m1
execute if score $t dke.ebl matches 65..84 as @e[type=minecraft:marker,tag=dke.ebl.c] if score @s dke.ebl = $k dke.ebl run tag @s add dke.ebl.m2
execute if score $t dke.ebl matches 85..104 as @e[type=minecraft:marker,tag=dke.ebl.c] if score @s dke.ebl = $k dke.ebl run tag @s add dke.ebl.m3
