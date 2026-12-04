# Ultimate v89: quitados a20-a24 (a23 pasa a Prime como METEOR BURST, dke:mb/*) y t31-t34. Ejecutor: jugador. Forzar: este comando
# Ultimate v88 PRUEBA: el dragon lanza TODOS sus ataques de Chaos Prison en orden (a1..a25, sin el 9), uno tras otro con su espera normal. Parar: /function dke:force/cp/stop
scoreboard players set $cqa dke.f1 1
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:f1/atk_end
scoreboard players set $c dke.f1 20
tellraw @a {"text":"[Prueba] Ataques del dragon a1..a25 en orden","color":"gold"}
