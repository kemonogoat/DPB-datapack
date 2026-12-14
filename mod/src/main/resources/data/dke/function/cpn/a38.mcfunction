# DPB mod 1.0.69: ATAQUE AMETHYSTS | Chaos Prison (fase 1) | id a38
# DPB mod 1.0.69: ATAQUE que hace: 3 rafagas de amatistas que persiguen un poco a los jugadores (Java PrisonAttacks) / ejecutor: dragon / forzar: /dpb attack cp/a38
# DPB mod 1.0.41: ataque 38 de la Chaos Prison: AMATISTAS, en Java (dpb.ai.dragon.PrisonAttacks; acaba cuando $cpx dke.f1 vuelve a 0) / ejecutor: dragon (f1/atk_tick) / forzar: /dpb attack cp/a38
execute if score $t dke.f1 matches 1 run dpbhook cpx amethysts
execute if score $t dke.f1 matches 3.. unless score $cpx dke.f1 matches 1 run function dke:f1/atk_end
