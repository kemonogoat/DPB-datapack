# ejecutor: marcador del proyectil de aguanieve (cba 0 = flota 1 s, 1 = cae recto, 2 = aguanieve 10 s)
scoreboard players add @s dke.cbw 1
execute if score @s dke.cba matches 0 run return run function dke:cb/sl_a
execute if score @s dke.cba matches 1 run return run function dke:cb/sl_b
function dke:cb/sl_c
