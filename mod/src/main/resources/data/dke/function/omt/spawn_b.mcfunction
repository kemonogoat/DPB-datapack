# DPB mod 1.0.69: parte de OMNI-TRIDENT / CORONA SHOTGUN (Prime)
# Tridente como item_display (2D, igual que los ojos de ender de las torres: fixed, brillante, con contorno de color). item_display:"none" lo mostraria en 3D
summon minecraft:item_display ~ ~ ~ {Tags:["dke.omt","dke.omt.b","dke.omt.h","dke.omt.new"],item:{id:"minecraft:prismarine_shard",count:1,components:{"minecraft:custom_model_data":4210072}},item_display:"fixed",brightness:{block:15,sky:15},teleport_duration:1,billboard:"fixed",transformation:{translation:[0f,0f,-1.4f],left_rotation:[0.2706f,-0.65328f,-0.2706f,0.65328f],scale:[2.24f,2.24f,2.24f],right_rotation:[0f,0f,0f,1f]}}
scoreboard players set @e[tag=dke.omt.new] dke.omt 0
tag @e[tag=dke.omt.new] remove dke.omt.new
