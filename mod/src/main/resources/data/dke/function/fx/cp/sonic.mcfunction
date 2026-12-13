# DPB mod 1.0.53: menos particulas (3 brillos, sin almas) / ejecutor: dragon / forzar: /dpb attack cp/a10
# DPB mod 1.0.35: particulas vanilla de las torres cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v99: efecto CHAOS PRISON "sonic": carga de sonic boom: pulso de sculk. Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: quien carga. Forzar: /function dke:fx/cp/sonic
dpbvfx shape glow 0.6 0 2EE6FF 0,1,0,0.8,0.8,0.8,0.03,3
playsound minecraft:block.sculk_catalyst.bloom hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.8
playsound minecraft:block.sculk_shrieker.shriek hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 1.2 0.8
playsound minecraft:entity.warden.heartbeat hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.5 1.2
