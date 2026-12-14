# DPB mod 1.0.69: ATAQUE BEACON SHOT | Torres (Chaos Prison y Prime) | id t21
# DPB mod 1.0.69: ATAQUE que hace: un beacon desde la base de la torre al jugador mas lejano / ejecutor: cristal torre / forzar: /dpb attack cp/t21
# Torre: dispara 1 solo beacon (rosado = creeper cargado) hacia el jugador mas lejano, desde la X/Z de la torre a ras de suelo
execute if score $tt dke.f1 matches 1 run function dke:f1/t21_fire
execute if score $tt dke.f1 matches 3.. run function dke:f1/tower_end
