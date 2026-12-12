# Chaos Prison (fase <=1): un rayo (el de los beacons de Chaos Prison) cae sobre la cama y la hace desaparecer. En Prime solo humo.
particle minecraft:poof ~ ~0.5 ~ 0.4 0.3 0.4 0.05 12 force
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=..1},limit=1] run return 0
summon minecraft:item_display ~ ~ ~ {Tags:["dke.bed.ray"],item:{id:"minecraft:diamond",count:1,components:{"minecraft:custom_model_data":4210019}},billboard:"vertical",view_range:4f,brightness:{block:15,sky:15},teleport_duration:1,transformation:{translation:[0f,48.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,145f,1f],right_rotation:[0f,0f,0f,1f]}}
particle minecraft:electric_spark ~ ~0.5 ~ 0.5 1 0.5 0.3 40 force
particle minecraft:explosion ~ ~0.5 ~ 0.3 0.3 0.3 0 2 force
playsound minecraft:entity.lightning_bolt.thunder hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 1
