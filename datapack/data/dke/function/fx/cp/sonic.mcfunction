# Ultimate v99: efecto CHAOS PRISON "sonic": carga de sonic boom: pulso de sculk. Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: quien carga. Forzar: /function dke:fx/cp/sonic
particle minecraft:sculk_charge_pop ~ ~1 ~ 0.8 0.8 0.8 0.03 10 force @a[distance=..96]
particle minecraft:sculk_soul ~ ~1 ~ 0.6 0.6 0.6 0.04 5 force @a[distance=..96]
playsound minecraft:block.sculk_catalyst.bloom hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.8
playsound minecraft:block.sculk_shrieker.shriek hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 1.2 0.8
playsound minecraft:entity.warden.heartbeat hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.5 1.2
