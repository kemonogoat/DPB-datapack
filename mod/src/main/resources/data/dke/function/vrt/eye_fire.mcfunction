# DPB mod 1.0.69: parte de VIRTUE V/H y FURIOUS VIRTUE (Prime)
# DPB mod 1.0.5: el ojo de atras sale justo al reves del laser (tambien en vertical: la figura va inclinada)
# v89: dispara un ojo de ender (como los de las torres) hacia cada lado del laser, siguiendo su trayectoria. Ejecutor: marcador de la figura (en su posicion y rotacion).
summon minecraft:item_display ~ ~ ~ {Tags:["dke.vrt.eye","dke.vrt.eyen"],Glowing:1b,item:{id:"minecraft:ender_eye",count:1},brightness:{block:15,sky:15},glow_color_override:50287,teleport_duration:1,billboard:"fixed",transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[2f,2f,2f],right_rotation:[0f,0f,0f,1f]}}
tp @e[type=minecraft:item_display,tag=dke.vrt.eyen,limit=1] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:item_display,tag=dke.vrt.eyen] dke.vrt 0
tag @e[type=minecraft:item_display,tag=dke.vrt.eyen] remove dke.vrt.eyen
execute facing ^ ^ ^-1 run summon minecraft:item_display ~ ~ ~ {Tags:["dke.vrt.eye","dke.vrt.eyen"],Glowing:1b,item:{id:"minecraft:ender_eye",count:1},brightness:{block:15,sky:15},glow_color_override:50287,teleport_duration:1,billboard:"fixed",transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[2f,2f,2f],right_rotation:[0f,0f,0f,1f]}}
execute facing ^ ^ ^-1 run tp @e[type=minecraft:item_display,tag=dke.vrt.eyen,limit=1] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:item_display,tag=dke.vrt.eyen] dke.vrt 0
tag @e[type=minecraft:item_display,tag=dke.vrt.eyen] remove dke.vrt.eyen
execute unless entity @s[tag=dke.vrt.fx] unless score $act dke.ds matches 1 run playsound minecraft:entity.drowned.shoot hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.1 1
execute unless entity @s[tag=dke.vrt.fx] if score $act dke.ds matches 1 run playsound minecraft:entity.drowned.shoot hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 1.575 1
