# Ultimate v188 (huevo = block_display): golpe cuerpo a cuerpo a la interaccion o proyectil (#dke:projectile) junto al ojo: salta la animacion / ejecutor: servidor (si/run) / forzar: function dke:si/skip
execute as @e[type=minecraft:interaction,tag=dke.si.ei] if data entity @s attack run return run function dke:si/skip
execute as @e[type=minecraft:block_display,tag=dke.si.e] at @s if entity @e[type=#dke:projectile,distance=..2.6,limit=1] run return run function dke:si/skip
