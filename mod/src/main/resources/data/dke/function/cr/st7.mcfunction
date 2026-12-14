# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# rafaga de hielo en curso: balas 2 y 3 a los 10 y 20 ticks (0,5 s entre balas = justo la inmunidad al dano de 10 ticks, asi las 3 hacen dano)
# v284: tras CADA bala el breeze vuelve a rastrear al jugador 0,4 s (8 ticks) con la breeze rod: ticks 1-8, 11-18 y 21-28; tras la 3.a (tick 28) 1 s de cooldown (estado 2) o recarga / fin
execute if score @s dke.crw matches 1..8 run function dke:cr/sh_track
execute if score @s dke.crw matches 11..18 run function dke:cr/sh_track
execute if score @s dke.crw matches 21..28 run function dke:cr/sh_track
execute if score @s dke.crw matches 10 run function dke:cr/ice_bullet
execute if score @s dke.crw matches 20 run function dke:cr/ice_bullet
execute if score @s dke.crw matches 28.. run function dke:cr/ice_end
