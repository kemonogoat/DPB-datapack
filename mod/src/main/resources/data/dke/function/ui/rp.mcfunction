# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v126: punto del circulo de aviso: runas moradas pegadas al suelo; en t=40..50 parpadea en blanco (momento de esquivar). Ejecutor: posicion sobre el suelo (ui/ring). Forzar: /function dke:force/ugly_impact
execute unless score $t dke.ui matches 40..50 run dpbvfx shape glow 1.4 0 [0.6,0.15,0.9] 0,0.15,0,0.05,0,0.05,0,1
execute unless score $t dke.ui matches 40..50 run dpbvfx shape portal 0.7 0 D0C0FF 0,0.4,0,0,0.3,0,0.6,1
execute if score $t dke.ui matches 40..50 run dpbvfx shape glow 1.8 0 [1.0,1.0,1.0] 0,0.15,0,0.05,0,0.05,0,1
execute if score $t dke.ui matches 40..50 run dpbvfx shape star 1 0 FFFFFF 0,0.5,0,0,0.2,0,0,1
