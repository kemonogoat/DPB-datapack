# Ultimate v220: medio cuerpo en el suelo: salen las varas de blaze enterradas y empieza a hundirse (4 s) / ejecutor: global / forzar: /function dke:force/chimera_fire
execute as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] at @s positioned over motion_blocking_no_leaves run function dke:cbf/rods
function dke:cbf/rebury
