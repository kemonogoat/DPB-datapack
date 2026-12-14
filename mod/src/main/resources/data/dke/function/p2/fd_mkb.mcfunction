# DPB mod 1.0.69: parte de FURIOUS DIVE (Prime)
# crea el beacon (amatista, mismo modelo que los del SUPER DIVE) de un brazo recien invocado (dke.fdarm.new) y los empareja por id
scoreboard players add $fdid dke.ev 1
summon minecraft:item_display ~ ~ ~ {Tags:["dke.fdb","dke.fdb.new"],item:{id:"minecraft:amethyst_shard",count:1,components:{"minecraft:custom_model_data":4210022}},billboard:"vertical",view_range:4f,brightness:{block:15,sky:15},teleport_duration:1,transformation:{translation:[0f,48.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,145f,1f],right_rotation:[0f,0f,0f,1f]}}
scoreboard players operation @e[type=minecraft:item_display,tag=dke.fdb.new] dke.evid = $fdid dke.ev
scoreboard players operation @e[type=minecraft:marker,tag=dke.fdarm.new] dke.evid = $fdid dke.ev
scoreboard players set @e[type=minecraft:marker,tag=dke.fdarm.new] dke.hzang 0
tag @e[type=minecraft:item_display,tag=dke.fdb.new] remove dke.fdb.new
tag @e[type=minecraft:marker,tag=dke.fdarm.new] remove dke.fdarm.new
playsound minecraft:block.beacon.activate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 1.2
# Ultimate v122: haz de end_gateway en cada faro. Forzar: /function dke:force/furious_dive
function dke:dvx/gw_start
