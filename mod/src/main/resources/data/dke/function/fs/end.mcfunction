# DPB mod 1.0.69: parte de FURIOUS SHOT (Prime)
kill @e[type=minecraft:shulker,tag=dke.fs.sh]
kill @e[type=minecraft:item_display,tag=dke.fs.h]
kill @e[type=minecraft:marker,tag=dke.cr.t]
execute as @e[type=minecraft:ender_dragon,tag=dke.fs.mark] run tag @s remove trueEnding_inattack
tag @e[type=minecraft:ender_dragon,tag=dke.fs.mark] remove dke.fs.mark
scoreboard players set $fsa dke.fs 0
scoreboard players set $fst dke.fs 0
