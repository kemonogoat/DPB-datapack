# Ultimate v220: enterrandose: tierra y humo cada 20 ticks; t60 las varas se hunden; t80 viaja / ejecutor: global / forzar: /function dke:force/chimera_fire
scoreboard players operation $k dke.cbf = $t dke.cbf
scoreboard players operation $k dke.cbf %= $c20 dke.cbf
execute if score $k dke.cbf matches 0 as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] at @s positioned over motion_blocking_no_leaves run function dke:cbf/dig_fx
execute if score $t dke.cbf matches 60 run scoreboard players set @e[type=minecraft:item_display,tag=dke.cbf.rd] dke.cbf 1000
execute if score $t dke.cbf matches 80.. run function dke:cbf/to_travel
