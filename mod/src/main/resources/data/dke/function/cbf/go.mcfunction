# Ultimate v220: Chimera va al punto dke.cbf.pt con altura suelo ($gy) + $off (decimas) a la velocidad storage dke:cbf p.s; el marcador baja/sube a esa altura para medir la llegada / ejecutor: global / forzar: /function dke:force/chimera_fire
scoreboard players operation $py dke.cbf = $gy dke.cbf
scoreboard players operation $py dke.cbf += $off dke.cbf
execute store result storage dke:cbf p.y double 0.1 run scoreboard players get $py dke.cbf
execute as @e[type=minecraft:marker,tag=dke.cbf.pt,limit=1] store result entity @s Pos[1] double 0.1 run scoreboard players get $py dke.cbf
data modify storage dke:cbf p.x set from entity @e[type=minecraft:marker,tag=dke.cbf.pt,limit=1] Pos[0]
data modify storage dke:cbf p.z set from entity @e[type=minecraft:marker,tag=dke.cbf.pt,limit=1] Pos[2]
function dke:cbf/go_m with storage dke:cbf p
