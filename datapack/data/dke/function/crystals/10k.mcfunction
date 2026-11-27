# Ultimate v99: particulas forzadas solo a jugadores a <=96 bloques (rendimiento). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
particle dust{color:[1.0,0.878,0.0],scale:2.0} ~ ~1.5 ~ 1 1 1 0.05 2 force @a[distance=..96]
particle end_rod ~ ~1.5 ~ 1 1 1 0.05 1 force @a[distance=..96]
execute on passengers if entity @s[tag=dke.hat.10k] run function dke:compat/yaw_add {d:-200}