# DPB mod 1.0.69: parte de TOWERTRIDENT (Prime)
# cada tick mientras $ta>=1 (desde p2/sched). Disparos en ta=20, 40 y 60 (1 s entre ellos).
scoreboard players add $ta dke.tt 1
scoreboard players remove @a[scores={dke.ttc=1..}] dke.ttc 1
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.tt.mark,limit=1] run return run function dke:tt/end
execute if score $ta dke.tt matches 2..58 run particle minecraft:end_rod ~ ~ ~ 0 0 0 0 0 force @a[distance=..1]
# Ultimate v119: carga de la torre antes de cada disparo. Forzar: /function dke:force/towertrident
execute if score $ta dke.tt matches 8 run function dke:tt/pre
execute if score $ta dke.tt matches 28 run function dke:tt/pre
execute if score $ta dke.tt matches 48 run function dke:tt/pre
execute if score $ta dke.tt matches 8..19 run function dke:tt/pre_fx
execute if score $ta dke.tt matches 28..39 run function dke:tt/pre_fx
execute if score $ta dke.tt matches 48..59 run function dke:tt/pre_fx
execute if score $ta dke.tt matches 20 run function dke:tt/shot
execute if score $ta dke.tt matches 40 run function dke:tt/shot
execute if score $ta dke.tt matches 60 run function dke:tt/shot
scoreboard players operation $m2 dke.tt = $ta dke.tt
scoreboard players operation $m2 dke.tt %= $2t dke.tt
execute as @e[type=minecraft:item_display,tag=dke.tt.f] at @s run function dke:tt/fly
execute as @e[type=minecraft:marker,tag=dke.tt.cb] at @s run function dke:tt/cable
execute if score $ta dke.tt matches 62.. unless entity @e[type=minecraft:item_display,tag=dke.tt.f,limit=1] unless entity @e[type=minecraft:marker,tag=dke.tt.cb,limit=1] run function dke:tt/end
execute if score $ta dke.tt matches 400.. run function dke:tt/end
