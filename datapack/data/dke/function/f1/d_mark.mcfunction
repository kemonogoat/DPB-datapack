# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
execute as @e[type=minecraft:marker,tag=dke.f1dmark] run tp @s @a[tag=dke.f1ds,limit=1]
function dke:f1/dline
# DPB mod 1.0.5: sin particulas de sculk/alma: solo el anillo color warden (ahora si se ve: lleva la posicion del marcador) / DPB mod 1.0.2g: anillo pixelado color sculk en el suelo donde va a salir el ataque (se renueva cada tick) / ejecutor: igual que arriba / forzar: /function dke:force/cp/all_a o all_t
dpbvfx groundring @e[type=minecraft:marker,tag=dke.f1dmark] 1fc8c0 1.8 3
