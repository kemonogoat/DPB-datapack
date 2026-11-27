kill @e[type=minecraft:marker,tag=dke.ui.c]
kill @e[type=minecraft:item_display,tag=dke.ui.sw]
tag @a remove dke.ui.hit
tag @a remove dke.ui.tg
execute as @e[type=minecraft:ender_dragon,tag=dke.ui.mark] run tag @s remove trueEnding_inattack
tag @e[type=minecraft:ender_dragon,tag=dke.ui.mark] remove dke.ui.mark
scoreboard players set $act dke.ui 0
scoreboard players set $t dke.ui 0
