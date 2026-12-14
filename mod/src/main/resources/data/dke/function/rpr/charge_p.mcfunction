# DPB mod 1.0.69: parte de REAPER (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FF2E4D, blanco -> 2EFFD9; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v115: particulas de la carga en el punto de disparo. Ejecutor: dragon (posicionado en la boca). Forzar: /function dke:force/reaper
dpbvfx shape portal 1 0 FF2E4D 0,0,0,2,2,2,1,8
dpbvfx shape portal 1 0 FF2E4D 0,0,0,0.3,0.3,0.3,0.05,4
$dpbvfx shape glow 2.0 0 $(rc) 0,0,0,0.6,0.6,0.6,0,4
$dpbvfx shape glow 1.6 0 $(bk) 0,0,0,0.9,0.9,0.9,0,3
execute if score $rp dke.sq matches 39 run dpbvfx puff flash ~ ~ ~ 0 0 0 0 1 1 77FFE6
execute if score $rp dke.sq matches 39 run dpbvfx shape spark 1 0 77FFE6 0,0,0,0,0,0,0.3,16
