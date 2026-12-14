# DPB mod 1.0.69: ATAQUE BOW TOWER | Torres (Chaos Prison y Prime) | id t30
# DPB mod 1.0.69: ATAQUE que hace: arco que dispara 10 flechas Poder 5 y Empuje 2 / ejecutor: cristal torre / forzar: /dpb attack bow_tower
# v336 Torre (ejecutor: cristal): ARCO con Poder 5 y Empuje 2. Aparece un arco (sprite 2D de 1 pixel de grosor) a 5 bloques de la torre hacia el centro y dispara 10 flechas (1 cada 0,5 s) al jugador mas cercano
execute if score $tt dke.f1 matches 1 run function dke:f1/tb_start
execute if score $tt dke.f1 matches 20 run playsound minecraft:item.crossbow.loading_end hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.0 1.0
execute if score $tt dke.f1 matches 31 run function dke:f1/tb_fire
execute if score $tt dke.f1 matches 41 run function dke:f1/tb_fire
execute if score $tt dke.f1 matches 51 run function dke:f1/tb_fire
execute if score $tt dke.f1 matches 61 run function dke:f1/tb_fire
execute if score $tt dke.f1 matches 71 run function dke:f1/tb_fire
execute if score $tt dke.f1 matches 81 run function dke:f1/tb_fire
execute if score $tt dke.f1 matches 91 run function dke:f1/tb_fire
execute if score $tt dke.f1 matches 101 run function dke:f1/tb_fire
execute if score $tt dke.f1 matches 111 run function dke:f1/tb_fire
execute if score $tt dke.f1 matches 121 run function dke:f1/tb_fire
execute if score $tt dke.f1 matches 136.. run function dke:f1/tb_end
