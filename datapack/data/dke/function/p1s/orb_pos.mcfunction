# macro: a, b = angulos (grados), y = altura, r = radio
$execute as @e[type=minecraft:marker,tag=dke.p1tgt,limit=1] at @s positioned ~ ~$(y) ~ rotated $(a) 0 positioned ^ ^ ^$(r) run tp @e[type=minecraft:item_display,tag=dke.p1sh,limit=1] ~ ~ ~
$execute as @e[type=minecraft:marker,tag=dke.p1tgt,limit=1] at @s positioned ~ ~$(y) ~ rotated $(b) 0 positioned ^ ^ ^$(r) run tp @e[type=minecraft:item_display,tag=dke.p1ns,limit=1] ~ ~ ~
