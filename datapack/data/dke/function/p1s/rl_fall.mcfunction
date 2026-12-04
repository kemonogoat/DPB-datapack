# Ultimate v189: la estrella y el fragmento de eco caen del cielo (39 ticks) a la orbita horizontal: estrella a la izquierda de la figura y eco a la derecha (vistos por el jugador), a 30 bloques del centro dke.cpc / ejecutor: servidor (cpi_start) / forzar: automatico
execute as @e[type=minecraft:item_display,tag=dke.p1orb] run data modify entity @s teleport_duration set value 39
execute as @e[type=minecraft:item_display,tag=dke.p1ns] at @e[type=minecraft:marker,tag=dke.cpc,limit=1] rotated as @e[type=minecraft:marker,tag=dke.cpc,limit=1] run tp @s ^-30 ^ ^
execute as @e[type=minecraft:item_display,tag=dke.p1sh] at @e[type=minecraft:marker,tag=dke.cpc,limit=1] rotated as @e[type=minecraft:marker,tag=dke.cpc,limit=1] run tp @s ^30 ^ ^
execute as @e[type=minecraft:item_display,tag=dke.p1orb] at @s run particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force @a[distance=..200]
execute as @e[type=minecraft:item_display,tag=dke.p1orb] at @s run playsound minecraft:entity.allay.item_thrown hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.5 0.3
