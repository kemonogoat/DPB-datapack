# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# DPB mod 1.0.42: la rueda normal que se rompe (3.er choque, edh/n_hit, o pared, edh/w_boom) se parte en 2: suelta 2 ojos hacia los lados (edh/e_kid) que rebotan y forman cada uno una rueda menor (grande -> 75 %, 75 % -> 25 %; la de 25 % no se parte: maximo 7 ruedas) / ejecutor: rueda dke.edh.w (en su centro) / forzar: /dpbhook chest eye y dejarse golpear 3 veces
execute if score @s dke.edhl matches 1 run scoreboard players set $l dke.edh 2
execute if score @s dke.edhl matches 1 rotated as @s positioned ^1.5 ^ ^-2.5 rotated ~90 0 run function dke:edh/e_kid
execute if score @s dke.edhl matches 1 rotated as @s positioned ^-1.5 ^ ^-2.5 rotated ~-90 0 run function dke:edh/e_kid
execute if score @s dke.edhl matches 2 run scoreboard players set $l dke.edh 3
execute if score @s dke.edhl matches 2 rotated as @s positioned ^1 ^ ^-2 rotated ~90 0 run function dke:edh/e_kid
execute if score @s dke.edhl matches 2 rotated as @s positioned ^-1 ^ ^-2 rotated ~-90 0 run function dke:edh/e_kid
