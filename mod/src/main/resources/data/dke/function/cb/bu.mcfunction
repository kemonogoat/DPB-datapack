# ejecutor: Chimera o clon con rafaga activa (cba=1); despacha por variante (cbv)
execute if score @s dke.cbv matches 0 run function dke:cb/bf_0
execute if score @s dke.cbv matches 1 run function dke:cb/bf_1
execute if score @s dke.cbv matches 3 run function dke:cb/bf_3
execute if score @s dke.cbv matches 4 run function dke:cb/bf_4
execute if score @s dke.cbv matches 6 run function dke:cb/bf_6
execute if score @s dke.cbv matches 8 run function dke:cb/bf_8
execute if score @s dke.cbv matches 9 run function dke:cb/bf_9
execute if score @s dke.cbv matches 10 run function dke:cb/bf_10
