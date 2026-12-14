# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# Ultimate v151: resta 1 tick a la cuenta de 4 s del jugador; al llegar a 0 sin sacar el hacha: castigo (ebl/q_pen). Ejecutor: jugador con dke.ebq.p y dke.ebqw. Forzar: /scoreboard players set @s dke.ebqw 1 durante la W
scoreboard players remove @s dke.ebqw 1
execute if score @s dke.ebqw matches 10 run playsound minecraft:block.note_block.bass player @s ~ ~ ~ 1 0.5
execute if score @s dke.ebqw matches 0 run function dke:ebl/q_pen
