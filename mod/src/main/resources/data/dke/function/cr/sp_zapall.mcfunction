# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# cada 0,5 s: quien toca una de las 4 paredes del cable recibe 10 hp (una sola vez aunque toque dos)
execute positioned ~-2.2 ~-0.3 ~-2.2 as @a[gamemode=!spectator,dx=0.4,dy=3.6,dz=4.4] run tag @s add dke.cr.zap
execute positioned ~1.8 ~-0.3 ~-2.2 as @a[gamemode=!spectator,dx=0.4,dy=3.6,dz=4.4] run tag @s add dke.cr.zap
execute positioned ~-2.2 ~-0.3 ~-2.2 as @a[gamemode=!spectator,dx=4.4,dy=3.6,dz=0.4] run tag @s add dke.cr.zap
execute positioned ~-2.2 ~-0.3 ~1.8 as @a[gamemode=!spectator,dx=4.4,dy=3.6,dz=0.4] run tag @s add dke.cr.zap
execute as @a[tag=dke.cr.zap] at @s run function dke:cr/sp_zap
