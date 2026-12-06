# Ultimate v220: 3a salida: sale de la tierra del todo con una explosion de creeper cargado donde salio (no rompe bloques: mobGriefing apagado con el dragon) y sube 22 bloques / ejecutor: global / forzar: /function dke:force/chimera_fire
scoreboard players set $ph dke.cbf 6
scoreboard players set $t dke.cbf 0
scoreboard players set @e[type=minecraft:item_display,tag=dke.cbf.rd] dke.cbf 1000
execute as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] at @s positioned over motion_blocking_no_leaves run function dke:cbf/exit_boom
scoreboard players set $off dke.cbf 220
data modify storage dke:cbf p.s set value 0.7d
function dke:cbf/go
