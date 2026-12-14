# DPB mod 1.0.69: ATAQUE ARROW SHOTGUN | Torres (Chaos Prison y Prime) | id t23
# DPB mod 1.0.69: ATAQUE que hace: 5 escopetas de 10 flechas al jugador mas cercano / ejecutor: cristal torre / forzar: /dpb attack cp/t23
# Torre: escopeta de 10 flechas (abanico -27..+27 grados), 5 veces (cada 1 s) hacia el jugador mas cercano
execute if score $tt dke.f1 matches 1 run function dke:f1/t23_arrows
execute if score $tt dke.f1 matches 21 run function dke:f1/t23_arrows
execute if score $tt dke.f1 matches 41 run function dke:f1/t23_arrows
execute if score $tt dke.f1 matches 61 run function dke:f1/t23_arrows
execute if score $tt dke.f1 matches 81 run function dke:f1/t23_arrows
execute if score $tt dke.f1 matches 83.. run function dke:f1/tower_end
