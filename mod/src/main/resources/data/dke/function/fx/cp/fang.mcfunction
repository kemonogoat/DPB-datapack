# DPB mod 1.0.35: particulas vanilla de las torres cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v99: efecto CHAOS PRISON "fang": fangs de evoker: magia de evocador. Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: quien lanza. Forzar: /function dke:fx/cp/fang
dpbvfx shape glow 0.8 0 B050C0 0,1,0,0.8,0.8,0.8,0,10
dpbvfx shape spark 1 0 B070FF 0,1,0,0.6,0.6,0.6,0.2,6
playsound minecraft:entity.evoker.cast_spell hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.9
playsound minecraft:entity.evoker_fangs.attack hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2 0.7
playsound minecraft:block.chain.place hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2 0.6
