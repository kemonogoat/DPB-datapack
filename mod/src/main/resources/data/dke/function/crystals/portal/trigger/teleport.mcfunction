# DPB mod 1.0.35: particulas vanilla de las torres cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
function dke:fx/cp/portal
dpbvfx shape portal 1 0 B040FF 0,1,0,0.3,0.5,0.3,0.05,10
playsound entity.enderman.teleport block @a[predicate=dke:dragon_lair] ~ ~ ~ 0.7 1
tp ^ ^1 ^2.5
execute at @s run dpbvfx shape portal 1 0 B040FF 0,1,0,0.3,0.5,0.3,0.05,10
execute at @s run playsound entity.enderman.teleport block @a[predicate=dke:dragon_lair] ~ ~ ~ 0.7 1