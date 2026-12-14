# DPB mod 1.0.69: ATAQUE SERVANTS | Chaos Prison (fase 1) | id a29
# DPB mod 1.0.69: ATAQUE que hace: 3 sirvientes de un tipo al azar junto a cada jugador (max 3) (Java PrisonAttacks) / ejecutor: dragon / forzar: /dpb attack cp/a29
# DPB mod 1.0.40: ataque 29 de la Chaos Prison: SIRVIENTES, en Java (dpb.ai.dragon.PrisonAttacks; acaba cuando $cpx dke.f1 vuelve a 0) / ejecutor: dragon (f1/atk_tick) / forzar: /dpb attack cp/a29
execute if score $t dke.f1 matches 1 run dpbhook cpx servants
execute if score $t dke.f1 matches 3.. unless score $cpx dke.f1 matches 1 run function dke:f1/atk_end
