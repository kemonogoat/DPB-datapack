# DPB mod 1.0.69: parte de RAIN AMETHYST (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FF3DCF, blanco -> 3DFF6E; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v120: estela de cristal: un marcador avanza 3 bloques por tick del dragon a la zona, con dust lila y destellos. Ejecutor: marcador dke.ra.tr. Forzar: /function dke:force/rain_amethyst
scoreboard players operation $rid dke.ra = @s dke.rai
tag @s add dke.ra.me
execute as @e[type=minecraft:marker,tag=dke.ra.c] if score @s dke.rai = $rid dke.ra at @s run tag @s add dke.ra.dst
execute at @s if entity @e[type=minecraft:marker,tag=dke.ra.dst,distance=..3.2,limit=1] run tag @s add dke.ra.done
execute at @s unless entity @s[tag=dke.ra.done] facing entity @e[type=minecraft:marker,tag=dke.ra.dst,limit=1] feet run tp @s ^ ^ ^3
tag @e[type=minecraft:marker,tag=dke.ra.dst] remove dke.ra.dst
tag @s remove dke.ra.me
execute at @s run dpbvfx shape glow 1.8 0 [1.0,0.239,0.812] 0,0,0,0.2,0.2,0.2,0,4
execute at @s run dpbvfx shape spark 1 0 81FFA1 0,0,0,0.3,0.3,0.3,0.02,1 0,0,0,0.4,0.4,0.4,0.5,2
execute if entity @s[tag=dke.ra.done] run kill @s
