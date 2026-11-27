# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
function dke:fx/cp/portal
particle portal ~ ~1 ~ 0.3 0.5 0.3 0.05 10 force @a[distance=..96]
playsound entity.enderman.teleport block @a[predicate=dke:dragon_lair] ~ ~ ~ 0.7 1
tp ^ ^1 ^2.5
execute at @s run particle portal ~ ~1 ~ 0.3 0.5 0.3 0.05 10 force @a[distance=..96]
execute at @s run playsound entity.enderman.teleport block @a[predicate=dke:dragon_lair] ~ ~ ~ 0.7 1