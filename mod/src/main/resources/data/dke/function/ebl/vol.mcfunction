# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v147: VOLCAN del impacto del hacha: chorro de trozos (particulas item con gravedad, count 0 = velocidad exacta) que suben ~8-12 bloques y caen, lava, llamas moradas y humo. Mas fuerte al principio ($t 160..167) y luego se apaga (168..180). Ejecutor: marcador dke.ebl.c (sin dke.ebl.cb), en C. Forzar: /function dke:force/ender_blade
scoreboard players operation $vm dke.ebl = $t dke.ebl
scoreboard players set $3 dke.ebl 3
scoreboard players operation $vm dke.ebl %= $3 dke.ebl
execute if score $vm dke.ebl matches 0 run dpbvfx shape shard 1 0 8A8A8A -0.27,0.3,-0.17,0.195,1.236,0.217,1,0 -0.07,0.3,0.24,0.306,0.957,0.180,1,0 -0.34,0.3,-0.37,-0.060,1.340,-0.217,1,0 0.18,0.3,0.22,0.197,0.866,-0.120,1,0 -0.09,0.3,-0.13,0.095,0.959,0.260,1,0 0.34,0.3,-0.13,-0.229,1.025,0.082,1,0 -0.13,0.3,0.26,-0.063,0.935,-0.098,1,0 -0.38,0.3,0.22,-0.277,1.297,0.019,1,0
execute if score $vm dke.ebl matches 0 if score $t dke.ebl matches 160..167 run dpbvfx shape shard 1 0 8A8A8A 0.29,0.3,-0.19,-0.094,0.915,0.047,1,0 -0.13,0.3,0.03,-0.088,1.318,-0.328,1,0 0.15,0.3,-0.00,0.134,0.895,0.128,1,0 -0.03,0.3,-0.36,0.076,1.096,-0.109,1,0 -0.12,0.3,0.08,-0.086,1.326,0.313,1,0 0.32,0.3,0.33,-0.278,0.951,-0.089,1,0
execute if score $vm dke.ebl matches 1 run dpbvfx shape shard 1 0 8A8A8A 0.26,0.3,-0.19,-0.191,0.971,0.067,1,0 0.23,0.3,0.23,0.062,0.972,0.206,1,0 0.38,0.3,-0.01,0.092,0.876,0.033,1,0 -0.29,0.3,-0.27,0.322,1.072,-0.105,1,0 -0.36,0.3,-0.27,0.145,1.017,0.078,1,0 -0.32,0.3,-0.02,0.098,1.133,0.014,1,0 0.02,0.3,0.08,-0.164,1.319,-0.197,1,0 -0.35,0.3,-0.30,0.210,1.308,-0.137,1,0
execute if score $vm dke.ebl matches 1 if score $t dke.ebl matches 160..167 run dpbvfx shape shard 1 0 8A8A8A -0.06,0.3,-0.21,0.167,1.062,0.181,1,0 0.03,0.3,-0.00,0.159,1.113,0.181,1,0 -0.17,0.3,-0.35,-0.136,0.921,0.035,1,0 -0.06,0.3,0.28,0.170,0.921,0.064,1,0 0.35,0.3,0.38,0.059,1.078,0.330,1,0 0.08,0.3,0.12,0.248,1.302,-0.253,1,0
execute if score $vm dke.ebl matches 2 run dpbvfx shape shard 1 0 8A8A8A 0.04,0.3,0.16,-0.189,0.945,-0.275,1,0 0.35,0.3,0.15,-0.132,1.111,0.345,1,0 0.19,0.3,0.08,0.099,0.898,0.008,1,0 0.37,0.3,-0.08,-0.008,0.981,-0.282,1,0 -0.28,0.3,0.01,0.387,1.214,0.047,1,0 0.03,0.3,-0.13,-0.307,0.889,0.212,1,0 0.27,0.3,-0.07,-0.196,1.272,0.354,1,0 -0.38,0.3,-0.05,0.124,1.325,0.332,1,0
execute if score $vm dke.ebl matches 2 if score $t dke.ebl matches 160..167 run dpbvfx shape shard 1 0 8A8A8A -0.03,0.3,0.35,0.210,1.198,-0.361,1,0 -0.37,0.3,-0.33,-0.189,1.126,0.250,1,0 -0.40,0.3,-0.08,-0.124,1.208,0.146,1,0 -0.14,0.3,-0.40,-0.108,0.884,0.145,1,0 0.30,0.3,0.16,0.156,1.009,0.182,1,0 0.00,0.3,0.15,0.252,1.138,-0.058,1,0
execute if score $t dke.ebl matches 160..167 run dpbvfx shape flame 1.4 0 FF5A00 0,0.5,0,0.8,0.3,0.8,0.1,6
execute if score $t dke.ebl matches 168..180 run dpbvfx shape flame 1.4 0 FF5A00 0,0.5,0,0.5,0.2,0.5,0.1,2
dpbvfx shape soul 1 0 3FD0FF 0,0.3,0,0.2,0.6,0.2,0.25,6
dpbvfx shape portal 1.2 0 00E5FF 0,1,0,0.4,1.2,0.4,0.03,6
dpbvfx shape smoke 1.2 0 2A2A2A 0,1.5,0,0.6,1.0,0.6,0.06,4
execute if score $t dke.ebl matches 160 run dpbvfx shape smoke 2 0 505050 0,0.5,0,1,0.3,1,0.08,25
execute if score $t dke.ebl matches 160 run playsound minecraft:block.lava.extinguish hostile @a[distance=..64] ~ ~ ~ 2 0.5
execute if score $t dke.ebl matches 163 run playsound minecraft:block.lava.pop hostile @a[distance=..64] ~ ~ ~ 2 0.6
execute if score $t dke.ebl matches 170 run playsound minecraft:block.lava.pop hostile @a[distance=..64] ~ ~ ~ 1.5 0.8
