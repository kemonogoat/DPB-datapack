# DPB mod 1.0.35: elige (hasta 2) las proximas torres que se regeneran (dke.f1next en su marcador dke.f1pos): esas llevan la capa de
# regeneracion de TowerFx hasta que f1/p2 las regenera / ejecutor: dragon (f1/passives, cada 20 ticks) / forzar: romper un cristal en Chaos Prison
execute as @e[type=minecraft:marker,tag=dke.f1next] at @s if entity @e[type=minecraft:end_crystal,distance=..1.5,limit=1] run tag @s remove dke.f1next
execute store result score $nx dke.f1 if entity @e[type=minecraft:marker,tag=dke.f1next]
execute if score $nx dke.f1 matches 2.. run return 0
tag @e[type=minecraft:marker,tag=dke.f1cand] remove dke.f1cand
execute as @e[type=minecraft:marker,tag=dke.f1pos,tag=!dke.f1next] at @s unless entity @e[type=minecraft:end_crystal,distance=..1.5,limit=1] run tag @s add dke.f1cand
tag @e[type=minecraft:marker,tag=dke.f1cand,sort=random,limit=1] add dke.f1next
execute if score $nx dke.f1 matches 0 run tag @e[type=minecraft:marker,tag=dke.f1cand,tag=!dke.f1next,sort=random,limit=1] add dke.f1next
tag @e[type=minecraft:marker,tag=dke.f1cand] remove dke.f1cand
