# DPB mod 1.0.69: parte de RAIN AMETHYST (Prime)
# Ultimate v93 RAIN AMETHYST (Prime, id 29): baja el marker bloque a bloque hasta que debajo haya suelo (max 60 bloques). Ejecutor: marker del centro. Forzar: /function dke:force/rain_amethyst
execute unless block ~ ~-1 ~ #dke:sk_pass run return 0
scoreboard players remove $rg dke.ra 1
execute if score $rg dke.ra matches ..0 run return 0
tp @s ~ ~-1 ~
execute at @s run function dke:ra/ground
