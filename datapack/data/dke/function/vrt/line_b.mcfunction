# Linea de particulas crit del laser hacia atras desde el centro de la figura (80 pasos de 1 bloque). Ejecutor: marcador de la figura, en su posicion y rotacion. Se lanza cada 4 ticks (v81: dust rosa #EF8EFC).
scoreboard players add $l dke.vrt 1
# v89: particulas del rayo de BLAST (lzr/ray): dust rosa, electric_spark, dragon_breath 2 por ciento y haz de end_rod 50 por ciento
execute unless entity @s[tag=dke.vrt.fx] run particle dust{color:[1.000,0.075,0.973],scale:1} ~ ~ ~ .3 .3 .3 0 2 force @a[distance=..64]
execute unless entity @s[tag=dke.vrt.fx] run particle electric_spark ~ ~ ~ .3 .3 .3 0 1 force @a[distance=..128]
execute if entity @s[tag=dke.vrt.fx] if predicate true_ending:chance/20_percent run particle electric_spark ~ ~ ~ .3 .3 .3 0 1 force @a[distance=..128]
execute unless entity @s[tag=dke.vrt.fx] if predicate true_ending:chance/2_percent run particle dragon_breath ~ ~ ~ .3 .3 .3 .1 1 force @a[distance=..128]
execute unless entity @s[tag=dke.vrt.fx] if predicate true_ending:chance/50_percent run particle end_rod ^ ^ ^ ^ ^ ^-10000000000000000000000 0.0000000000000000000009 0 force @a[distance=..256]
execute if entity @s[tag=dke.vrt.fx] if predicate true_ending:chance/12_percent run particle end_rod ^ ^ ^ ^ ^ ^-10000000000000000000000 0.0000000000000000000009 0 force @a[distance=..256]
execute if score $l dke.vrt matches ..80 positioned ^ ^ ^-1 run function dke:vrt/line_b
