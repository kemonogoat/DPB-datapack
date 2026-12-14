# DPB mod 1.0.69: ATAQUE TOWER EYES | Torres (Chaos Prison y Prime) | id t3
# DPB mod 1.0.69: ATAQUE que hace: ojos lanzados al jugador; al acabar, escopeta de 5 calaveras / ejecutor: cristal torre / forzar: /dpb attack cp/t3
execute if score $tt dke.f1 matches 1 run playsound minecraft:item.crossbow.shoot hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.1 0.8
execute if score $tt dke.f1 matches 1 run function dke:f1/t3_fire
execute if score $tt dke.f1 matches 6 run function dke:f1/t3_fire
execute if score $tt dke.f1 matches 11 run function dke:f1/t3_fire
execute if score $tt dke.f1 matches 16 run function dke:f1/t3_fire
execute if score $tt dke.f1 matches 21 run function dke:f1/t3_fire
execute if score $tt dke.f1 matches 26 run function dke:f1/t3_fire
# v38: al terminar los ojos (tick 26) bonus: escopeta de 5 calaveras wither dispersas hacia el jugador mas lejano
execute if score $tt dke.f1 matches 27 run function dke:f1/t3_bonus
execute if score $tt dke.f1 matches 60.. run function dke:f1/tower_end
