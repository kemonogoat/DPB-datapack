# DPB mod 1.0.51: flecha del dragon como las de las torres (dpbhook tower shot: atraviesa la jaula y apunta compensando la gravedad) / ejecutor: dragon, mirando al blanco / forzar: /dpb attack cp/a21
playsound minecraft:entity.arrow.shoot hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.5 0.8
execute positioned ^ ^ ^8 run dpbhook tower shot 3 5 0.05
