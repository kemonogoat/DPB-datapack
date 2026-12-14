# DPB mod 1.0.69: ATAQUE BLIND SHOT | Chaos Prison (fase 1) | id a3
# DPB mod 1.0.69: ATAQUE que hace: bola de fuego ultra de TRU.E hacia el jugador mas cercano / ejecutor: dragon / forzar: /dpb attack cp/a3
tag @p[gamemode=!spectator,predicate=dke:dragon_lair] add dke.f1t
execute positioned ~ ~1 ~ run function dke:f1/shoot_blind
function dke:f1/untag
function dke:f1/atk_end
