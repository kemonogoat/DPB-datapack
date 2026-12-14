# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# Ultimate v233: hielo: suelta nieve (snowto del mod) a lo largo del rayo / ejecutor: vara del blaze / forzar: /function dke:force/crystal_raid_mob_v {v:1}
# Ultimate v227: fin del rayo: lo dibuja desde la salida (marcador dke.cr.rs) hasta aqui, aplica el golpe si hay jugador y borra el marcador; ejecutor: vara del blaze (posicion = punta del rayo, giro = disparo) / forzar: /function dke:force/crystal_raid_mob_v {v:0}
execute if score $cv dke.cr matches 0 run function dke:dv/c {c:"beamto ~ ~ ~ @e[type=minecraft:marker,tag=dke.cr.rs,limit=1] ffa020 0.5 8"}
execute if score $cv dke.cr matches 1 run function dke:dv/c {c:"beamto ~ ~ ~ @e[type=minecraft:marker,tag=dke.cr.rs,limit=1] 8fd8ff 0.4 8"}
execute if score $cv dke.cr matches 1 run function dke:dv/c {c:"snowto ~ ~ ~ @e[type=minecraft:marker,tag=dke.cr.rs,limit=1] 24 30"}
execute positioned ~ ~-0.9 ~ as @a[gamemode=!spectator,distance=..0.5,limit=1] run function dke:cr/hit_ray
kill @e[type=minecraft:marker,tag=dke.cr.rs]
