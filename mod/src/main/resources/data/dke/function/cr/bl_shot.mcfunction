# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# DPB mod 1.0.22: fogonazo mas grande (1.6 -> 2.6), a juego con el cometa doble (cr/pj_init) / ejecutor: blaze / forzar: /function dke:force/crystal_raid_mob_v {v:3}
# Ultimate v228: BLAST: fogonazo 3D del mod en el blaze (/dpbvfx muzzle) y proyectil sin item (la bola, la cola, el humo negro y las rayitas los dibuja el mod: comet en cr/pj_init) / ejecutor: blaze / forzar: /function dke:force/crystal_raid_mob_v {v:3}
# ejecutor: blaze. Una carga hacia el jugador mas cercano (<=48), sin homing
execute unless entity @p[gamemode=!spectator,distance=..48] run return 0
summon minecraft:item_display ~ ~1.4 ~ {Tags:["dke.cr.pj","dke.cr.pjn"],teleport_duration:1,view_range:4f,brightness:{sky:15,block:15},item_display:"fixed",billboard:"center",transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.6f,0.6f,0.6f],translation:[0f,0f,0f]}}
execute positioned ~ ~0.5 ~ facing entity @p[gamemode=!spectator,distance=..49] feet positioned ~ ~0.9 ~ positioned ^ ^ ^0.6 run function dke:dv/c {c:"muzzle ~ ~ ~ ff7a1a 2.6 6"}
scoreboard players set @e[type=minecraft:item_display,tag=dke.cr.pjn] dke.cpt 3
function dke:cr/pj_init
