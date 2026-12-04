execute if score @s dke.cpd matches 1 run return 0
$execute at @s run tp @s ^ ^ ^$(d)
execute if score @s dke.cpt matches 3 at @s run particle minecraft:smoke ~ ~ ~ 0 0 0 0 1 force
# v41: hitbox BLAST 2.2 (+1 sobre v41, 1.2) y fragmento SONIC +0.2 (0.8); antes 0.6
execute if score @s dke.cpt matches 3 at @s positioned ~-1.1 ~-1.1 ~-1.1 if entity @a[gamemode=!spectator,dx=2.2,dy=2.2,dz=2.2,limit=1] run function dke:cr/bp_hit
execute if score @s dke.cpt matches 4 at @s positioned ~-0.4 ~-0.4 ~-0.4 if entity @a[gamemode=!spectator,dx=0.8,dy=0.8,dz=0.8,limit=1] run function dke:cr/bp_hit
