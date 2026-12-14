# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
scoreboard players add $k dke.cr 1
execute at @s run tp @s ^ ^ ^0.325
execute at @s if entity @a[gamemode=!spectator,distance=..1.2,limit=1] run return run function dke:cr/sp_hit
execute if score $k dke.cr matches ..7 run function dke:cr/sp_step
