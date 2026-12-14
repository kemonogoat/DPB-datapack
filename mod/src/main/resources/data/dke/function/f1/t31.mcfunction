# DPB mod 1.0.69: ATAQUE CRYSTAL LASER | Torres (Chaos Prison y Prime) | id t31
# DPB mod 1.0.69: ATAQUE que hace: cristal extra sobre la torre que dispara el laser de TRU.E / ejecutor: cristal torre / forzar: /dpb attack cp/t31
# Ultimate v98: la direccion se fija con la ultima posicion del jugador justo antes de subir (ya no lo sigue) y el impacto no genera particulas. Ejecutor: cristal de la torre. Forzar: /function dke:force/cp/t31
# Ultimate v97: Torre (ejecutor: cristal de la torre) CRISTAL LASER: invoca un cristal invulnerable 5 bloques por encima y 5 hacia el centro de la isla, unido a la torre por su rayo. Tras 1 s de carga dispara el laser de TRU.E (mismo laser que el del dragon: 24 de dano mob_attack_pierce_shield, nube de aliento y cohete al impactar) recto hacia abajo y lo sube 100 grados en 5 s girando despacio hacia el jugador mas cercano (0,8 grados/tick). Al acabar el cristal desaparece. Sale en Chaos Prison y en las torres de Prime (no en Set of Fools). Forzar: /function dke:force/cp/t31
execute if score $tt dke.f1 matches 1 run function dke:f1/lc_start
execute if score $tt dke.f1 matches 2..20 run function dke:f1/lc_charge
execute if score $tt dke.f1 matches 21 run function dke:f1/lc_fire
execute if score $tt dke.f1 matches 21..120 run function dke:f1/lc_tick
execute if score $tt dke.f1 matches 121.. run function dke:f1/lc_end
