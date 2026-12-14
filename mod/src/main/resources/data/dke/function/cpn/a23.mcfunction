# DPB mod 1.0.69: ATAQUE SWEEP LASER | Chaos Prison (fase 1) | id a23
# DPB mod 1.0.69: ATAQUE que hace: laser grueso que barre 140 grados pasando por el jugador (CpLasers dlaser) / ejecutor: dragon / forzar: /dpb attack cp/a23
# Ultimate v198: a23 LASER DE TRU.E (variante del dragon de t31): carga 1 s y dispara el laser recto, que barre en horizontal 140 grados de un lado al otro pasando por el jugador (inclinacion fija hacia sus pies) en 5 s / ejecutor: dragon / forzar: /function dke:force/cp/a23
execute if score $t dke.f1 matches 1 run function dke:cpn/lz_start
execute if score $t dke.f1 matches 2..20 run function dke:cpn/lz_charge
execute if score $t dke.f1 matches 21 run function dke:cpn/lz_fire
execute if score $t dke.f1 matches 21..120 run function dke:cpn/lz_tick
execute if score $t dke.f1 matches 121.. run function dke:cpn/lz_end
