# DPB mod 1.0.17: LASER DE BARRIDO con el mod (magenta, como el DEATHSTRIKE, con impacto pixelado en el suelo): raycast sin particulas: solo dano (24) y final del haz; si lleva mas de 3 ticks fuera de la isla ($lcx) ya no hace dano / ejecutor: marcador dke.f1lr o dke.cpnlr, posicion = punto del rayo / forzar: /function dke:force/cp/t31 o a23
scoreboard players add temp trueEnding_count 1
execute if score $lcx dke.f1 matches ..3 positioned ~ ~-1 ~ as @e[distance=..1.5,type=!#true_ending:misc,type=!ender_dragon] at @s run function dke:ds/hit_e
execute if block ~ ~ ~ #true_ending:stops_laser run return run function dke:f1/lc_stop
execute unless block ~ ~ ~ #true_ending:air run return run function dke:f1/lc_stop
execute if score temp trueEnding_count matches 230.. run return run summon minecraft:marker ~ ~ ~ {Tags:["dke.f1le"]}
execute positioned ^ ^ ^1 run function dke:f1/lc_ray
