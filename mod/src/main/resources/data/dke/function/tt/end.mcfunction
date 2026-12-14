# DPB mod 1.0.69: parte de TOWERTRIDENT (Prime)
kill @e[type=minecraft:item_display,tag=dke.tt.t]
kill @e[type=minecraft:marker,tag=dke.tt]
execute as @e[type=minecraft:ender_dragon,tag=dke.tt.mark] run tag @s remove trueEnding_inattack
tag @e[type=minecraft:ender_dragon,tag=dke.tt.mark] remove dke.tt.mark
tag @a remove dke.tt.pt
scoreboard players set $ta dke.tt 0
