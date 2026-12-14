function dke:cb/body
execute unless entity @e[type=minecraft:marker,tag=dke.cr.t,limit=1] run return 0
# ejecutor: blaze. Una carga igneo hacia el jugador mas cercano (<=48), sin homing
summon minecraft:item_display ~ ~1.4 ~ {Tags:["dke.cr.pj","dke.cr.pjn"],teleport_duration:1,view_range:4f,brightness:{sky:15,block:15},item:{id:"minecraft:fire_charge",count:1},item_display:"fixed",billboard:"center",transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.6f,0.6f,0.6f],translation:[0f,0f,0f]}}
scoreboard players set @e[type=minecraft:item_display,tag=dke.cr.pjn] dke.cpt 3
function dke:cb/pj_init

kill @e[type=minecraft:marker,tag=dke.cr.t]
