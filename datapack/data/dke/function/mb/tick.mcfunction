# Ultimate v90: ahora son item_display (magical fire charge de Illager Invasion). Ejecutor: igual que abajo. Forzar: /function dke:force/meteor_burst
# Ultimate v89 METEOR BURST (Prime, antes a23 de Chaos Prison): en curso ($mba >= 1). Ejecutor: global, cada tick desde p2/sched. Termina al explotar los 6 cargas, a los 10 s o si el dragon deja de existir. Forzar: /function dke:force/meteor_burst
scoreboard players add $mbt dke.mb 1
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.mb.mark] run return run function dke:mb/end
execute if score $mbt dke.mb matches 1 as @e[type=minecraft:ender_dragon,tag=dke.mb.mark,limit=1] at @s run function dke:mb/init
execute as @e[type=minecraft:item_display,tag=dke.mbfrag,tag=!dke.mbfl] at @s run function dke:mb/orbit
execute as @e[type=minecraft:item_display,tag=dke.mbfrag,tag=dke.mbfl] at @s run function dke:mb/fly
execute if score $mbt dke.mb matches 41 run function dke:mb/launch
execute if score $mbt dke.mb matches 51 run function dke:mb/launch
execute if score $mbt dke.mb matches 61 run function dke:mb/launch
execute if score $mbt dke.mb matches 71 run function dke:mb/launch
execute if score $mbt dke.mb matches 81 run function dke:mb/launch
execute if score $mbt dke.mb matches 91 run function dke:mb/launch
execute if score $mbt dke.mb matches 95.. unless entity @e[type=minecraft:item_display,tag=dke.mbfrag] run return run function dke:mb/end
execute if score $mbt dke.mb matches 200.. run function dke:mb/end
