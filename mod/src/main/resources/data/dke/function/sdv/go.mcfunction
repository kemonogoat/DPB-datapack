# DPB mod 1.0.69: parte de SUPER DIVE (Prime)
# ejecutor/posicion: suelo del impacto, rotacion hacia el jugador. Igual que vrt/launch_go pero con tag dke.sdv.mv (sin rastro de fuego)
scoreboard players set $lf dke.sq 1
summon minecraft:item_display ~ ~ ~ {Tags:["dke.sdv.mv_new"],item:{id:"minecraft:amethyst_shard",count:1,components:{"minecraft:custom_model_data":4210022}},billboard:"vertical",brightness:{block:15,sky:15},transformation:{translation:[0f,48.5f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,145f,1f],right_rotation:[0f,0f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=dke.sdv.mv_new] run tp @s ~ ~ ~ facing ^ ^ ^1
scoreboard players set @e[type=minecraft:item_display,tag=dke.sdv.mv_new] dke.hzang 0
tag @e[type=minecraft:item_display,tag=dke.sdv.mv_new] add dke.sdv.mv
tag @e[type=minecraft:item_display,tag=dke.sdv.mv] remove dke.sdv.mv_new
playsound minecraft:block.beacon.activate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 1.2
# Ultimate v108: salida del beacon: destello, chispas y fx.dive.beam (junto a beacon.activate). Ejecutor: suelo del impacto. Forzar: /function dke:force/super_dive
particle minecraft:flash ~ ~1 ~ 0 0 0 0 1 force @a[distance=..128]
particle minecraft:electric_spark ~ ~1 ~ 0.8 1 0.8 0.5 20 force @a[distance=..128]
particle minecraft:end_rod ~ ~1 ~ 0.3 0.5 0.3 0.2 10 force @a[distance=..128]
playsound dke:fx.dive.beam hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 1
# Ultimate v118: rayo de gateway al lanzar cada beacon. Forzar: /function dke:force/triple_dive (o super_dive)
function dke:dvx/gw_start
