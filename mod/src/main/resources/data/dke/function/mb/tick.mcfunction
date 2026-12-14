# DPB mod 1.0.69: parte de METEOR BURST (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FF7A1A, blanco -> 00E5FF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v90: ahora son item_display (magical fire charge de Illager Invasion). Ejecutor: igual que abajo. Forzar: /function dke:force/meteor_burst
# Ultimate v89 METEOR BURST (Prime, antes a23 de Chaos Prison): en curso ($mba >= 1). Ejecutor: global, cada tick desde p2/sched. Termina al explotar los 6 cargas, a los 10 s o si el dragon deja de existir. Forzar: /function dke:force/meteor_burst
scoreboard players add $mbt dke.mb 1
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.mb.mark,limit=1] run return run function dke:mb/end
execute if score $mbt dke.mb matches 1 as @e[type=minecraft:ender_dragon,tag=dke.mb.mark,limit=1] at @s run function dke:mb/init
execute as @e[type=minecraft:item_display,tag=dke.mbfrag,tag=!dke.mbfl] at @s run function dke:mb/orbit
execute as @e[type=minecraft:item_display,tag=dke.mbfrag,tag=dke.mbfl] at @s run function dke:mb/fly
# Ultimate v120: anillo de la orbita cada 4 ticks. Forzar: /function dke:force/meteor_burst
scoreboard players operation $mq dke.mb = $mbt dke.mb
scoreboard players set $4 dke.mb 4
scoreboard players operation $mq dke.mb %= $4 dke.mb
execute if score $mq dke.mb matches 0 if entity @e[type=minecraft:item_display,tag=dke.mbfrag,tag=!dke.mbfl,limit=1] as @e[type=minecraft:ender_dragon,tag=dke.mb.mark,limit=1] at @s run function dke:vfx/ar_10 {c:"[0.902,0.431,0.0902]",s:1.0}
execute if score $mbt dke.mb matches 41 run function dke:mb/launch
execute if score $mbt dke.mb matches 51 run function dke:mb/launch
execute if score $mbt dke.mb matches 61 run function dke:mb/launch
execute if score $mbt dke.mb matches 71 run function dke:mb/launch
execute if score $mbt dke.mb matches 81 run function dke:mb/launch
execute if score $mbt dke.mb matches 91 run function dke:mb/launch
execute if score $mbt dke.mb matches 95.. unless entity @e[type=minecraft:item_display,tag=dke.mbfrag,limit=1] run return run function dke:mb/end
execute if score $mbt dke.mb matches 200.. run function dke:mb/end
