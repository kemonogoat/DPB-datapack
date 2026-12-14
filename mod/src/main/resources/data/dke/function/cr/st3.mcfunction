# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
function dke:cr/sh_track
# v285: fuego: marcado 0,9 s (18 ticks) y luego espera de 0,1 s (st1); hielo: 0,8 s y espera de 0,2 s
execute if score @s dke.crv matches 0..1 if score @s dke.crw matches 18.. run scoreboard players set @s dke.crs 1
execute if score @s dke.crv matches 0..1 if score @s dke.crw matches 18.. run scoreboard players set @s dke.crw 0
execute if score @s dke.crv matches 2 if score @s dke.crw matches 16.. run scoreboard players set @s dke.crs 1
execute if score @s dke.crv matches 2 if score @s dke.crw matches 16.. run scoreboard players set @s dke.crw 0
