# v28: esfera central -35 % de particulas (22 -> 14 por tick).
# ENDER FISSION: esfera de energia BLANCA con rayos que salen en todas direcciones (ref. de la imagen), crece durante los 5 s de carga. Ejecutor: dragon, en su posicion (centro del cubo)
particle minecraft:end_rod ~ ~ ~ 0.3 0.3 0.3 0.03 4 force
execute if score 10tick trueEnding_clock matches 1 run particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force
execute if score $fx dke.fi matches 1..20 run particle minecraft:dust{color:[1.0,1.0,1.0],scale:4} ~ ~ ~ 0.6 0.6 0.6 0 6 force
execute if score $fx dke.fi matches 1..20 run particle minecraft:dust{color:[1.0,1.0,1.0],scale:3} ~ ~ ~ 0.3 0.3 0.3 0 4 force
execute if score $fx dke.fi matches 21..40 run particle minecraft:dust{color:[1.0,1.0,1.0],scale:4} ~ ~ ~ 1.0 1.0 1.0 0 6 force
execute if score $fx dke.fi matches 21..40 run particle minecraft:dust{color:[1.0,1.0,1.0],scale:3} ~ ~ ~ 0.5 0.5 0.5 0 4 force
execute if score $fx dke.fi matches 41..60 run particle minecraft:dust{color:[1.0,1.0,1.0],scale:4} ~ ~ ~ 1.5 1.5 1.5 0 6 force
execute if score $fx dke.fi matches 41..60 run particle minecraft:dust{color:[1.0,1.0,1.0],scale:3} ~ ~ ~ 0.75 0.75 0.75 0 4 force
execute if score $fx dke.fi matches 61..80 run particle minecraft:dust{color:[1.0,1.0,1.0],scale:4} ~ ~ ~ 2.0 2.0 2.0 0 6 force
execute if score $fx dke.fi matches 61..80 run particle minecraft:dust{color:[1.0,1.0,1.0],scale:3} ~ ~ ~ 1.0 1.0 1.0 0 4 force
execute if score $fx dke.fi matches 81..99 run particle minecraft:dust{color:[1.0,1.0,1.0],scale:4} ~ ~ ~ 2.5 2.5 2.5 0 6 force
execute if score $fx dke.fi matches 81..99 run particle minecraft:dust{color:[1.0,1.0,1.0],scale:3} ~ ~ ~ 1.25 1.25 1.25 0 4 force
execute if score $fx dke.fi matches 60..99 if score 2tick trueEnding_clock matches 1 run particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force
summon minecraft:marker ~ ~ ~ {Tags:["dke.fx.m"]}
execute as @e[type=minecraft:marker,tag=dke.fx.m,limit=1] at @s run function dke:fx/fission_beams
kill @e[type=minecraft:marker,tag=dke.fx.m]
