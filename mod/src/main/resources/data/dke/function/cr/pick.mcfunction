# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# v59 baraja: cada variante sale una vez hasta que han salido las 10; entonces se reinicia. Escribe $cvr
execute if score $cvu dke.cr matches 10.. run scoreboard players add $rs dke.cb 1
execute if score $cvu dke.cr matches 10.. run function dke:cr/pick_reset
execute if score $rs dke.cb matches 2.. if score $done dke.cb matches 0 run scoreboard players set $pend dke.cb 1
execute store result score $cvr dke.cr run random value 0..9
execute if score $cvr dke.cr matches 9 run scoreboard players set $cvr dke.cr 10
execute if score $cvr dke.cr matches 8 run scoreboard players set $cvr dke.cr 9
execute if score $cvr dke.cr matches 7 run scoreboard players set $cvr dke.cr 8
execute if score $cvr dke.cr matches 6 run scoreboard players set $cvr dke.cr 7
execute if score $cvr dke.cr matches 5 run scoreboard players set $cvr dke.cr 6
execute if score $cvr dke.cr matches 4 run scoreboard players set $cvr dke.cr 5
execute if score $cvr dke.cr matches 3 run scoreboard players set $cvr dke.cr 4
execute if score $cvr dke.cr matches 2 run scoreboard players set $cvr dke.cr 3
execute if score $cvr dke.cr matches 0 if score $u0 dke.cr matches 1 run return run function dke:cr/pick
execute if score $cvr dke.cr matches 1 if score $u1 dke.cr matches 1 run return run function dke:cr/pick
execute if score $cvr dke.cr matches 3 if score $u3 dke.cr matches 1 run return run function dke:cr/pick
execute if score $cvr dke.cr matches 4 if score $u4 dke.cr matches 1 run return run function dke:cr/pick
execute if score $cvr dke.cr matches 5 if score $u5 dke.cr matches 1 run return run function dke:cr/pick
execute if score $cvr dke.cr matches 6 if score $u6 dke.cr matches 1 run return run function dke:cr/pick
execute if score $cvr dke.cr matches 7 if score $u7 dke.cr matches 1 run return run function dke:cr/pick
execute if score $cvr dke.cr matches 8 if score $u8 dke.cr matches 1 run return run function dke:cr/pick
execute if score $cvr dke.cr matches 9 if score $u9 dke.cr matches 1 run return run function dke:cr/pick
execute if score $cvr dke.cr matches 10 if score $u10 dke.cr matches 1 run return run function dke:cr/pick
execute if score $cvr dke.cr matches 0 run scoreboard players set $u0 dke.cr 1
execute if score $cvr dke.cr matches 1 run scoreboard players set $u1 dke.cr 1
execute if score $cvr dke.cr matches 3 run scoreboard players set $u3 dke.cr 1
execute if score $cvr dke.cr matches 4 run scoreboard players set $u4 dke.cr 1
execute if score $cvr dke.cr matches 5 run scoreboard players set $u5 dke.cr 1
execute if score $cvr dke.cr matches 6 run scoreboard players set $u6 dke.cr 1
execute if score $cvr dke.cr matches 7 run scoreboard players set $u7 dke.cr 1
execute if score $cvr dke.cr matches 8 run scoreboard players set $u8 dke.cr 1
execute if score $cvr dke.cr matches 9 run scoreboard players set $u9 dke.cr 1
execute if score $cvr dke.cr matches 10 run scoreboard players set $u10 dke.cr 1
scoreboard players add $cvu dke.cr 1
