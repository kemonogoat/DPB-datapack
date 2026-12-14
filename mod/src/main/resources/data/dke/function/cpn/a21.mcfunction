# DPB mod 1.0.69: ATAQUE ARROW STORM | Chaos Prison (fase 1) | id a21
# DPB mod 1.0.69: ATAQUE que hace: 20 flechas Poder 5 al jugador mas cercano, una por tick / ejecutor: dragon / forzar: /dpb attack cp/a21
# Ultimate v198: a21 LLUVIA DE FLECHAS: 20 flechas Poder 5 (dano 5) hacia el jugador mas cercano con dispersion, una por tick / ejecutor: dragon / forzar: /function dke:force/cp/a21
execute if score $t dke.f1 matches 1..20 run function dke:cpn/ar_one
execute if score $t dke.f1 matches 35.. run function dke:f1/atk_end
