# Ultimate v162: relanza welcome en bucle al pasar su duracion ($pml1, antes 909 de ascent) / ejecutor: jugador / forzar: function dke:music/ambient_run
execute unless score @s dke.ma matches 0.. run return run function dke:music/amb_start
scoreboard players operation @s dke.mt = $now dke.compat
scoreboard players operation @s dke.mt -= @s dke.ma
execute if score @s dke.mt >= $pml1 dke.compat run function dke:music/amb_start
