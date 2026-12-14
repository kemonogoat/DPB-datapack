# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# ejecutor: tridente en vuelo (global, cada tick). 8 sub-pasos de 0,325 = 2,6 bloques/tick (como Omnitrident), atraviesa bloques; vida maxima 60 ticks
scoreboard players add @s dke.lst 1
scoreboard players set $k dke.cr 0
function dke:cr/sp_step
execute if score @s dke.lst matches 60.. run kill @s
