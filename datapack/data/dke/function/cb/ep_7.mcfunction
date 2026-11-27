summon minecraft:item_display -13 70 -40 {Tags:["dke.cb.ep","dke.cb.epn"],teleport_duration:1,view_range:8f,brightness:{sky:15,block:15},item:{id:"minecraft:prismarine_shard",count:1},item_display:"fixed",billboard:"center",transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.6f,1.6f,1.6f],translation:[0f,0f,0f]}}
scoreboard players set @e[type=minecraft:item_display,tag=dke.cb.epn] dke.cbi 7
execute as @e[type=minecraft:item_display,tag=dke.cb.epn] at @s facing 0 92 0 run tp @s ~ ~ ~ ~ ~
tag @e[type=minecraft:item_display,tag=dke.cb.epn] remove dke.cb.epn
playsound minecraft:entity.blaze.shoot hostile @a[predicate=dke:dragon_lair] -13 70 -40 3 1.05
