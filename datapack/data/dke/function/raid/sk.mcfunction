# Ultimate v155: ademas pone el rayo de particulas y el sonido de aparicion (sp_fx) en el mob nuevo / ejecutor: posicion de aparicion / forzar: function dke:raid/sk {id:"minecraft:zombie",v:"plain"}
# macro: id, v. Se crea SIN NBT (asi recibe su equipo y propiedades normales). Sobre el vacio (y<=8) -> y=66. Si queda como raider, $ok = 1
$summon $(id) ~ ~ ~
$execute as @n[type=$(id),distance=..3,tag=!dke.raider,y=-64,dy=8] at @s run tp @s ~ 66 ~
$execute as @n[type=$(id),distance=..3,tag=!dke.raider] run function dke:raid/i/$(v)
$execute as @n[type=$(id),distance=..3,tag=dke.raider,tag=!dke.geared] run function dke:raid/i/gear
$execute as @n[type=$(id),distance=..3,tag=dke.raider,tag=!dke.rfx] at @s run function dke:raid/sp_fx
$execute if entity @n[type=$(id),distance=..3,tag=dke.raider] run scoreboard players set $ok dke.raid 1
