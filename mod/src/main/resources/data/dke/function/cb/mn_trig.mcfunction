scoreboard players operation $g dke.cb = @s dke.cbg
tag @e[type=minecraft:item_display,tag=dke.cb.mn] remove dke.cb.mx
execute as @e[type=minecraft:item_display,tag=dke.cb.mn] if score @s dke.cbg = $g dke.cb run tag @s add dke.cb.mx
execute as @e[type=minecraft:item_display,tag=dke.cb.mx] at @s run function dke:cb/mn_boom
