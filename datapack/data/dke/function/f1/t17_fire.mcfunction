# Sonic boom hacia arriba desde el suelo en la marca
execute at @e[type=minecraft:marker,tag=dke.f1mark,limit=1] positioned over motion_blocking positioned ~ ~0.3 ~ rotated 0 -90 run function dke:f1/sonic_start
kill @e[type=minecraft:marker,tag=dke.f1mark]
tag @a remove dke.f1ts
