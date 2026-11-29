# Ultimate v160: macro: lleva el item al punto a 30 bloques del ojo en direccion a su mob, a la altura y / ejecutor: item dke.p1sh o dke.p1ns / forzar: automatico (ex_go)
$execute if entity @s[tag=dke.p1sh] at @e[type=minecraft:item_display,tag=dke.p1star,limit=1] facing entity @e[type=minecraft:warden,tag=dke.p1wd,limit=1] feet rotated ~ 0 positioned ^ ^ ^30 run tp @s ~ $(y) ~
$execute if entity @s[tag=dke.p1ns] at @e[type=minecraft:item_display,tag=dke.p1star,limit=1] facing entity @e[type=minecraft:wither,tag=dke.p1wt,limit=1] feet rotated ~ 0 positioned ^ ^ ^30 run tp @s ~ $(y) ~
