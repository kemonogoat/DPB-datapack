# Ultimate v220: la vara gigante sigue delante de Chimera (5 arriba, 9 delante) y gira / ejecutor: item_display dke.cbf.or / forzar: /function dke:force/chimera_fire
execute unless entity @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] run return run kill @s
scoreboard players add @s dke.cbf 1
execute at @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] rotated as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] rotated ~ 0 positioned ^ ^5 ^9 run tp @s ~ ~ ~ ~ ~
function dke:cbf/spin
