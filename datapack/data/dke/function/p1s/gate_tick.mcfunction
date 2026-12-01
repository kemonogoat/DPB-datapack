# Ultimate v171: espera del golpe al ojo del inicio (vida del shulker invisible o ataque a la interaccion dke.gsh) / ejecutor: servidor (p1s/tick) / forzar: function dke:p1s/gate_open
# cada tick mientras la pelea espera el golpe (proyectil O cuerpo a cuerpo: cualquier dano, v302)
execute if entity @e[type=minecraft:shulker,tag=dke.gsh,nbt=!{Health:1000.0f},limit=1] run return run function dke:p1s/gate_open
execute as @e[type=minecraft:interaction,tag=dke.gsh] if data entity @s attack run return run function dke:p1s/gate_open
execute as @e[type=minecraft:shulker,tag=dke.gsh] run data modify entity @s Health set value 1000.0f
execute store result score $gt dke.compat run time query gametime
scoreboard players operation $gt dke.compat %= $20 dke.compat
execute if score $gt dke.compat matches 7 unless entity @e[type=minecraft:shulker,tag=dke.gsh,limit=1] if entity @a[predicate=dke:dragon_lair,limit=1] run function dke:p1s/gate_spawn
execute if score $gt dke.compat matches 0 as @e[type=minecraft:shulker,tag=dke.gsh] at @s run particle minecraft:end_rod ~ ~1.5 ~ 0.6 0.6 0.6 0.03 8 force
execute if score $gt dke.compat matches 0 run title @a[predicate=dke:dragon_lair] actionbar {"text":"Golpea o dispara al ojo de ender para comenzar","color":"light_purple"}
