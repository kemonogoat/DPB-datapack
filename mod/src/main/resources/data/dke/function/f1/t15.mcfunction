# DPB mod 1.0.69: ATAQUE SCULK VERTICAL | Torres (Chaos Prison y Prime) | id t15
# DPB mod 1.0.69: ATAQUE que hace: 5 circulos en el suelo y laseres hacia arriba con ondas del warden / ejecutor: cristal torre / forzar: /dpb attack cp/t15
# DPB mod 1.0.17: SCULK VERTICAL: 5 circulos se trazan en el suelo cerca del jugador mas lejano (1,2 s) y en el tick 30 (antes 61) sale de cada uno un laser hacia arriba con ondas del warden / ejecutor: cristal torre / forzar: /function dke:force/cp/t15
execute if score $tt dke.f1 matches 1 run function dke:f1/t15_init
execute if score $tt dke.f1 matches 30 run function dke:f1/t15_fire
execute if score $tt dke.f1 matches 40.. run function dke:f1/tower_end
