# DPB mod 1.0.69: ATAQUE MISSILES | Chaos Prison (fase 1) | id a37
# DPB mod 1.0.69: ATAQUE que hace: 6 cohetes que suben y caen sobre marcas en el suelo (Java PrisonAttacks) / ejecutor: dragon / forzar: /dpb attack cp/a37
# DPB mod 1.0.41: ataque 37 de la Chaos Prison: MISILES, en Java (dpb.ai.dragon.PrisonAttacks; acaba cuando $cpx dke.f1 vuelve a 0) / ejecutor: dragon (f1/atk_tick) / forzar: /dpb attack cp/a37
execute if score $t dke.f1 matches 1 run dpbhook cpx missiles
execute if score $t dke.f1 matches 3.. unless score $cpx dke.f1 matches 1 run function dke:f1/atk_end
