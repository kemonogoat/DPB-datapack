# DPB mod 1.0.35: particulas vanilla de las torres cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
execute if predicate dke:chance/50 run dpbvfx shape flame 1 0 FF8A2A 0,1.5,0,1.25,1,1.25,0.05,2
execute if predicate dke:chance/20 run dpbvfx shape flame 1.4 0 FF5A00 0,1.5,0,0.5,1,0.5,0.01,1
damage @a[distance=..3.5,limit=1,sort=nearest] 3.0 minecraft:in_fire by @s
execute on passengers if entity @s[tag=dke.hat.fiery] run function dke:compat/yaw_add {d:300}