# Ultimate v216: FURIOUS EYE DASH: disparo de fire blaze hacia el cielo desde el magma: columna de fuego que dura 10 ticks (dke.edh.fc) / ejecutor: marcador dke.edh.mg (en la cara de arriba del bloque) / forzar: /function dke:force/furious_eye_dash
execute if entity @e[type=minecraft:marker,tag=dke.edh.fc,distance=..0.6,limit=1] run return 0
summon minecraft:marker ~ ~ ~ {Tags:["dke.edh.fc","dke.edh.fcn"]}
scoreboard players set @e[type=minecraft:marker,tag=dke.edh.fcn] dke.edht 10
tag @e[type=minecraft:marker,tag=dke.edh.fcn] remove dke.edh.fcn
particle minecraft:explosion ~ ~0.3 ~ 0 0 0 0 1 force @a[distance=..96]
particle minecraft:lava ~ ~0.3 ~ 0.3 0.1 0.3 0 10 force @a[distance=..96]
playsound minecraft:entity.blaze.shoot hostile @a[distance=..64] ~ ~ ~ 2 0.8
playsound minecraft:item.firecharge.use hostile @a[distance=..64] ~ ~ ~ 1.5 0.7
