# DPB mod 1.0.69: ATAQUE SONIC BOOM | Chaos Prison (fase 1) | id a31
# DPB mod 1.0.69: ATAQUE que hace: 3 rayos sonicos a jugadores en el suelo (Java PrisonAttacks) / ejecutor: dragon / forzar: /dpb attack cp/a31
# DPB mod 1.0.40: ataque 31 de la Chaos Prison: SONIC BOOM, en Java (dpb.ai.dragon.PrisonAttacks; acaba cuando $cpx dke.f1 vuelve a 0) / ejecutor: dragon (f1/atk_tick) / forzar: /dpb attack cp/a31
execute if score $t dke.f1 matches 1 run dpbhook cpx sonic
execute if score $t dke.f1 matches 3.. unless score $cpx dke.f1 matches 1 run function dke:f1/atk_end
