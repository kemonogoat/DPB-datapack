# DPB mod 1.0.69: parte de SNIPER TOWER (Prime)
execute as @e[tag=dke.st] at @s run kill @e[type=minecraft:item_display,tag=dke.cr.h,distance=..4]
kill @e[tag=dke.st]
execute as @e[type=minecraft:ender_dragon,tag=dke.stw.mark] run tag @s remove trueEnding_inattack
tag @e[type=minecraft:ender_dragon,tag=dke.stw.mark] remove dke.stw.mark
scoreboard players set $sta dke.stw 0
scoreboard players set $stt dke.stw 0
