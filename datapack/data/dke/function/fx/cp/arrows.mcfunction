# Ultimate v99: efecto CHAOS PRISON "arrows": arqueria: tension de ballesta y destello. Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: quien dispara. Forzar: /function dke:fx/cp/arrows
particle minecraft:crit ~ ~1 ~ 0.6 0.6 0.6 0.3 10 force @a[distance=..96]
particle minecraft:enchanted_hit ~ ~1 ~ 0.4 0.4 0.4 0.2 4 force @a[distance=..96]
playsound minecraft:item.crossbow.quick_charge_3 hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.5 1.1
playsound minecraft:item.crossbow.loading_end hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.5 0.8
