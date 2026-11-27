# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
function dke:fx/cp/blind
execute facing entity @a[tag=dke.f1t,limit=1] feet positioned ^ ^ ^5 run summon minecraft:marker ~ ~ ~ {Tags:["trueEnding_ultrafireball","dke.f1new","dke.f1blind"]}
execute as @e[type=minecraft:marker,tag=dke.f1new] at @s facing entity @a[tag=dke.f1t,limit=1] feet run tp @s ~ ~ ~ ~ ~
tag @e[type=minecraft:marker,tag=dke.f1new] remove dke.f1new
