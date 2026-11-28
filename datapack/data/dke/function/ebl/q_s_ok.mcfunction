# Ultimate v143: QTE de espada superado: el tajo que viene no le hace dano (tag dke.ebl.b1/b2/b3 segun $t) y suma 1 bloqueo (dke.eblq). Ejecutor: jugador (lo llama el mod). Forzar: /function dke:ebl/q_s_ok durante el ataque
execute if score $t dke.ebl matches 40..64 run tag @s add dke.ebl.b1
execute if score $t dke.ebl matches 65..84 run tag @s add dke.ebl.b2
execute if score $t dke.ebl matches 85..104 run tag @s add dke.ebl.b3
execute if score $t dke.ebl matches 40..104 run scoreboard players add @s dke.eblq 1
execute if score $t dke.ebl matches 60..64 run function dke:ebl/parry_fx
execute if score $t dke.ebl matches 80..84 run function dke:ebl/parry_fx
execute if score $t dke.ebl matches 100..104 run function dke:ebl/parry_fx
