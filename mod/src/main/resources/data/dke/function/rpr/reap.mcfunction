# DPB mod 1.0.69: parte de REAPER (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FF2E4D, blanco -> 2EFFD9; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v115: ultimo tajo: explosion de almas, flash, anillos de dust rojo/negro y fx.rpr.reap. Ejecutor: jugador objetivo. Forzar: /function dke:force/reaper
playsound dke:fx.rpr.reap hostile @a[distance=..96] ~ ~ ~ 4 1
dpbvfx puff flash ~ ~1 ~ 0 0 0 0 1 1 77FFE6
dpbvfx shape soul 0.8 0 3FD0FF 0,1,0,0.4,0.6,0.4,0.12,30
dpbvfx shape soul 0.8 0 2EE6FF 0,1,0,0.3,0.5,0.3,0.1,20
$dpbvfx shape glow 2.2 0 $(rc) 0,1,0,1.4,0.8,1.4,0,40
$dpbvfx shape glow 1.8 0 $(bk) 0,1,0,1.8,1.0,1.8,0,30
dpbvfx shape spark 1.4 0 77FFE6 0,1,0,1.0,0.3,1.0,0,6
