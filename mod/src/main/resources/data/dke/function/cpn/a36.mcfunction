# DPB mod 1.0.69: ATAQUE THUNDER | Chaos Prison (fase 1) | id a36
# DPB mod 1.0.69: ATAQUE que hace: 3 tandas de rayos con marca previa (Java PrisonAttacks) / ejecutor: dragon / forzar: /dpb attack cp/a36
# DPB mod 1.0.41: ataque 36 de la Chaos Prison: RAYOS, en Java (dpb.ai.dragon.PrisonAttacks; acaba cuando $cpx dke.f1 vuelve a 0) / ejecutor: dragon (f1/atk_tick) / forzar: /dpb attack cp/a36
execute if score $t dke.f1 matches 1 run dpbhook cpx thunder
execute if score $t dke.f1 matches 3.. unless score $cpx dke.f1 matches 1 run function dke:f1/atk_end
