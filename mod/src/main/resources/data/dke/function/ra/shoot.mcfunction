# DPB mod 1.0.69: parte de RAIN AMETHYST (Prime)
# Ultimate v93 RAIN AMETHYST (Prime, id 29): crea el proyectil de este centro en el dragon, con el mismo id. Ejecutor: marker del centro. Forzar: /function dke:force/rain_amethyst
execute at @e[type=minecraft:ender_dragon,tag=dke.ra.mark,limit=1] run summon minecraft:block_display ~ ~ ~ {Tags:["dke.ra.p","dke.ra.pn"],block_state:{Name:"minecraft:amethyst_cluster",Properties:{facing:"down"}},teleport_duration:20,brightness:{sky:15,block:15},Glowing:1b,glow_color_override:12481791,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-1f,-1f,-1f],scale:[2f,2f,2f]}}
scoreboard players operation @e[type=minecraft:block_display,tag=dke.ra.pn] dke.rai = @s dke.rai
tag @e[type=minecraft:block_display,tag=dke.ra.pn] remove dke.ra.pn
# Ultimate v120: marcador de la estela. Forzar: /function dke:force/rain_amethyst
execute at @e[type=minecraft:ender_dragon,tag=dke.ra.mark,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["dke.ra.tr","dke.ra.trn"]}
scoreboard players operation @e[type=minecraft:marker,tag=dke.ra.trn] dke.rai = @s dke.rai
tag @e[type=minecraft:marker,tag=dke.ra.trn] remove dke.ra.trn
