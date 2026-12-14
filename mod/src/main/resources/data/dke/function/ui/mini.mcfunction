# DPB mod 1.0.69: parte de UGLY IMPACT (Prime)
# Ultimate v126: una espada diminuta mirando hacia donde sale disparada (dke.ui = ticks de vida). Ejecutor: centro del cruce con la rotacion de salida (ui/minis). Forzar: /function dke:force/ugly_impact
summon minecraft:item_display ~ ~ ~ {Tags:["dke.ui.mini","dke.ui.mnew"],item:{id:"minecraft:netherite_sword",count:1,components:{"minecraft:custom_model_data":4210060}},item_display:"fixed",brightness:{sky:15,block:15},view_range:1.5f,teleport_duration:1,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.9f,0.9f,0.9f],right_rotation:[0f,0f,0f,1f]}}
tp @e[type=minecraft:item_display,tag=dke.ui.mnew] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:item_display,tag=dke.ui.mnew] dke.ui 0
tag @e[type=minecraft:item_display,tag=dke.ui.mnew] remove dke.ui.mnew
