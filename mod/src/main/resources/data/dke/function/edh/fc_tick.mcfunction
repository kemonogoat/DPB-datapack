# Ultimate v216: FURIOUS EYE DASH: columna de fuego de 24 bloques: llamas y humo subiendo; quien este dentro recibe el dano del disparo de fuego (edh/fc_hit) / ejecutor: marcador dke.edh.fc / forzar: /function dke:force/furious_eye_dash
scoreboard players remove @s dke.edht 1
particle minecraft:flame ~ ~1 ~ 0 1 0 1.2 0 force @a[distance=..128]
particle minecraft:flame ~ ~6 ~ 0.25 6 0.25 0.05 50 force @a[distance=..128]
particle minecraft:flame ~ ~18 ~ 0.25 6 0.25 0.05 30 force @a[distance=..128]
particle minecraft:dust{color:[1.0,0.45,0.05],scale:1.8} ~ ~10 ~ 0.3 10 0.3 0 40 force @a[distance=..128]
particle minecraft:large_smoke ~ ~24 ~ 0.5 0.5 0.5 0.03 4 force @a[distance=..128]
execute positioned ~-0.8 ~ ~-0.8 as @a[gamemode=!spectator,dx=0.6,dy=24,dz=0.6,scores={dke.edhc=..0}] at @s run function dke:edh/fc_hit
execute if score @s dke.edht matches ..0 run kill @s
