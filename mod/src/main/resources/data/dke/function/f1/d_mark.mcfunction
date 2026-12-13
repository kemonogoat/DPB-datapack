# DPB mod 1.0.53: sin groundring (la mira nueva de lines aim ya marca al jugador) / ejecutor: dragon / forzar: /dpb attack cp/a9 o cp/a10
# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
execute as @e[type=minecraft:marker,tag=dke.f1dmark] run tp @s @a[tag=dke.f1ds,limit=1]
function dke:f1/dline
# DPB mod 1.0.5: sin particulas de sculk/alma: solo el anillo color warden (ahora si se ve: lleva la posicion del marcador) / DPB mod 1.0.2g: anillo pixelado color sculk en el suelo donde va a salir el ataque (se renueva cada tick) / ejecutor: igual que arriba / forzar: /function dke:force/cp/all_a o all_t
