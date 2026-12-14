# DPB mod 1.0.69: parte de OMNI-TRIDENT / CORONA SHOTGUN (Prime)
# Pasaron los 5 s de electricidad: desaparecen todos los tridentes (azules y dorado) y cables, y el ciclo vuelve a empezar ($ocyc ciclos en total)
# efecto de humo al desaparecer (cuerpo del tridente)
execute if score $cs dke.omt matches 0 as @e[type=minecraft:item_display,tag=dke.omt.b] at @s run particle minecraft:poof ^ ^ ^-1.2 0.3 0.3 0.8 0.05 25 force @a[distance=..96]
execute if score $cs dke.omt matches 0 as @e[type=minecraft:item_display,tag=dke.omt.g] at @s run particle minecraft:poof ^ ^ ^-1.2 0.3 0.3 0.8 0.05 25 force @a[distance=..96]
# DPB mod 1.0.33: CORONA SHOTGUN: cada tridente se deshace en lineas que convergen (lines implode) en vez de humo. Ejecutor: tridentes. Forzar: /dpb attack corona_shotgun
execute if score $cs dke.omt matches 1 as @e[type=minecraft:item_display,tag=dke.omt.b] at @s run dpbvfx lines implode ^ ^ ^-1.2 3 0 FFC23D 10
kill @e[type=minecraft:item_display,tag=dke.omt.b]
kill @e[type=minecraft:item_display,tag=dke.omt.g]
kill @e[type=minecraft:marker,tag=dke.omt.gt]
kill @e[type=minecraft:marker,tag=dke.omt.cb]
kill @e[type=minecraft:marker,tag=dke.omt.cpt]
kill @e[type=minecraft:creeper,tag=dke.omt.cre]
scoreboard players set @a dke.omt 0
scoreboard players add $cy dke.omt 1
execute if score $cs dke.omt matches 0 if score $cy dke.omt >= $ocyc dke.omt run return run function dke:omt/end
# v255: Corona Shotgun se repite siempre 3 veces
execute if score $cs dke.omt matches 1 if score $cy dke.omt matches 3.. run return run function dke:omt/end
scoreboard players set $ph dke.omt 2
scoreboard players set $nt dke.omt 0
scoreboard players set $w dke.omt 40
scoreboard players set $et dke.omt 0
scoreboard players set $lethal dke.omt 0
execute if score $cs dke.omt matches 1 run scoreboard players set $ph dke.omt 7
