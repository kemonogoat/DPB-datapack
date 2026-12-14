# DPB mod 1.0.69: parte de EVOLVED VORTEX (Prime)
# crea el beacon negro (el brazo ya esta invocado con tag dke.ev.new) y reparte ids
scoreboard players add $id dke.ev 1
summon minecraft:item_display ~ ~ ~ {Tags:["dke.ev","dke.ev.b","dke.ev.new"],item:{id:"minecraft:diamond",count:1,components:{"minecraft:custom_model_data":4210050}},billboard:"vertical",view_range:4f,brightness:{block:15,sky:15},teleport_duration:1,transformation:{translation:[0f,48.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,145f,1f],right_rotation:[0f,0f,0f,1f]}}
scoreboard players operation @e[tag=dke.ev.new] dke.evid = $id dke.ev
scoreboard players operation @e[tag=dke.ev.new] dke.evv = $cv dke.ev
scoreboard players operation @e[type=minecraft:marker,tag=dke.ev.new] dke.evr = $r dke.ev
scoreboard players set @e[type=minecraft:marker,tag=dke.ev.new] dke.evs 0
tag @e[tag=dke.ev.new] remove dke.ev.new
