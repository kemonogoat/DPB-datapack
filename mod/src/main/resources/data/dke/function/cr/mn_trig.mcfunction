# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# explotan TODAS las minas existentes
tag @e[type=minecraft:item_display,tag=dke.cr.mn] add dke.cr.mx
execute as @e[type=minecraft:item_display,tag=dke.cr.mx] at @s run function dke:cr/mn_boom
