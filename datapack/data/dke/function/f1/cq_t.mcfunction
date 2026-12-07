# Ultimate v97: nuevo ataque de torre t31 CRISTAL LASER (dke:f1/t31, lc_*). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/t31
# Ultimate v89: quitados a20-a24 (a23 pasa a Prime como METEOR BURST, dke:mb/*) y t31-t34. Ejecutor: global. Forzar: /function dke:force/cp/all_t
# Ultimate v88 PRUEBA: siguiente ataque de la lista de prueba ($cqt = posicion en la lista)
scoreboard players set $ti dke.f1 0
execute if score $cqt dke.f1 matches 1 run scoreboard players set $ti dke.f1 1
execute if score $cqt dke.f1 matches 2 run scoreboard players set $ti dke.f1 2
execute if score $cqt dke.f1 matches 3 run scoreboard players set $ti dke.f1 3
execute if score $cqt dke.f1 matches 4 run scoreboard players set $ti dke.f1 4
execute if score $cqt dke.f1 matches 5 run scoreboard players set $ti dke.f1 7
execute if score $cqt dke.f1 matches 6 run scoreboard players set $ti dke.f1 8
execute if score $cqt dke.f1 matches 7 run scoreboard players set $ti dke.f1 10
execute if score $cqt dke.f1 matches 8 run scoreboard players set $ti dke.f1 12
execute if score $cqt dke.f1 matches 9 run scoreboard players set $ti dke.f1 13
execute if score $cqt dke.f1 matches 10 run scoreboard players set $ti dke.f1 14
execute if score $cqt dke.f1 matches 11 run scoreboard players set $ti dke.f1 15
execute if score $cqt dke.f1 matches 12 run scoreboard players set $ti dke.f1 16
execute if score $cqt dke.f1 matches 13 run scoreboard players set $ti dke.f1 17
execute if score $cqt dke.f1 matches 14 run scoreboard players set $ti dke.f1 18
execute if score $cqt dke.f1 matches 15 run scoreboard players set $ti dke.f1 19
execute if score $cqt dke.f1 matches 16 run scoreboard players set $ti dke.f1 20
execute if score $cqt dke.f1 matches 17 run scoreboard players set $ti dke.f1 21
execute if score $cqt dke.f1 matches 18 run scoreboard players set $ti dke.f1 22
execute if score $cqt dke.f1 matches 19 run scoreboard players set $ti dke.f1 23
execute if score $cqt dke.f1 matches 20 run scoreboard players set $ti dke.f1 24
execute if score $cqt dke.f1 matches 21 run scoreboard players set $ti dke.f1 25
execute if score $cqt dke.f1 matches 22 run scoreboard players set $ti dke.f1 26
execute if score $cqt dke.f1 matches 23 run scoreboard players set $ti dke.f1 27
execute if score $cqt dke.f1 matches 24 run scoreboard players set $ti dke.f1 29
execute if score $cqt dke.f1 matches 25 run scoreboard players set $ti dke.f1 29
execute if score $cqt dke.f1 matches 26 run scoreboard players set $ti dke.f1 30
execute if score $cqt dke.f1 matches 27 run scoreboard players set $ti dke.f1 31
tellraw @a [{"text":"[Prueba] ","color":"gold"},{"text":"Torre t","color":"yellow"},{"score":{"name":"$ti","objective":"dke.f1"},"color":"yellow"}]
scoreboard players add $cqt dke.f1 1
execute if score $cqt dke.f1 matches 28.. run tellraw @a {"text":"[Prueba] Fin de la lista (Torre t31)","color":"gold"}
execute if score $cqt dke.f1 matches 28.. run scoreboard players set $cqt dke.f1 0
