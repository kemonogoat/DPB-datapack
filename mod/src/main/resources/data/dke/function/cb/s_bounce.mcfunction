# ejecutor: Chimera. Proyectil de blast que rebota en las 5 varas y acaba en el jugador
summon minecraft:item_display ~ ~1.4 ~ {Tags:["dke.cb.bn","dke.cb.bnn"],teleport_duration:1,view_range:8f,brightness:{sky:15,block:15},item:{id:"minecraft:fire_charge",count:1},item_display:"fixed",billboard:"center",transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.8f,0.8f,0.8f],translation:[0f,0f,0f]}}
scoreboard players set @e[type=minecraft:item_display,tag=dke.cb.bnn] dke.cbi 1
scoreboard players set @e[type=minecraft:item_display,tag=dke.cb.bnn] dke.cba 0
tag @e[type=minecraft:item_display,tag=dke.cb.bnn] remove dke.cb.bnn
