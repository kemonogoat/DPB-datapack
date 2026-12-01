# Ultimate v171: tambien el golpe a la interaccion del ojo (dke.rfb) lanza la siguiente oleada
# Ultimate v157: descanso indefinido: si el shulker pierde vida con un jugador a 7 bloques o menos (cuerpo a cuerpo; las flechas van por el advancement) empieza la siguiente oleada (fb_go); si no, su vida se restaura. Si falta, se vuelve a crear / ejecutor: servidor (raid/run con $rt -2) / forzar: function dke:raid/fb_tick
execute as @e[type=minecraft:shulker,tag=dke.rfb,nbt=!{Health:1000.0f},limit=1] at @s if entity @a[distance=..7,gamemode=!spectator,limit=1] run return run function dke:raid/fb_go
execute as @e[type=minecraft:interaction,tag=dke.rfb] if data entity @s attack run return run function dke:raid/fb_go
execute unless entity @e[type=minecraft:shulker,tag=dke.rfb,limit=1] run function dke:raid/fb_spawn
execute as @e[type=minecraft:shulker,tag=dke.rfb] run data modify entity @s Health set value 1000.0f
execute if score 20tick trueEnding_clock matches 1 as @e[type=minecraft:shulker,tag=dke.rfb] at @s run particle minecraft:end_rod ~ ~1.5 ~ 0.6 0.6 0.6 0.03 8 force @a[distance=..160]
