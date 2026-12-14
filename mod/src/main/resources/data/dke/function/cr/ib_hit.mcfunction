# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# Ultimate v233: nieve (snowto) a lo largo del rayo / ejecutor: proyectil de hielo / forzar: /function dke:force/crystal_raid_mob_v {v:1}
# Ultimate v224: si el impacto es del tramo en vuelo dibuja el rayo hasta aqui antes de borrarse / ejecutor: proyectil de hielo / forzar: /function dke:force/crystal_raid_mob_v {v:1}
# ejecutor: proyectil, posicionado 0,9 bajo el (como el rayo). Dano de hielo (4 + hambre III + cristal) y desaparece
scoreboard players set $cv dke.cr 1
execute as @a[gamemode=!spectator,distance=..0.9,limit=1,sort=nearest] run function dke:cr/hit_ray
execute at @e[type=minecraft:marker,tag=dke.cr.ibs,limit=1] run function dke:dv/c {c:"beamto ~ ~ ~ @e[type=minecraft:marker,tag=dke.cr.ibc,limit=1] 8fd8ff 0.45 6"}
execute at @e[type=minecraft:marker,tag=dke.cr.ibs,limit=1] run function dke:dv/c {c:"snowto ~ ~ ~ @e[type=minecraft:marker,tag=dke.cr.ibc,limit=1] 24 30"}
kill @s
