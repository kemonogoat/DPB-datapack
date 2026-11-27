# Ultimate v97: nuevo ataque de torre t31 CRISTAL LASER (dke:f1/t31, lc_*). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/t31
# Ultimate v89: quitados a20-a24 (a23 pasa a Prime como METEOR BURST, dke:mb/*) y t31-t34. Ejecutor: jugador. Forzar: este comando
# Ultimate v88 PRUEBA: las torres lanzan TODOS sus ataques en orden (t1..t31 validos), uno tras otro con su espera normal. Parar: /function dke:force/cp/stop
scoreboard players set $cqt dke.f1 1
function dke:f1/tower_end
scoreboard players set $tc dke.f1 20
tellraw @a {"text":"[Prueba] Ataques de torre t1..t31 en orden","color":"gold"}
