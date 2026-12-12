# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v116: estela curva del brazo: dust $(ac)/$(bk) y portal. Ejecutor: brazo (item_display dke.ev.b). Forzar: /function dke:force/evolved_vortex
$dpbvfx shape glow 2.0 0 $(ac) 0,0.4,0,0.2,0.3,0.2,0,2
$dpbvfx shape glow 1.6 0 $(bk) 0,1.6,0,0.25,0.8,0.25,0,2
execute if predicate dke:chance/50 run dpbvfx shape portal 1 0 B040FF 0,1,0,0.3,0.8,0.3,0.4,1
