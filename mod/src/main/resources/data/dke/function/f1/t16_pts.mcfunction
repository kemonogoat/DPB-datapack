# DPB mod 1.0.69: parte de SONIC FAN (torres)
# DPB mod 1.0.35: particulas vanilla de las torres cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
# Puntos de impacto de los otros 6 sonic booms (vertical), alrededor del marcador del jugador. Ejecutor: cristal
execute at @e[type=minecraft:marker,tag=dke.f1mark,limit=1] run dpbvfx shape soul 0.8 0 2EE6FF 0,-8.5,0 0,-5,0 0,-2.5,0 0,2.5,0 0,5,0 0,8.5,0
execute at @e[type=minecraft:marker,tag=dke.f1mark,limit=1] run dpbvfx shape glow 0.6 0 2EE6FF 0,-8.5,0 0,-5,0 0,-2.5,0 0,2.5,0 0,5,0 0,8.5,0
