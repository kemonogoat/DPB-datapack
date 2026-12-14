# DPB mod 1.0.69: parte de TOWERTRIDENT (Prime)
# ejecutor: global, posicionado sobre la cima del pilar. Marcador-fuente (extremo del cable en la torre) y el tridente, que sale ya apuntando al jugador elegido.
summon minecraft:marker ~ ~2 ~ {Tags:["dke.tt","dke.tt.s","dke.tt.new"]}
scoreboard players operation @e[type=minecraft:marker,tag=dke.tt.new] dke.tt = $id dke.tt
tag @e[type=minecraft:marker,tag=dke.tt.new] remove dke.tt.new
summon minecraft:item_display ~ ~2 ~ {Tags:["dke.tt","dke.tt.t","dke.tt.f","dke.tt.new"],item:{id:"minecraft:trident",count:1,components:{"minecraft:custom_model_data":4210041}},item_display:"fixed",brightness:{block:15,sky:15},teleport_duration:1,billboard:"fixed",transformation:{translation:[0f,0f,-1.4f],left_rotation:[0.2706f,-0.65328f,-0.2706f,0.65328f],scale:[2.24f,2.24f,2.24f],right_rotation:[0f,0f,0f,1f]}}
scoreboard players operation @e[type=minecraft:item_display,tag=dke.tt.new] dke.tt = $id dke.tt
# v198: el tridente aparece 5 bloques horizontales alejado del cristal, hacia el jugador (para no chocar con los barrotes ni con la torre); el marcador del cable se queda en el cristal
execute as @e[type=minecraft:item_display,tag=dke.tt.new] at @s facing entity @a[tag=dke.tt.pt,limit=1] feet rotated ~ 0 run tp @s ^ ^2 ^5
execute as @e[type=minecraft:item_display,tag=dke.tt.new] at @s run tp @s ~ ~ ~ facing entity @a[tag=dke.tt.pt,limit=1] feet
tag @e[type=minecraft:item_display,tag=dke.tt.new] remove dke.tt.new
playsound minecraft:item.trident.throw hostile @a[predicate=dke:dragon_lair] ~ ~2 ~ 5.6 0.8
particle minecraft:flash ~ ~2 ~ 0 0 0 0 1 force @a[distance=..160]
particle minecraft:electric_spark ~ ~2 ~ 1 1 1 0.3 30 force @a[distance=..160]
