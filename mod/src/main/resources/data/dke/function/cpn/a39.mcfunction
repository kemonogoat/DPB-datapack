# DPB mod 1.0.69: ATAQUE LASERS + WAVE | Chaos Prison (fase 1) | id a39
# DPB mod 1.0.69: ATAQUE que hace: un laser por jugador (max 5) que lo persigue y al final una onda desde la jaula (Java PrisonAttacks) / ejecutor: dragon / forzar: /dpb attack cp/a39
# DPB mod 1.0.41: ataque 39 de la Chaos Prison: LASERES + ONDA, en Java (dpb.ai.dragon.PrisonAttacks; acaba cuando $cpx dke.f1 vuelve a 0) / ejecutor: dragon (f1/atk_tick) / forzar: /dpb attack cp/a39
execute if score $t dke.f1 matches 1 run dpbhook cpx lasers
execute if score $t dke.f1 matches 3.. unless score $cpx dke.f1 matches 1 run function dke:f1/atk_end
