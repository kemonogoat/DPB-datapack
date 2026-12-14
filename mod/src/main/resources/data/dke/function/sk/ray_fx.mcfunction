# DPB mod 1.0.69: parte de SHOCKTRAIN (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 2EFF9B, blanco -> FF2E92; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v120: aviso animado: la franja se rellena de rosa desde el origen a 4 bloques por tick. Ejecutor: punto del aviso. Forzar: /function dke:force/shocktrain
scoreboard players operation $fl dke.sk = $skc dke.sk
scoreboard players operation $fl dke.sk *= $4 dke.sk
execute if score $sn dke.sk <= $fl dke.sk run dpbvfx puff glow ^ ^-0.4 ^ 0.3 0 0.3 0 1 0.8 [0.18,1.0,0.608]
