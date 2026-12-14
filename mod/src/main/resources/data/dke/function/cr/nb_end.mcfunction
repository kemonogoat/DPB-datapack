# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# Ultimate v221: explosion morada del mod; ejecutor: breeze NECRO / forzar: Crystal Raid o Chimera
kill @e[type=minecraft:item_display,tag=dke.cr.nc,distance=..8]
function dke:dv/c {c:"burst ~ ~0.9 ~ 9933e6 2.5"}
execute unless entity @s[tag=dke.st] run scoreboard players set $crcd dke.cr 40
kill @s
