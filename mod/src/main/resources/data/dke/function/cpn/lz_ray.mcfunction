# DPB mod 1.0.51: rayo de a23 (copia de f1/lc_ray que para en cpn/lz_stop) / ejecutor: marcador dke.cpnlr, avanzando / forzar: /dpb attack cp/a23
scoreboard players add temp trueEnding_count 1
execute if score $lcx dke.f1 matches ..3 positioned ~ ~-1 ~ as @e[distance=..1.5,type=!#true_ending:misc,type=!ender_dragon] at @s run function dke:ds/hit_e
execute if block ~ ~ ~ #true_ending:stops_laser run return run function dke:cpn/lz_stop
execute unless block ~ ~ ~ #true_ending:air run return run function dke:cpn/lz_stop
execute if score temp trueEnding_count matches 230.. run return run summon minecraft:marker ~ ~ ~ {Tags:["dke.f1le"]}
execute positioned ^ ^ ^1 run function dke:cpn/lz_ray
