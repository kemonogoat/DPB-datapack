# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v126: estallido rosa/portal donde aparece una espada. Ejecutor: posicion de la espada (ui/wait). Forzar: /function dke:force/ugly_impact
dpbvfx shape portal 1 0 C060FF 0,0,0,0.8,0.8,0.8,0.15,60
dpbvfx shape glow 2.0 0 [1.0,0.55,0.85] 0,0,0,1.0,1.0,1.0,0,30
dpbvfx puff flash ~ ~ ~ 0 0 0 0 1 1 FFFFFF
playsound minecraft:item.trident.return hostile @a[distance=..64] ~ ~ ~ 1.5 0.6
