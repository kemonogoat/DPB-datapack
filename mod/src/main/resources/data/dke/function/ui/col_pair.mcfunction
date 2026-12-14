# DPB mod 1.0.69: parte de UGLY IMPACT (Prime)
# Ultimate v127: X 50% mas grande (espadas 6,75, cruce a 3,9 de alto). Forzar: /function dke:force/ugly_impact
# UGLY IMPACT: espadas CRUZADAS (X) en el instante del choque, sin movimiento intermedio. Ejecutor: marcador central con rotacion del eje
summon minecraft:item_display ^1.8 ^3.9 ^ {Tags:["dke.ui.sw","dke.ui.new"],item:{id:"minecraft:netherite_sword",count:1,components:{"minecraft:custom_model_data":4210060}},item_display:"fixed",brightness:{sky:15,block:15},view_range:2.0f,teleport_duration:0,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0.7071f,0.7071f],scale:[6.75f,6.75f,6.75f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:item_display ^-1.8 ^3.9 ^ {Tags:["dke.ui.sw","dke.ui.new"],item:{id:"minecraft:netherite_sword",count:1,components:{"minecraft:custom_model_data":4210060}},item_display:"fixed",brightness:{sky:15,block:15},view_range:2.0f,teleport_duration:0,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[6.75f,6.75f,6.75f],right_rotation:[0f,0f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=dke.ui.new] store result entity @s Rotation[0] float 1 run scoreboard players get $yaw dke.ui
tag @e[type=minecraft:item_display,tag=dke.ui.new] remove dke.ui.new
