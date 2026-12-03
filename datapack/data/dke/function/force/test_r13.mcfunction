# Ultimate v185 (volumen 1, barra de Musica) / v183: PRUEBA: hace sonar el tema 1-3 de la raid (dke:music.sof_r13) solo a quien lo ejecuta, sin tocar la pelea; sirve para saber si el cliente lo puede reproducir / ejecutor: jugador / forzar: function dke:force/test_r13
stopsound @s * dke:music.sof_r13
execute at @s run playsound dke:music.sof_r13 music @s ~ ~ ~ 1 1 1
tellraw @s {"text":"Tema 1-3 lanzado (dke:music.sof_r13).","color":"gray"}
