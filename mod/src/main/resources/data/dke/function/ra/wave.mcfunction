# DPB mod 1.0.69: parte de RAIN AMETHYST (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FF3DCF, blanco -> 3DFF6E; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v93 RAIN AMETHYST (Prime, id 29): golpe de una ola en las 3 zonas: rotura de amatista y particulas blancas en cada centro, brotan amatistas por el area ($(n) por zona, ra/sprout) y a cada jugador dentro (distancia horizontal entre $(a) y $(b) de cualquier centro) le sale una amatista debajo, una sola vez (ra/hit). Ejecutor: global. Forzar: /function dke:force/rain_amethyst
execute as @e[type=minecraft:marker,tag=dke.ra.c] at @s run playsound minecraft:block.amethyst_cluster.break hostile @a[distance=..96] ~ ~ ~ 3 0.8
execute as @e[type=minecraft:marker,tag=dke.ra.c] at @s run playsound minecraft:block.amethyst_block.break hostile @a[distance=..96] ~ ~ ~ 3 0.6
execute as @e[type=minecraft:marker,tag=dke.ra.c] at @s run dpbvfx shape spark 1 0 81FFA1 0,2,0,0.6,1.2,0.6,0.12,50
execute as @e[type=minecraft:marker,tag=dke.ra.c] at @s run dpbvfx shape glow 2.0 0 [0.506,1.0,0.631] 0,2,0,0.8,1.2,0.8,0,40
$execute as @e[type=minecraft:marker,tag=dke.ra.c] at @s run function dke:ra/sprout {a:$(a),b:$(b),n:$(n)}
$execute as @a[gamemode=!spectator,predicate=dke:dragon_lair] run function dke:ra/chk {a:$(a),b:$(b)}
execute as @a[tag=dke.ra.in] at @s run function dke:ra/hit
tag @a remove dke.ra.in
