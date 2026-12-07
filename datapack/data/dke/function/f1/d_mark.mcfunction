# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
execute as @e[type=minecraft:marker,tag=dke.f1dmark] run tp @s @a[tag=dke.f1ds,limit=1]
execute at @e[type=minecraft:marker,tag=dke.f1dmark] run particle minecraft:sculk_soul ~ ~0.5 ~ 0.4 0.7 0.4 0.02 2 force @a[distance=..96]
execute at @e[type=minecraft:marker,tag=dke.f1dmark] run particle minecraft:sculk_charge_pop ~ ~0.5 ~ 0.4 0.7 0.4 0.02 2 force @a[distance=..96]
function dke:f1/dline
# DPB mod 1.0.2g: anillo pixelado color sculk en el suelo donde va a salir el ataque (se renueva cada tick) / ejecutor: igual que arriba / forzar: /function dke:force/cp/all_a o all_t
dpbvfx groundring @e[type=minecraft:marker,tag=dke.f1dmark] 0e5c5a 1.8 3
