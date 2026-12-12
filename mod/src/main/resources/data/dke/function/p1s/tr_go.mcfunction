# DPB mod 1.0.2g: vuelan muy despacio y suave (50 ticks, desde t155). Ultimate v190: la estrella y el eco ya estan cerca: todos los trims vuelan al ojo (15 ticks) / ejecutor: servidor (s3 tick 190) / forzar: automatico
execute as @e[type=minecraft:item_display,tag=dke.cptr] run data modify entity @s teleport_duration set value 50
execute as @e[type=minecraft:item_display,tag=dke.cptr] at @e[type=minecraft:marker,tag=dke.cpc,limit=1] run tp @s ~ ~ ~
execute at @e[type=minecraft:marker,tag=dke.cpc,limit=1] run playsound minecraft:block.trial_spawner.about_to_spawn_item hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.8 0.5
