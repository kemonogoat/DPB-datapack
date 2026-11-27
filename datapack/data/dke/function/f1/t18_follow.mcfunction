# Desplaza los 5 puntos lo mismo que se movio el jugador desde el tick anterior (mantienen su separacion) y los pega al suelo
execute as @a[tag=dke.f1ts,limit=1] store result score $px dke.f1 run data get entity @s Pos[0] 1000
execute as @a[tag=dke.f1ts,limit=1] store result score $pz dke.f1 run data get entity @s Pos[2] 1000
scoreboard players operation $dx dke.f1 = $px dke.f1
scoreboard players operation $dx dke.f1 -= $ox dke.f1
scoreboard players operation $dz dke.f1 = $pz dke.f1
scoreboard players operation $dz dke.f1 -= $oz dke.f1
scoreboard players operation $ox dke.f1 = $px dke.f1
scoreboard players operation $oz dke.f1 = $pz dke.f1
execute store result storage dke:f1 dx double 0.001 run scoreboard players get $dx dke.f1
execute store result storage dke:f1 dz double 0.001 run scoreboard players get $dz dke.f1
function dke:f1/t18_shift with storage dke:f1
