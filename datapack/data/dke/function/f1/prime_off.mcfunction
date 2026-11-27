# v315: limpia el estado de los ataques de torre usados en Ender Dragon Prime (sin tocar peligros/minas de Prime)
scoreboard players set $ptw dke.f1 0
scoreboard players set $ta dke.f1 0
scoreboard players set $tt dke.f1 0
scoreboard players set $init dke.f1 0
tag @e[type=minecraft:end_crystal] remove dke.f1tower
tag @e[type=minecraft:end_crystal] remove dke.firing
tag @e[type=minecraft:end_crystal] remove dke.charging
tag @a remove dke.f1ts
tag @a remove dke.f1t
kill @e[type=minecraft:marker,tag=dke.f1mark]
kill @e[type=minecraft:marker,tag=dke.f1rm]
kill @e[type=minecraft:marker,tag=dke.f1fh]
kill @e[type=minecraft:marker,tag=dke.f1fend]
kill @e[type=minecraft:marker,tag=dke.f1off]
kill @e[type=minecraft:marker,tag=dke.f1prm]
kill @e[type=minecraft:marker,tag=dke.f1pos]
