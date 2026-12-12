# Ultimate v99: efecto CHAOS PRISON "summon_p": invocacion de pillagers: humo y magia. Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: quien invoca. Forzar: /function dke:fx/cp/summon_p
particle minecraft:poof ~ ~1 ~ 1 1 1 0.05 12 force @a[distance=..96]
particle minecraft:witch ~ ~1 ~ 1 1 1 0 8 force @a[distance=..96]
playsound minecraft:entity.illusioner.mirror_move hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.8
playsound minecraft:entity.pillager.celebrate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2 0.7
