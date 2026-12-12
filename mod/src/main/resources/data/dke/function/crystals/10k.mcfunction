# DPB mod 1.0.35: particulas vanilla de las torres cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v99: particulas forzadas solo a jugadores a <=96 bloques (rendimiento). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
dpbvfx shape glow 2.0 0 [1.0,0.878,0.0] 0,1.5,0,1,1,1,0.05,2
dpbvfx shape spark 1 0 FFFFFF 0,1.5,0,1,1,1,0.05,1
execute on passengers if entity @s[tag=dke.hat.10k] run function dke:compat/yaw_add {d:-200}