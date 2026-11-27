# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
scoreboard players add $r dke.f1 1
execute as @a[distance=..1.6,gamemode=!spectator] run damage @s 10 minecraft:sonic_boom
execute if predicate dke:chance/50 run particle minecraft:sonic_boom ~ ~ ~ 0 0 0 0 1 force @a[distance=..96]
execute unless score $r dke.f1 matches 128.. positioned ^ ^ ^1 run function dke:f1/sonic_ray
