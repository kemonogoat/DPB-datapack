# Ultimate v220: fuerza el ataque FIRE de Chimera Blaze (hace falta Chimera activo: /function dke:force/chimera_blaze) / ejecutor: jugador / forzar: /function dke:force/chimera_fire
execute unless entity @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] run return 0
function dke:cbf/clear
scoreboard players set $alv dke.cb 0
execute in minecraft:the_end run function dke:cbf/begin
