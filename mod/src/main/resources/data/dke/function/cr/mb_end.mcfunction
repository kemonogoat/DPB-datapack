# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# el blaze no fue derrotado en 50 s: se va y sus minas se quedan 30 s (600 ticks)
tag @e[type=minecraft:item_display,tag=dke.cr.mn] add dke.cr.mo
scoreboard players set @e[type=minecraft:item_display,tag=dke.cr.mn] dke.lsh 600
execute unless entity @s[tag=dke.st] run scoreboard players set $crcd dke.cr 40
kill @s
