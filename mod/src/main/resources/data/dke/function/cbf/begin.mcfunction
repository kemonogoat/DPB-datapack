# Ultimate v220: lanza el ataque FIRE de Chimera (variante 0 de cb/at_pick): se entierra, viaja bajo tierra, sale 3 veces y termina orbitando con la vara gigante / ejecutor: global / forzar: /function dke:force/chimera_fire
scoreboard players set $aph dke.cb 1
scoreboard players set $at dke.cb 0
execute as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] at @s run function dke:cbf/start
