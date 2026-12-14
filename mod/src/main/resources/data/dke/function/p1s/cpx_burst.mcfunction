# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v191: rafaga de la explosion del inicio de Chaos Prison: particulas que salen disparadas en todas direcciones (morado, blanco, estrella y eco) / ejecutor: posicion del centro (cpi_end y cpx_tick 4, 8) / forzar: execute positioned <x y z> run function dke:p1s/cpx_burst
dpbvfx puff flash ~ ~ ~ 0 0 0 0 1 1 FFFFFF
dpbvfx shape spark 1 0 FFFFFF 0,0,0,0,0,0,1.4,250 0,0,0,0,0,0,1.1,200
dpbvfx shape portal 1.2 0 E060FF 0,0,0,0,0,0,0.9,250
dpbvfx shape spark 1 0 A0E8FF 0,0,0,0,0,0,1.6,120
dpbvfx shape soul 1 0 3FD0FF 0,0,0,0,0,0,0.9,120
dpbvfx shape soul 0.8 0 2EE6FF 0,0,0,0,0,0,0.6,60
playsound minecraft:entity.generic.explode hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 8 0.5 0.6
