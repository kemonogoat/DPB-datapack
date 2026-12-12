# DPB mod 1.0.35: particulas vanilla de las torres cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v99: efecto CHAOS PRISON "fire": disparo de cargas igneas: llamarada. Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: quien dispara. Forzar: /function dke:fx/cp/fire
dpbvfx shape flame 1 0 FF8A2A 0,1,0,0.4,0.4,0.4,0.08,8
dpbvfx shape flame 1.4 0 FF5A00 0,1,0,0.3,0.3,0.3,0,2
dpbvfx shape smoke 0.6 0 3A3A3A 0,1,0,0.4,0.4,0.4,0.03,3
playsound minecraft:item.firecharge.use hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.5 0.8
playsound minecraft:entity.blaze.ambient hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 1.5 1.4
