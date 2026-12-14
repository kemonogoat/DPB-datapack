# DPB mod 1.0.69: parte de DIVE COMBO (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 2EFFD9, blanco -> FF2E4D; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v111: colores de la onda (wc, wt). Forzar: /function dke:force/dive_combo
# Ultimate v108: colores de DIVE COMBO (cambiar aqui [r,g,b]): rc anillo de aviso, tc estelas, wc onda de impacto, wt estela de la onda. Ejecutor: cualquiera. Forzar: /function dke:force/dive_combo
data modify storage dke:dvx fx set value {rc:"[0.18,1.0,0.851]",tc:"[0.18,1.0,0.851]",wc:"[0.18,1.0,0.851]",wt:"[0.18,1.0,0.851]"}
# Ultimate v118: colores de los senuelos del TRIPLE DIVE (uno por dive). Forzar: /function dke:force/triple_dive (o super_dive)
data modify storage dke:dvx fxd1 set value {rc:"[0.55,0.9,1.0]"}
data modify storage dke:dvx fxd2 set value {rc:"[1.0,0.85,0.45]"}
