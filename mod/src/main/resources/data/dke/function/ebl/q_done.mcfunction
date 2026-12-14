# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# Ultimate v151: tambien borra la cuenta de 4 s. Ejecutor: jugador. Forzar: /function dke:ebl/q_done
# Ultimate v148: fin del QTE del hacha para este jugador: quita la inmunidad y las etiquetas. Ejecutor: jugador. Forzar: /function dke:ebl/q_done
effect clear @s minecraft:resistance
tag @s remove dke.ebq.p
tag @s remove dke.ebq.b
scoreboard players reset @s dke.ebqt
scoreboard players reset @s dke.ebqw
