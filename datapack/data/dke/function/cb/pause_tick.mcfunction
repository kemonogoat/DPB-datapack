# pausa del 25 %: $pt = ticks. warden sorprendido, 3 lasers de redstone (2 pequenos y 1 grande, con el sonido de xp nivel 5); solo el 3.o cura al dragon al 50 %; risa + mensaje y se reanuda todo
scoreboard players add $pt dke.cb 1
data modify entity @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] Motion set value [0.0d,0.0d,0.0d]
execute if score $pt dke.cb matches 1 as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:entity.warden.agitated master @s ~ ~ ~ 2 1
execute if score $pt dke.cb matches 1 run title @a[predicate=dke:dragon_lair] actionbar {"text":"...","color":"dark_red"}
execute if score $pt dke.cb matches 30 run scoreboard players set $ls dke.cb 1
execute if score $pt dke.cb matches 50 run scoreboard players set $ls dke.cb 1
execute if score $pt dke.cb matches 70 run scoreboard players set $ls dke.cb 2
execute if score $pt dke.cb matches 30 as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] at @s run function dke:cb/las_go
execute if score $pt dke.cb matches 50 as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] at @s run function dke:cb/las_go
execute if score $pt dke.cb matches 70 as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] at @s run function dke:cb/las_go
execute if score $pt dke.cb matches 30 as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 1 1
execute if score $pt dke.cb matches 50 as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 1 1
execute if score $pt dke.cb matches 70 as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 1 1
execute if score $pt dke.cb matches 71..74 as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] at @s run function dke:cb/las_go
execute if score $pt dke.cb matches 75 run function dke:cb/pause_end
