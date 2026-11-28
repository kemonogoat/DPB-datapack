# Ultimate v140: espera entre las partes de la cadena ($qst ticks); al llegar a 0 lanza la siguiente: qss 1 = tecla suelta, qss 2 = parte B. Ejecutor: jugador con dke.qst. Forzar: /function dke:qte/sword_a_ok
scoreboard players remove @s dke.qst 1
execute if score @s dke.qst matches 0 if score @s dke.qss matches 1 run function dke:qte/play {id:"dke_sword_k"}
execute if score @s dke.qst matches 0 if score @s dke.qss matches 2 run function dke:qte/play {id:"dke_sword_b"}
