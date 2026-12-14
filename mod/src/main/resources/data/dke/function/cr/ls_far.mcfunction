# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# ejecutor: jugador mas cercano al blaze, en su posicion
function dke:cr/ls_mk
execute at @e[type=minecraft:marker,tag=dke.ls.tw,sort=furthest,limit=1] run function dke:cr/ls_place
kill @e[type=minecraft:marker,tag=dke.ls.tw]
