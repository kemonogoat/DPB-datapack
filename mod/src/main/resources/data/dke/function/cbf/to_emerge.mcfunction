# Ultimate v220: llega al punto: sube a medio cuerpo / ejecutor: global / forzar: /function dke:force/chimera_fire
scoreboard players set $ph dke.cbf 4
scoreboard players set $t dke.cbf 0
scoreboard players set $off dke.cbf -54
data modify storage dke:cbf p.s set value 0.5d
function dke:cbf/go
execute as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] at @s positioned over motion_blocking_no_leaves run playsound minecraft:entity.warden.emerge hostile @a[distance=..96] ~ ~ ~ 3 1.2
