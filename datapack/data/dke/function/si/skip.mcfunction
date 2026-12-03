# Ultimate v181: alguien golpeo o disparo al ojo: se salta la animacion y empieza la raid / ejecutor: servidor (si/hit_chk) / forzar: function dke:si/skip
execute as @e[type=minecraft:item_display,tag=dke.si.e] at @s run kill @e[type=#dke:projectile,distance=..4]
execute as @e[type=minecraft:item_display,tag=dke.si.e] at @s run function dke:si/boom_fx
function dke:si/finish
