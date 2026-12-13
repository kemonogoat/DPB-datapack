# DPB mod 1.0.35: particulas vanilla de las torres cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v99: efecto CHAOS PRISON "laser": laser del cristal: carga roja. Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: cristal. Forzar: /function dke:fx/cp/laser
dpbvfx shape glow 1.6 0 [1.0,0.1,0.1] 0,1,0,0.6,0.6,0.6,0,10
dpbvfx shape spark 1 0 FFFFFF 0,1,0,0.4,0.4,0.4,0.08,6
playsound minecraft:block.beacon.activate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.5 1.8
playsound minecraft:entity.elder_guardian.curse hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 0.6 1.6
