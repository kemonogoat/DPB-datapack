# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# DPB mod 1.0.34: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v216: FURIOUS EYE DASH: disparo de fire blaze hacia el cielo desde el magma: columna de fuego que dura 10 ticks (dke.edh.fc) / ejecutor: marcador dke.edh.mg (en la cara de arriba del bloque) / forzar: /function dke:force/furious_eye_dash
execute if entity @e[type=minecraft:marker,tag=dke.edh.fc,distance=..0.6,limit=1] run return 0
summon minecraft:marker ~ ~ ~ {Tags:["dke.edh.fc","dke.edh.fcn"]}
scoreboard players set @e[type=minecraft:marker,tag=dke.edh.fcn] dke.edht 10
tag @e[type=minecraft:marker,tag=dke.edh.fcn] remove dke.edh.fcn
# DPB mod 1.0.34: llamarada VFX del mod al pisar el magma (lines flare: 8 de alto, dura lo que la columna) / ejecutor: marcador dke.edh.mg / forzar: pisar el magma del FURIOUS EYE DASH (/dpbhook chest feye)
dpbvfx lines flare ~ ~0.5 ~ 8 1.3 FF5A00 14
playsound minecraft:entity.blaze.shoot hostile @a[distance=..64] ~ ~ ~ 2 0.8
playsound minecraft:item.firecharge.use hostile @a[distance=..64] ~ ~ ~ 1.5 0.7
