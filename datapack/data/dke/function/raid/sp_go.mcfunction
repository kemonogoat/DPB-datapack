# Ultimate v172: suelta el rayo de aparicion (empieza a bajar desde arriba) con destello / ejecutor: marcador dke.rsb / forzar: automatico (so_hit o sp_wait)
tag @s remove dke.rsw
scoreboard players set @s dke.rpt 0
particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force @a[distance=..160]
particle minecraft:end_rod ~ ~ ~ 0.3 0.3 0.3 0.05 12 force @a[distance=..160]
# DPB mod 1.0: pequena onda pixelada arriba, donde nace el rayo que cae / ejecutor: marcador dke.rsb / forzar: /function dke:force/wave_skip
dpbvfx ring ~ ~ ~ c14cff 2.4 12
