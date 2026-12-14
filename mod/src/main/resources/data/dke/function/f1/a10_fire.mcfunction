# DPB mod 1.0.69: parte de SONIC BOOM x5 (Chaos Prison)
# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
function dke:fx/cp/sonic
execute as @e[type=minecraft:marker,tag=dke.f1drm] positioned ~ ~2 ~ facing entity @s feet run function dke:f1/sonic_start
kill @e[type=minecraft:marker,tag=dke.f1drm]
tag @a remove dke.f1ds
