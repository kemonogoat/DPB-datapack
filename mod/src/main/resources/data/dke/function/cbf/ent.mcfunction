# Ultimate v220: tick de las entidades de FIRE (varas, fireshots, magma, vara gigante), aunque Chimera no ataque / ejecutor: global (cb/tick) / forzar: /function dke:force/chimera_fire
execute as @e[type=minecraft:item_display,tag=dke.cbf.rd] run function dke:cbf/rd_tick
execute as @e[type=minecraft:marker,tag=dke.cbf.um] at @s run function dke:cbf/um_tick
execute as @e[type=minecraft:item_display,tag=dke.cbf.up] at @s run function dke:cbf/up_tick
execute as @e[type=minecraft:block_display,tag=dke.cbf.m] at @s run function dke:cbf/m_tick
execute as @e[type=minecraft:item_display,tag=dke.cbf.or] run function dke:cbf/or_tick
execute as @e[type=minecraft:item_display,tag=dke.cbf.bp] at @s run function dke:cbf/bp_tick
execute as @e[type=minecraft:item_display,tag=dke.cbf.st] at @s run function dke:cbf/st_tick
