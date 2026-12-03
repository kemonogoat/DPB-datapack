# Ultimate v182: la perla desaparece con el sonido del ojo de ender que se rompe; con las 4 empieza la animacion / ejecutor: perla dke.si.pl / forzar: automatico
particle minecraft:item{item:{id:"minecraft:ender_pearl",count:1}} ~ ~ ~ 0.12 0.12 0.12 0.08 14 force
particle minecraft:portal ~ ~ ~ 0.2 0.3 0.2 0.8 30 force
playsound minecraft:entity.ender_eye.death neutral @a ~ ~ ~ 1.5 1
kill @s
execute unless entity @e[type=minecraft:item_display,tag=dke.si.pl,limit=1] run function dke:si/start
