# DPB mod 1.0.69: parte de TOWER BEACONS (Chaos Prison)
# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
# Rafaga: fila de 6 huecos (separacion 12 bloques) perpendicular a la linea dragon->jugador mas lejano. Rosados fijos en los extremos; 3 morados oscuros en los 4 huecos interiores dejando 1 libre al azar (el hueco para esquivar; 24 bloques entre centros)
function dke:fx/cp/beacon
kill @e[type=minecraft:marker,tag=dke.f1ref]
tag @a remove dke.f1bt
tag @a[gamemode=!spectator,predicate=dke:dragon_lair,sort=furthest,limit=1] add dke.f1bt
execute positioned over motion_blocking run summon minecraft:marker ~ ~ ~ {Tags:["dke.f1ref"]}
execute as @e[type=minecraft:marker,tag=dke.f1ref] at @s run tp @s ~ ~ ~ facing entity @a[tag=dke.f1bt,limit=1] feet
data modify entity @e[type=minecraft:marker,tag=dke.f1ref,limit=1] Rotation[1] set value 0f
execute store result score $gap dke.f1 run random value 1..4
execute as @e[type=minecraft:marker,tag=dke.f1ref] at @s positioned ^-30 ^ ^ run function dke:f1/bm_p
execute as @e[type=minecraft:marker,tag=dke.f1ref] at @s positioned ^30 ^ ^ run function dke:f1/bm_p
execute unless score $gap dke.f1 matches 1 as @e[type=minecraft:marker,tag=dke.f1ref] at @s positioned ^-18 ^ ^ run function dke:f1/bm_d
execute unless score $gap dke.f1 matches 2 as @e[type=minecraft:marker,tag=dke.f1ref] at @s positioned ^-6 ^ ^ run function dke:f1/bm_d
execute unless score $gap dke.f1 matches 3 as @e[type=minecraft:marker,tag=dke.f1ref] at @s positioned ^6 ^ ^ run function dke:f1/bm_d
execute unless score $gap dke.f1 matches 4 as @e[type=minecraft:marker,tag=dke.f1ref] at @s positioned ^18 ^ ^ run function dke:f1/bm_d
playsound minecraft:block.beacon.power_select hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 0.7
kill @e[type=minecraft:marker,tag=dke.f1ref]
tag @a remove dke.f1bt
