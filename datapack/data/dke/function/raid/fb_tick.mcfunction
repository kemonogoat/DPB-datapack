# Ultimate v155: descanso indefinido: la bola de fuego echa fuego y humo; la vida del slime se restaura; si falta, se vuelve a crear. La oleada siguiente solo empieza al dispararle (fb_hit) / ejecutor: servidor (raid/run con $rt -2) / forzar: function dke:raid/fb_tick
execute unless entity @e[type=minecraft:slime,tag=dke.rfb,limit=1] run function dke:raid/fb_spawn
execute as @e[type=minecraft:slime,tag=dke.rfb] run data modify entity @s Health set value 1000.0f
execute as @e[type=minecraft:item_display,tag=dke.rfbd] at @s run particle minecraft:flame ~ ~ ~ 0.5 0.5 0.5 0.03 4 force @a[distance=..160]
execute as @e[type=minecraft:item_display,tag=dke.rfbd] at @s run particle minecraft:large_smoke ~ ~0.6 ~ 0.4 0.3 0.4 0.01 1 force @a[distance=..160]
execute as @e[type=minecraft:item_display,tag=dke.rfbd] at @s run particle minecraft:lava ~ ~ ~ 0.4 0.4 0.4 0 1 force @a[distance=..160]
execute if score 20tick trueEnding_clock matches 1 as @e[type=minecraft:item_display,tag=dke.rfbd] at @s run playsound minecraft:block.fire.ambient hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2 0.7 0.1
