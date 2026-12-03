# Ultimate v189: los trims entran en el ojo y desaparecen / ejecutor: servidor (s3 tick 195) / forzar: automatico
execute at @e[type=minecraft:marker,tag=dke.cpc,limit=1] run particle minecraft:end_rod ~ ~ ~ 0.2 0.2 0.2 0.25 60 force @a[distance=..200]
execute at @e[type=minecraft:marker,tag=dke.cpc,limit=1] run particle minecraft:electric_spark ~ ~ ~ 0.8 0.8 0.8 0.1 30 force @a[distance=..200]
execute at @e[type=minecraft:marker,tag=dke.cpc,limit=1] run playsound minecraft:block.amethyst_block.break hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.6 0.5
execute at @e[type=minecraft:marker,tag=dke.cpc,limit=1] run playsound minecraft:block.beacon.power_select hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.6 0.5
kill @e[type=minecraft:item_display,tag=dke.cptr]
