# Ultimate v192: las llaves vuelan juntas al ojo del centro (20 ticks) / ejecutor: servidor (s3 tick 150) / forzar: automatico
execute as @e[type=minecraft:item_display,tag=dke.cpk] run data modify entity @s teleport_duration set value 20
execute as @e[type=minecraft:item_display,tag=dke.cpk] at @e[type=minecraft:marker,tag=dke.cpc,limit=1] run tp @s ~ ~ ~
execute at @e[type=minecraft:marker,tag=dke.cpc,limit=1] run playsound minecraft:block.trial_spawner.about_to_spawn_item hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 1.2 0.5
