# DPB mod 1.0.69: parte de VIRTUE V/H y FURIOUS VIRTUE (Prime)
# v95: ejecutor = marcador de la figura; posicion = suelo bajo la figura; rotacion = hacia el jugador (horizontal). Se crea un beacon NUEVO e independiente (tag dke.vrv.mv, lo mueve vrt/mv_tick sin depender de f1/bm_*).
scoreboard players set $lf dke.vrt 1
summon minecraft:item_display ~ ~ ~ {Tags:["dke.vrv.mv_new"],view_range:6.0f,item:{id:"minecraft:amethyst_shard",count:1,components:{"minecraft:custom_model_data":4210022}},billboard:"vertical",brightness:{block:15,sky:15},transformation:{translation:[0f,48.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,145f,1f],right_rotation:[0f,0f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=dke.vrv.mv_new] run tp @s ~ ~ ~ facing ^ ^ ^1
scoreboard players set @e[type=minecraft:item_display,tag=dke.vrv.mv_new] dke.hzang 0
tag @e[type=minecraft:item_display,tag=dke.vrv.mv_new] add dke.vrv.mv
tag @e[type=minecraft:item_display,tag=dke.vrv.mv] remove dke.vrv.mv_new
playsound minecraft:block.beacon.activate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 1.2
