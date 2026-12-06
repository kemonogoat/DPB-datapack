# Ultimate v220: se hunde del todo en 4 s (80 ticks) desde medio cuerpo / ejecutor: global / forzar: /function dke:force/chimera_fire
scoreboard players set $ph dke.cbf 2
scoreboard players set $t dke.cbf 0
scoreboard players set $off dke.cbf -160
data modify storage dke:cbf p.s set value 0.16d
function dke:cbf/go
execute as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] at @s positioned over motion_blocking_no_leaves run playsound minecraft:entity.warden.dig hostile @a[distance=..96] ~ ~ ~ 3 0.8
