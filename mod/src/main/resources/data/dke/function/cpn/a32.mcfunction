# DPB mod 1.0.69: ATAQUE IGLOO | Chaos Prison (fase 1) | id a32
# DPB mod 1.0.69: ATAQUE que hace: cupula de hielo sobre hasta 3 jugadores; al romperse congela a quien siga dentro (Java PrisonAttacks) / ejecutor: dragon / forzar: /dpb attack cp/a32
# DPB mod 1.0.40: ataque 32 de la Chaos Prison: IGLU, en Java (dpb.ai.dragon.PrisonAttacks; acaba cuando $cpx dke.f1 vuelve a 0) / ejecutor: dragon (f1/atk_tick) / forzar: /dpb attack cp/a32
execute if score $t dke.f1 matches 1 run dpbhook cpx igloo
execute if score $t dke.f1 matches 3.. unless score $cpx dke.f1 matches 1 run function dke:f1/atk_end
