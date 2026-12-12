# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
# ejecutor: arco, con la rotacion hacia el jugador. Flecha de Poder 5 (damage 2+0,5*5+0,5 = 5,0), velocidad 3
playsound minecraft:entity.arrow.shoot hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.0 1.0
# DPB mod 1.0.35: flecha del mod que atraviesa bloques (dpb.island.TowerFx; velocidad 3, dano 5 como antes) / ejecutor: arco orientado / forzar: /dpb attack cp/t30
execute positioned ^ ^ ^1.5 run dpbhook tower shot 3 5 0.05
