# cada tick mientras la pelea espera el golpe (proyectil O cuerpo a cuerpo: cualquier dano, v302)
execute if entity @e[type=minecraft:shulker,tag=dke.gsh,nbt=!{Health:1000.0f},limit=1] run return run function dke:p1s/gate_open
execute as @e[type=minecraft:shulker,tag=dke.gsh] run data modify entity @s Health set value 1000.0f
execute store result score $gt dke.compat run time query gametime
scoreboard players operation $gt dke.compat %= $20 dke.compat
execute if score $gt dke.compat matches 7 unless entity @e[type=minecraft:shulker,tag=dke.gsh,limit=1] if entity @a[predicate=dke:dragon_lair,limit=1] run function dke:p1s/gate_spawn
execute if score $gt dke.compat matches 0 as @e[type=minecraft:shulker,tag=dke.gsh] at @s run particle minecraft:end_rod ~ ~1 ~ 0.2 0.8 0.2 0.02 6 force
execute if score $gt dke.compat matches 0 run title @a[predicate=dke:dragon_lair] actionbar {"text":"Dispara al shulker brillante para comenzar","color":"light_purple"}
