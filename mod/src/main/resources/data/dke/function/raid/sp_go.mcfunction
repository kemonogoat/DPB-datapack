# Ultimate v172: suelta el rayo de aparicion (empieza a bajar desde arriba) con destello / ejecutor: marcador dke.rsb / forzar: automatico (so_hit o sp_wait)
tag @s remove dke.rsw
scoreboard players set @s dke.rpt 0
# DPB mod 1.0: pequena onda pixelada arriba, donde nace el rayo que cae / ejecutor: marcador dke.rsb / forzar: /function dke:force/wave_skip
dpbvfx ring ~ ~ ~ c14cff 2.4 12
# DPB mod 1.0.12: el rayo que cae (columna de luz, espiral y chispas) lo dibuja el mod: 24 bloques en 4 ticks, como sp_tick / ejecutor: marcador dke.rsb / forzar: /function dke:force/wave_skip
dpbvfx raid fall ~ ~ ~ ~ ~-24 ~ c14cff
