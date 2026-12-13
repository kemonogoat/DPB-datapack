# macro: id, v, lx, dd, k. Si ese cristal concreto no existe: cualquier cristal dke.sof al azar
$execute as @e[type=minecraft:end_crystal,tag=dke.sof,sort=random,limit=1] at @s positioned 0.0 ~ 0.0 facing entity @s feet rotated ~ 0 positioned ^$(lx) ^ ^$(dd) positioned over motion_blocking_no_leaves run function dke:raid/sk {id:"$(id)",v:"$(v)"}
