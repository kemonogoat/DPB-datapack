# Circulo de invocacion: radio 22 alrededor del centro de la isla (entre los circulos de rayos 13 y 30), angulo inicial aleatorio
kill @e[type=minecraft:marker,tag=dke.f1ang]
summon minecraft:marker 0 0 0 {Tags:["dke.f1ang"]}
execute store result score $rn dke.f1 run random value 0..359
execute store result entity @e[type=minecraft:marker,tag=dke.f1ang,limit=1] Rotation[0] float 1 run scoreboard players get $rn dke.f1
