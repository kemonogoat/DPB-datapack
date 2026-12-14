# DPB mod 1.0.69: parte de RAIN AMETHYST (Prime)
# Ultimate v93 RAIN AMETHYST (Prime, id 29): manda el proyectil (interpolado 1 s) a su centro (mismo id). Ejecutor: proyectil dke.ra.p. Forzar: /function dke:force/rain_amethyst
scoreboard players operation $rid dke.ra = @s dke.rai
tag @s add dke.ra.pc
execute as @e[type=minecraft:marker,tag=dke.ra.c] if score @s dke.rai = $rid dke.ra at @s run tp @e[type=minecraft:block_display,tag=dke.ra.pc,limit=1] ~ ~1 ~
tag @s remove dke.ra.pc
