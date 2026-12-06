# Ultimate v216: FURIOUS EYE DASH: magma del rastro: a los 400 ticks vuelve a su bloque; si un jugador lo pisa (sin espera dke.edhc) sale una columna de fuego al cielo (edh/fc_new) / ejecutor: marcador dke.edh.mg / forzar: /function dke:force/furious_eye_dash
scoreboard players remove @s dke.edht 1
execute if score @s dke.edht matches ..0 run return run function dke:edh/mg_rv
execute if predicate dke:chance40 run particle minecraft:smoke ~ ~0.6 ~ 0.2 0 0.2 0.01 1 force @a[distance=..64]
execute positioned ~-0.5 ~0.5 ~-0.5 if entity @a[gamemode=!spectator,dx=0,dy=0,dz=0,scores={dke.edhc=..0}] positioned ~0.5 ~ ~0.5 run function dke:edh/fc_new
