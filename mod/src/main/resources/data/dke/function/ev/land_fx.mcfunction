# DPB mod 1.0.69: parte de EVOLVED VORTEX (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 2EFFD9, blanco -> FF2E4D; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v116: el tridente se clava: destello, grietas moradas y onda animada. Ejecutor: tridente al aterrizar. Forzar: /function dke:force/evolved_vortex
dpbvfx puff flash ~ ~0.5 ~ 0 0 0 0 1 1 FF778B
# onda animada de DIVE COMBO (dvx/wave_*) con los colores del vortice
dpbvfx shape portal 1 0 2EFFD9 0,0.3,0,1.5,0.2,1.5,0.06,40
summon minecraft:marker ~ ~ ~ {Tags:["dke.dvsw","dke.dvsw_n"]}
scoreboard players set @e[type=minecraft:marker,tag=dke.dvsw_n] dke.dva 0
tag @e[type=minecraft:marker,tag=dke.dvsw_n] remove dke.dvsw_n
# grietas: 8 lineas rectas desde el centro (radio 0.5..4)
$dpbvfx shape glow 1.3 1 $(hc) 0.10,0.1,0.49 0.24,0.1,1.18 0.42,0.1,0.28 1.00,0.1,0.66 0.49,0.1,-0.10 1.18,0.1,-0.24 0.28,0.1,-0.42 0.66,0.1,-1.00 -0.10,0.1,-0.49 -0.24,0.1,-1.18 -0.42,0.1,-0.28 -1.00,0.1,-0.66 -0.49,0.1,0.10 -1.18,0.1,0.24 -0.28,0.1,0.42 -0.66,0.1,1.00
$dpbvfx shape glow 1.3 1 $(vc) 0.38,0.1,1.86 0.52,0.1,2.55 0.66,0.1,3.23 0.79,0.1,3.92 1.58,0.1,1.05 2.17,0.1,1.44 2.75,0.1,1.82 3.33,0.1,2.21 1.86,0.1,-0.38 2.55,0.1,-0.52 3.23,0.1,-0.66 3.92,0.1,-0.79 1.05,0.1,-1.58 1.44,0.1,-2.17 1.82,0.1,-2.75 2.21,0.1,-3.33 -0.38,0.1,-1.86 -0.52,0.1,-2.55 -0.66,0.1,-3.23 -0.79,0.1,-3.92 -1.58,0.1,-1.05 -2.17,0.1,-1.44 -2.75,0.1,-1.82 -3.33,0.1,-2.21 -1.86,0.1,0.38 -2.55,0.1,0.52 -3.23,0.1,0.66 -3.92,0.1,0.79 -1.05,0.1,1.58 -1.44,0.1,2.17 -1.82,0.1,2.75 -2.21,0.1,3.33
