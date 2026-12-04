# Ultimate v172: suelta el rayo de aparicion (empieza a bajar desde arriba) con destello / ejecutor: marcador dke.rsb / forzar: automatico (so_hit o sp_wait)
tag @s remove dke.rsw
scoreboard players set @s dke.rpt 0
particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force @a[distance=..160]
particle minecraft:end_rod ~ ~ ~ 0.3 0.3 0.3 0.05 12 force @a[distance=..160]
