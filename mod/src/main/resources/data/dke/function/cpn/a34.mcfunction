# DPB mod 1.0.69: ATAQUE LASER | Chaos Prison (fase 1) | id a34
# DPB mod 1.0.69: ATAQUE que hace: 2 haces opuestos que barren el suelo dando una vuelta entera (Java PrisonAttacks) / ejecutor: dragon / forzar: /dpb attack cp/a34
# DPB mod 1.0.41: ataque 34 de la Chaos Prison: LASER que barre, en Java (dpb.ai.dragon.PrisonAttacks; acaba cuando $cpx dke.f1 vuelve a 0) / ejecutor: dragon (f1/atk_tick) / forzar: /dpb attack cp/a34
execute if score $t dke.f1 matches 1 run dpbhook cpx sweep
execute if score $t dke.f1 matches 3.. unless score $cpx dke.f1 matches 1 run function dke:f1/atk_end
