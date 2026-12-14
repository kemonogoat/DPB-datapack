# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# Ultimate v233: nieve (snowto) a lo largo del rayo / ejecutor: proyectil de hielo / forzar: /function dke:force/crystal_raid_mob_v {v:1}
# Ultimate v224: disparo INSTANTANEO del hielo (hasta el jugador + 10, maximo 70 bloques); dibuja UN rayo del mod desde la salida hasta donde se detiene (marcador temporal dke.cr.ibs; si impacta lo dibuja cr/ib_hit) / ejecutor: proyectil / forzar: /function dke:force/crystal_raid_mob_v {v:1}
tag @s add dke.cr.ibc
summon minecraft:marker ~ ~ ~ {Tags:["dke.cr.ibs"]}
function dke:cr/ib_step
execute if entity @s at @e[type=minecraft:marker,tag=dke.cr.ibs,limit=1] run function dke:dv/c {c:"beamto ~ ~ ~ @e[type=minecraft:marker,tag=dke.cr.ibc,limit=1] 8fd8ff 0.45 6"}
execute if entity @s at @e[type=minecraft:marker,tag=dke.cr.ibs,limit=1] run function dke:dv/c {c:"snowto ~ ~ ~ @e[type=minecraft:marker,tag=dke.cr.ibc,limit=1] 24 30"}
kill @e[type=minecraft:marker,tag=dke.cr.ibs]
tag @s remove dke.cr.ibc
