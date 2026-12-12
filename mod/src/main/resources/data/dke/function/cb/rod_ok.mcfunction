execute positioned over motion_blocking_no_leaves positioned ~ ~0.5 ~ run summon minecraft:item_display ~ ~ ~ {Tags:["dke.cb.rod","dke.cb.rodn"],item:{id:"minecraft:blaze_rod",count:1},item_display:"fixed",billboard:"vertical",teleport_duration:1,view_range:6f,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,-0.38268f,0.92388f],right_rotation:[0f,0f,0f,1f],scale:[1f,2f,1f],translation:[0f,0f,0f]}}
scoreboard players operation @e[type=minecraft:item_display,tag=dke.cb.rodn] dke.cbi = $ri dke.cb
tag @e[type=minecraft:item_display,tag=dke.cb.rodn] remove dke.cb.rodn
scoreboard players add $ri dke.cb 1
kill @s
