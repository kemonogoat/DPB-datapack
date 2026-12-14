# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# crea la amatista en mano (sprite 2D de 1 px, el mismo item que las del dragon)
summon minecraft:item_display ~ ~1.2 ~ {Tags:["dke.cr.h"],teleport_duration:1,item:{id:"minecraft:blaze_rod",count:1},item_display:"fixed",brightness:{sky:15,block:15},transformation:{left_rotation:[0.2706f,-0.65328f,-0.2706f,0.65328f],right_rotation:[0f,0f,0f,1f],scale:[1.8f,1.8f,1.8f],translation:[0f,0f,0f]}}
execute if score @s dke.crv matches 1 run data modify entity @n[type=minecraft:item_display,tag=dke.cr.h,distance=..2] item.id set value "minecraft:breeze_rod"
execute if score @s dke.crv matches 5 run data modify entity @n[type=minecraft:item_display,tag=dke.cr.h,distance=..2] item.id set value "minecraft:breeze_rod"
execute if score @s dke.crv matches 3 run data modify entity @n[type=minecraft:item_display,tag=dke.cr.h,distance=..2] item.id set value "minecraft:fire_charge"
execute if score @s dke.crv matches 4 run data modify entity @n[type=minecraft:item_display,tag=dke.cr.h,distance=..2] item.id set value "minecraft:echo_shard"
execute if score @s dke.crv matches 4 run data modify entity @n[type=minecraft:item_display,tag=dke.cr.h,distance=..2] transformation.left_rotation set value [-0.2706f,-0.65328f,0.2706f,0.65328f]
