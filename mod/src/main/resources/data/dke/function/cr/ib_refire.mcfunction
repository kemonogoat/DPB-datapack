# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# 1 s despues: dispara al instante en la direccion bloqueada (menos preciso que el primer disparo: apunta 0,8 s y espera 0,2 s con la direccion fija)
tag @s remove dke.cr.ibb
scoreboard players set @s dke.cpa 1
scoreboard players operation @s dke.lsn = @s dke.lsh
playsound dke:cr.ice_crystal_shot hostile @a[distance=..60] ~ ~ ~ 0.7 1.3
function dke:cr/ib_go
