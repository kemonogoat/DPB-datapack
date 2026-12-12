# Ultimate v89: flecha de ballesta con Power 2 (damage 3.5 = 2 base + 1.5 de Power II; a 3 b/tick hace 11 como un arco Power II cargado) en vez del cohete. Ejecutor: pillager de t20; posicion = boca de la ballesta; rotacion = direccion. Forzar: /function dke:force/cp/t20
summon minecraft:arrow ~ ~ ~ {Tags:["dke.f1ar","dke.f1arn"],damage:3.5d,pickup:0b,crit:0b}
# primero la rotacion (tp) y despues la velocidad: tp anula la velocidad vertical
tp @e[type=minecraft:arrow,tag=dke.f1arn,limit=1] ~ ~ ~ ~ ~
execute anchored feet positioned 0.0 0.0 0.0 run summon minecraft:marker ^ ^ ^3.0 {Tags:["dke.f1fwv"]}
data modify entity @e[type=minecraft:arrow,tag=dke.f1arn,limit=1] Motion set from entity @e[type=minecraft:marker,tag=dke.f1fwv,limit=1] Pos
data modify entity @e[type=minecraft:arrow,tag=dke.f1arn,limit=1] Owner set from entity @s UUID
kill @e[type=minecraft:marker,tag=dke.f1fwv]
tag @e[type=minecraft:arrow,tag=dke.f1arn] remove dke.f1arn
