# Beacon rosado (color del circulo 1, cmd 4210019). Ejecutor: marcador de referencia en la posicion del hueco [v33: blanco, cmd 4210022 sobre amethyst_shard; requiere DKE_rayos_blancos_resourcepack]
summon minecraft:item_display ~ ~ ~ {Tags:["dke.f1bm","dke.f1bnew","dke.f1bm_p"],item:{id:"minecraft:amethyst_shard",count:1,components:{"minecraft:custom_model_data":4210022}},billboard:"vertical",brightness:{block:15,sky:15},transformation:{translation:[0f,48.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,145f,1f],right_rotation:[0f,0f,0f,1f]}}
data modify entity @e[type=minecraft:item_display,tag=dke.f1bnew,limit=1] Rotation set from entity @s Rotation
scoreboard players set @e[type=minecraft:item_display,tag=dke.f1bnew] dke.hzang 0
tag @e[type=minecraft:item_display,tag=dke.f1bnew] remove dke.f1bnew
