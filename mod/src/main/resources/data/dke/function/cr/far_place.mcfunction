# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# v57 ejecutor: jugador alcanzado. Coloca el mob nuevo (tag dke.cr.nsh) detras de la torre mas lejana del jugador, a ras de suelo (como el life steal)
function dke:cr/ls_mk
tag @e[type=minecraft:breeze,tag=dke.cr.nsh,limit=1] add dke.cr.fpn
tag @e[type=minecraft:blaze,tag=dke.cr.nsh,limit=1] add dke.cr.fpn
execute at @e[type=minecraft:marker,tag=dke.ls.tw,sort=furthest,limit=1] run function dke:cr/fp_tp
tag @e[tag=dke.cr.fpn] remove dke.cr.fpn
kill @e[type=minecraft:marker,tag=dke.ls.tw]
