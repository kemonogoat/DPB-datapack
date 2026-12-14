# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# DPB mod 1.0.34: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v216: FURIOUS EYE DASH: magma del rastro: a los 400 ticks vuelve a su bloque; si un jugador lo pisa (sin espera dke.edhc) sale una columna de fuego al cielo (edh/fc_new) / ejecutor: marcador dke.edh.mg / forzar: /function dke:force/furious_eye_dash
scoreboard players remove @s dke.edht 1
execute if score @s dke.edht matches ..0 run return run function dke:edh/mg_rv
execute if predicate dke:chance40 run dpbvfx puff smoke ~ ~0.6 ~ 0.2 0 0.2 0.01 1 0.6 3A3A3A
execute positioned ~-0.5 ~0.5 ~-0.5 if entity @a[gamemode=!spectator,dx=0,dy=0,dz=0,scores={dke.edhc=..0}] positioned ~0.5 ~ ~0.5 run function dke:edh/fc_new
