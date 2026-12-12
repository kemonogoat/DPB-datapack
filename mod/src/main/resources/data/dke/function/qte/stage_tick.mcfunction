# Ultimate v142: + qss 3/4 = reintento de la parte A/B; si ya no hay espada, se corta. Ultimate v140: espera entre las partes de la cadena ($qst ticks); al llegar a 0 lanza la siguiente: qss 1 = tecla suelta, qss 2 = parte B. Ejecutor: jugador con dke.qst. Forzar: /function dke:qte/sword_a_ok
scoreboard players remove @s dke.qst 1
execute unless entity @e[type=minecraft:item_display,tag=dke.qs.l,limit=1] run return run scoreboard players set @s dke.qst 0
execute if score @s dke.qst matches 0 if score @s dke.qss matches 1 run function dke:qte/play {id:"dke_sword_k"}
execute if score @s dke.qst matches 0 if score @s dke.qss matches 2 run function dke:qte/play {id:"dke_sword_b"}
execute if score @s dke.qst matches 0 if score @s dke.qss matches 3 run function dke:qte/play {id:"dke_sword_a"}
execute if score @s dke.qst matches 0 if score @s dke.qss matches 4 run function dke:qte/play {id:"dke_sword_b"}
