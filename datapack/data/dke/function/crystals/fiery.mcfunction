# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
execute if predicate dke:chance/50 run particle flame ~ ~1.5 ~ 1.25 1 1.25 0.05 2 force @a[distance=..96]
execute if predicate dke:chance/20 run particle lava ~ ~1.5 ~ 0.5 1 0.5 0.01 1 normal
damage @a[distance=..3.5,limit=1,sort=nearest] 3.0 minecraft:in_fire by @s
execute on passengers if entity @s[tag=dke.hat.fiery] run function dke:compat/yaw_add {d:300}