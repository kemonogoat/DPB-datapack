# Ultimate v132: bloque del suelo de SOUL DRILL: las grietas lanzan fuego al aire; al acabar el ataque cuenta 6-8 s y vuelve a end stone. Ejecutor: marcador dke.sd.fb (compat/phase_tick). Forzar: /function dke:force/soul_drill
execute if entity @s[tag=dke.sd.ck,tag=!dke.sd.e] if predicate dke:chance40 if predicate dke:chance40 run particle minecraft:flame ~ ~0.6 ~ 0 1 0 0.14 0 force @a[distance=..96]
execute if entity @s[tag=dke.sd.ck] if predicate dke:chance40 if predicate dke:chance40 if predicate dke:chance40 run particle minecraft:lava ~ ~0.6 ~ 0 0 0 0 1 force @a[distance=..96]
execute unless entity @s[tag=dke.sd.e] run return 0
scoreboard players remove @s dke.sd 1
execute if score @s dke.sd matches ..0 run function dke:sd/rv
