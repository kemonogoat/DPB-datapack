# ender_attacks:bilinear/end (as marcador) Los planos se desvanecen
kill @e[type=minecraft:item_display,tag=bl_ball]
particle minecraft:end_rod ~ ~22 ~ 8 20 8 0.3 100 force
function #ender_attacks:bilinear/on_end
scoreboard players set #run ender_bil 0
kill @s
