# ejecutor: Chimera. Gira hacia el punto bloqueado y orienta la mano (item_display dke.cr.h) hacia el
execute at @s facing entity @e[type=minecraft:marker,tag=dke.cb.lk,limit=1] feet run tp @s ~ ~ ~ ~ ~
execute at @s positioned ~ ~1.2 ~ facing entity @e[type=minecraft:marker,tag=dke.cb.lk,limit=1] feet as @n[type=minecraft:item_display,tag=dke.cr.h,distance=..4] run tp @s ^ ^ ^0.9 ~ ~
