# Ultimate v99: efecto CHAOS PRISON "fang": fangs de evoker: magia de evocador. Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: quien lanza. Forzar: /function dke:fx/cp/fang
particle minecraft:witch ~ ~1 ~ 0.8 0.8 0.8 0 10 force @a[distance=..96]
particle minecraft:enchanted_hit ~ ~1 ~ 0.6 0.6 0.6 0.2 6 force @a[distance=..96]
playsound minecraft:entity.evoker.cast_spell hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.9
playsound minecraft:entity.evoker_fangs.attack hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2 0.7
playsound minecraft:block.chain.place hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2 0.6
