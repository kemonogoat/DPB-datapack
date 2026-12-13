# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v190: los trims entran en el ojo y desaparecen / ejecutor: servidor (s3 tick 205) / forzar: automatico
execute at @e[type=minecraft:marker,tag=dke.cpc,limit=1] run dpbvfx shape spark 1 0 FFFFFF 0,0,0,0.2,0.2,0.2,0.25,60
execute at @e[type=minecraft:marker,tag=dke.cpc,limit=1] run dpbvfx shape spark 1 0 A0E8FF 0,0,0,0.8,0.8,0.8,0.1,30
execute at @e[type=minecraft:marker,tag=dke.cpc,limit=1] run playsound minecraft:block.amethyst_block.break hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.6 0.5
execute at @e[type=minecraft:marker,tag=dke.cpc,limit=1] run playsound minecraft:block.beacon.power_select hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.6 0.5
kill @e[type=minecraft:item_display,tag=dke.cptr]
