# Ultimate v220: sale a medio cuerpo: lanza bloques de magma alrededor, salen las varas y carga los 4 fireshots / ejecutor: global / forzar: /function dke:force/chimera_fire
scoreboard players set $ph dke.cbf 5
scoreboard players set $t dke.cbf 0
execute as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] at @s positioned over motion_blocking_no_leaves run function dke:cbf/out_fx
execute as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] at @s run playsound minecraft:entity.blaze.ambient hostile @a[distance=..96] ~ ~ ~ 3 0.5
