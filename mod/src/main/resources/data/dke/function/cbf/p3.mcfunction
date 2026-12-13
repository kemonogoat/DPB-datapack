# Ultimate v220: viaje bajo tierra: cada 7 ticks un fireshot vertical desde su rastro (aviso + disparo), polvo en el suelo cada 4; llega o 13 s / ejecutor: global / forzar: /function dke:force/chimera_fire
scoreboard players operation $k dke.cbf = $t dke.cbf
scoreboard players operation $k dke.cbf %= $c7 dke.cbf
execute if score $k dke.cbf matches 0 as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] at @s positioned over motion_blocking_no_leaves run function dke:cbf/um_new
scoreboard players operation $k dke.cbf = $t dke.cbf
scoreboard players operation $k dke.cbf %= $c4 dke.cbf
execute if score $k dke.cbf matches 0 as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] at @s positioned over motion_blocking_no_leaves run function dke:cbf/vfx {c:"smoke ~ ~0.2 ~ 3a2a22 1.8 2 30"}
execute if score $t dke.cbf matches 260.. run return run function dke:cbf/to_emerge
execute as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] at @s if entity @e[type=minecraft:marker,tag=dke.cbf.pt,distance=..2] run function dke:cbf/to_emerge
