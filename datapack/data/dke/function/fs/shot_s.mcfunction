# Ultimate v119: un paso de la estela del disparo. Ejecutor: punto. Forzar: /function dke:force/furious_shot
scoreboard players add $sn dke.fs 1
$particle minecraft:$(p) ~ ~ ~ 0.05 0.05 0.05 0.01 1 force @a[distance=..160]
$particle minecraft:dust{color:$(c),scale:1.3} ~ ~ ~ 0.05 0.05 0.05 0 1 force @a[distance=..160]
$execute unless block ~ ~ ~ #true_ending:air run return run function dke:fs/hit_fx {c:"$(c)",p:"$(p)"}
$execute positioned ~ ~-1 ~ if entity @a[gamemode=!spectator,distance=..1.2] positioned ~ ~1 ~ run return run function dke:fs/hit_fx {c:"$(c)",p:"$(p)"}
execute if score $sn dke.fs matches ..60 positioned ^ ^ ^1 run function dke:fs/shot_s with storage dke:fs fx
