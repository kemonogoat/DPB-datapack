# Ultimate v198: a24 MACRO ($(L) = velocidad): el huevo es una bola de nieve con aspecto de huevo de creeper; el marcador dke.cpnem la sigue para saber donde cae / ejecutor: dragon / forzar: /function dke:force/cp/a24
execute positioned ~ ~-3 ~ facing entity @a[tag=dke.cpnt,limit=1] feet positioned ^ ^ ^8 run summon minecraft:snowball ~ ~ ~ {Tags:["dke.cpn","dke.cpneg","dke.cpnn"],Item:{id:"minecraft:creeper_spawn_egg",count:1}}
$execute positioned ~ ~-3 ~ facing entity @a[tag=dke.cpnt,limit=1] feet rotated ~ -10 positioned 0.0 0.0 0.0 run summon minecraft:marker ^ ^ ^$(L) {Tags:["dke.cpnv"]}
data modify entity @e[type=minecraft:snowball,tag=dke.cpnn,limit=1] Motion set from entity @e[type=minecraft:marker,tag=dke.cpnv,limit=1] Pos
kill @e[type=minecraft:marker,tag=dke.cpnv]
kill @e[type=minecraft:marker,tag=dke.cpnem]
execute at @e[type=minecraft:snowball,tag=dke.cpnn,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["dke.cpn","dke.cpnem"]}
tag @e[type=minecraft:snowball,tag=dke.cpnn] remove dke.cpnn
