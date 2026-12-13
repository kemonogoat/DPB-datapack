# DPB mod 1.0.51: sin puff sonic (no se veia): el rayo entero lo dibuja lines sboom en sonic_start/ray_go; aqui solo el dano / ejecutor: el que dispara, avanzando / forzar: /dpb attack cp/a9
# DPB mod 1.0.35: particulas vanilla de las torres cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
scoreboard players add $r dke.f1 1
execute as @a[distance=..1.6,gamemode=!spectator] run damage @s 10 minecraft:sonic_boom
execute unless score $r dke.f1 matches 128.. positioned ^ ^ ^1 run function dke:f1/sonic_ray
