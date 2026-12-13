# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
# Linea de particulas de warden desde la posicion actual hacia @s (marcador): 1 particula cada 3 bloques
particle minecraft:sculk_soul ~ ~ ~ 0 0 0 0 1 force @a[distance=..96]
scoreboard players add $l dke.f1 1
execute if score $l dke.f1 matches ..40 if entity @s[distance=3..] positioned ^ ^ ^3 run function dke:f1/line_step
