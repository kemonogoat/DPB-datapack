# DPB mod 1.0.69: parte de FURIOUS SHOT (Prime)
# crea la vara de blaze (marca de apuntado)
summon minecraft:item_display ~ ~0.5 ~ {Tags:["dke.fs.h"],teleport_duration:1,item:{id:"minecraft:blaze_rod",count:1},item_display:"fixed",brightness:{sky:15,block:15},transformation:{left_rotation:[0.2706f,-0.65328f,-0.2706f,0.65328f],right_rotation:[0f,0f,0f,1f],scale:[1.8f,1.8f,1.8f],translation:[0f,0f,0f]}}
execute if score @s dke.crv matches 3 run data modify entity @n[type=minecraft:item_display,tag=dke.fs.h,distance=..2] item.id set value "minecraft:fire_charge"
execute if score @s dke.crv matches 4 run data modify entity @n[type=minecraft:item_display,tag=dke.fs.h,distance=..2] item.id set value "minecraft:echo_shard"
execute if score @s dke.crv matches 1 run data modify entity @n[type=minecraft:item_display,tag=dke.fs.h,distance=..2] item.id set value "minecraft:breeze_rod"
