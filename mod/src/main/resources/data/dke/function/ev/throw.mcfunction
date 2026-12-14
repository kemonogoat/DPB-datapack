# DPB mod 1.0.69: parte de EVOLVED VORTEX (Prime)
# ejecutor: dragon. Lanza el tridente (glow negro) hacia un jugador al azar (a sus pies).
scoreboard players add $cyc dke.ev 1
tag @a remove dke.ev.pt
tag @r[predicate=dke:dragon_lair,gamemode=!spectator] add dke.ev.pt
execute unless entity @a[tag=dke.ev.pt,limit=1] run return 0
playsound minecraft:item.trident.throw hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 0.7
summon minecraft:item_display ~ ~-1 ~ {Tags:["dke.ev","dke.ev.t","dke.ev.f","dke.ev.new"],Glowing:1b,glow_color_override:1,item:{id:"minecraft:trident",count:1,components:{"minecraft:custom_model_data":4210041}},item_display:"fixed",brightness:{block:15,sky:15},teleport_duration:1,billboard:"fixed",transformation:{translation:[0f,0f,-1.4f],left_rotation:[0.2706f,-0.65328f,-0.2706f,0.65328f],scale:[2.24f,2.24f,2.24f],right_rotation:[0f,0f,0f,1f]}}
scoreboard players set @e[type=minecraft:item_display,tag=dke.ev.new] dke.evf 0
execute as @e[type=minecraft:item_display,tag=dke.ev.new] at @s run tp @s ~ ~ ~ facing entity @a[tag=dke.ev.pt,limit=1] feet
tag @e[type=minecraft:item_display,tag=dke.ev.new] remove dke.ev.new
tag @a remove dke.ev.pt
