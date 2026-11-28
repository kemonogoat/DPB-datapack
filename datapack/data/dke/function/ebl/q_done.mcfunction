# Ultimate v148: fin del QTE del hacha para este jugador: quita la inmunidad y las etiquetas. Ejecutor: jugador. Forzar: /function dke:ebl/q_done
effect clear @s minecraft:resistance
tag @s remove dke.ebq.p
tag @s remove dke.ebq.b
scoreboard players reset @s dke.ebqt
