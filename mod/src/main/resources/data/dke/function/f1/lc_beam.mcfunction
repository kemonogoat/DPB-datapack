# DPB mod 1.0.17: LASER DE BARRIDO con el mod (magenta, como el DEATHSTRIKE, con impacto pixelado en el suelo): un tick del haz: raycast, cuenta de ticks fuera de la isla ($lcx) y dibujo. Fuera de la isla el mod lo desvanece en 14 ticks / ejecutor: marcador que gira, en el origen del haz y con su rotacion / forzar: /function dke:force/cp/t31 o a23
kill @e[type=minecraft:marker,tag=dke.f1le]
scoreboard players set temp trueEnding_count 0
function dke:f1/lc_ray
scoreboard players reset temp trueEnding_count
execute if entity @e[type=minecraft:marker,tag=dke.f1lh,limit=1] run scoreboard players set $lcx dke.f1 0
execute unless entity @e[type=minecraft:marker,tag=dke.f1lh,limit=1] run scoreboard players add $lcx dke.f1 1
dpbvfx dslineto ~ ~ ~ @n[type=minecraft:marker,tag=dke.f1le] magentalaser 0.6 3
kill @e[type=minecraft:marker,tag=dke.f1le]
