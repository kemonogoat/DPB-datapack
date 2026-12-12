function dke:raid/i/c
data merge entity @s {DeathLootTable:"dke:evoker_totem"}
ride @s mount @n[type=minecraft:ravager,distance=..3,tag=dke.raider,tag=!dke.hr]
tag @n[type=minecraft:ravager,distance=..3,tag=dke.raider,tag=!dke.hr] add dke.hr
