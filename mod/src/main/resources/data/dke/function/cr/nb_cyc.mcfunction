# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# Ultimate v221: aura morada del mod (destello cada 4 ticks + humo); ejecutor: breeze NECRO / forzar: Crystal Raid o Chimera
# aura morada de la carga
scoreboard players operation $nbk dke.cr = @s dke.crw
scoreboard players operation $nbk dke.cr %= $4 dke.cr
execute if score $nbk dke.cr matches 0 positioned ~ ~4.5 ~ run function dke:dv/c {c:"flash ~ ~ ~ 9933e6 4 7"}
execute if score $nbk dke.cr matches 2 positioned ~ ~4.5 ~ run function dke:dv/c {c:"smoke ~ ~ ~ 4a1470 1 1 20"}
execute if score @s dke.crw matches 220 run function dke:cr/nb_wither
execute if score @s dke.crw matches 360 run function dke:cr/nb_wither
execute if score @s dke.crw matches 500 run function dke:cr/nb_wither
execute if score @s dke.crw matches 640 run function dke:cr/nb_wither
execute if score @s dke.crw matches 780 run function dke:cr/nb_wither
