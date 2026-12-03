# Ultimate v189: prueba de la intro de Chaos Prison: con el ojo esperando ($p1s 2) la lanza como si se golpeara; si aun quedan cristales de Set of Fools, los rompe primero (ws_crystals) y hay que volver a ejecutarlo / ejecutor: jugador / forzar: /function dke:force/cp_intro
execute if score $p1s dke.compat matches 2 run return run function dke:p1s/eye_go
execute if score $p1s dke.compat matches 1 run return run function dke:force/ws_crystals
tellraw @s {"text":"[DPB] Primero empieza Set of Fools (el ojo de la intro aparece al romper los cristales).","color":"gray"}
