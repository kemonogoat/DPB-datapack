# ejecutor: marcador de la onda negra (en su posicion). Igual que trueEnding root2 del dive, particulas negras en vez de rosas/chispas.
scoreboard players add @s dke.evt 1
execute at @s positioned over motion_blocking_no_leaves unless block ~ ~-1 ~ #minecraft:air positioned ~ ~.2 ~ run tp @s ~ ~ ~
execute at @s if predicate true_ending:chance/33_percent if predicate dke:chance/50 run particle dust{color:[0.0,0.0,0.0],scale:1.2} ^ ^ ^ .5 .05 .5 0 1 force @a[distance=..48]
execute at @s if predicate true_ending:chance/33_percent run particle smoke ^ ^ ^ .5 .05 .5 0 1 force @a[distance=..128]
execute if score @s dke.evt matches 1..20 at @s run tp @s ^ ^ ^1
execute if score @s dke.evt matches 20.. at @s run particle poof
execute if score @s dke.evt matches 20.. run kill @s
