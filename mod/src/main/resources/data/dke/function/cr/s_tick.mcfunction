# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# ejecutor: amatista (atraviesa bloques). v261: la del dragon (kind 0) vuela a 2,6 bloques/tick, igual que el tridente de omnitrident (4 subpasos de 0,65 con comprobacion de impacto en cada uno); alcance maximo 125 bloques (48 ticks x 2,6 = 124,8). La del shulker (kind 1) ya no se usa (el shulker dispara con rayo).
execute if score @s dke.crk matches 0 if score $crhit dke.cr matches 1 run return run kill @s
scoreboard players add @s dke.crd 1
scoreboard players set $hit dke.cr 0
execute if score @s dke.crk matches 0 run function dke:cr/s_sub
execute if score @s dke.crk matches 0 run function dke:cr/s_sub
execute if score @s dke.crk matches 0 run function dke:cr/s_sub
execute if score @s dke.crk matches 0 run function dke:cr/s_sub
execute if score @s dke.crk matches 0 if score $hit dke.cr matches 1 run return run kill @s
execute if score @s dke.crk matches 0 if score @s dke.crd matches 48.. run kill @s
execute if score @s dke.crk matches 1 run tp @s ^ ^ ^1
execute if score @s dke.crk matches 1 at @s positioned ~-0.5 ~-0.5 ~-0.5 as @a[dx=0,dy=0,dz=0,gamemode=!spectator,limit=1] at @s run function dke:cr/hit_sh
execute if score @s dke.crk matches 1 if score @s dke.crd matches 100.. run kill @s
