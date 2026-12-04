# Ultimate v132: bloque del suelo de SOUL DRILL: las grietas lanzan fuego al aire; al acabar el ataque cuenta 6-8 s y vuelve a end stone. Ejecutor: marcador dke.sd.fb (compat/phase_tick). Forzar: /function dke:force/soul_drill
execute if entity @s[tag=dke.sd.ck,tag=!dke.sd.e] if predicate dke:chance40 if predicate dke:chance40 run particle minecraft:flame ~ ~0.6 ~ 0 1 0 0.14 0 force @a[distance=..96]
execute if entity @s[tag=dke.sd.ck] if predicate dke:chance40 if predicate dke:chance40 if predicate dke:chance40 run particle minecraft:lava ~ ~0.6 ~ 0 0 0 0 1 force @a[distance=..96]
# Ultimate v135: la grieta brilla morado claro al abrirse y se oscurece con el tiempo. Forzar: /function dke:force/soul_drill
execute if entity @s[tag=dke.sd.ck] run scoreboard players add @s dke.sdi 1
execute if entity @s[tag=dke.sd.ck] if score @s dke.sdi matches ..40 run particle minecraft:dust{color:[0.9,0.45,1.0],scale:1.3} ~ ~0.55 ~ 0.3 0 0.3 0 1 force @a[distance=..96]
execute if entity @s[tag=dke.sd.ck] if score @s dke.sdi matches 41..120 if predicate dke:chance40 run particle minecraft:dust{color:[0.45,0.08,0.7],scale:1.1} ~ ~0.55 ~ 0.3 0 0.3 0 1 force @a[distance=..96]
execute if entity @s[tag=dke.sd.ck] if score @s dke.sdi matches 121.. if predicate dke:chance40 if predicate dke:chance40 run particle minecraft:dust{color:[0.2,0.03,0.3],scale:1.0} ~ ~0.55 ~ 0.3 0 0.3 0 1 force @a[distance=..96]
execute unless entity @s[tag=dke.sd.e] run return 0
scoreboard players remove @s dke.sd 1
execute if score @s dke.sd matches ..0 run function dke:sd/rv
