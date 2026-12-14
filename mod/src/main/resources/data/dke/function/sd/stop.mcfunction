# DPB mod 1.0.69: parte de SOUL DRILL y FURIOUS DRILL (Prime)
# DPB mod 1.0.23: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v133: particulas en cada bloque real. Antes v132: termina SOUL DRILL (fin de los 20 s, o desde fuera: futuro QTE). La piramide se deshace y el suelo vuelve a end stone en 6-8 s. Ejecutor: cualquiera. Forzar el fin: /function dke:sd/stop
# Ultimate v135: los bloques salen despedidos en espiral hacia fuera y estallan (sd/x_tick); se para el sonido del taladro. Forzar: /function dke:force/soul_drill
execute as @e[type=minecraft:block_display,tag=dke.sd.b] at @s facing entity @e[type=minecraft:marker,tag=dke.sd.c,limit=1] feet run tp @s ~ ~ ~ ~160 ~-25
scoreboard players set @e[type=minecraft:block_display,tag=dke.sd.b] dke.sdi 0
tag @e[type=minecraft:block_display,tag=dke.sd.b] add dke.sd.x
tag @e[type=minecraft:block_display,tag=dke.sd.x] remove dke.sd.b
stopsound @a hostile dke:fx.sd.drill
# Ultimate v201: cancela la espera de salto de FURIOUS DRILL / ejecutor: cualquiera / forzar: /function dke:sd/stop
scoreboard players set $jw dke.sd 0
scoreboard players set $kw dke.sd 0
# Ultimate v204: quita la posicion guardada del salto / forzar: /function dke:force/furious_drill
kill @e[type=minecraft:marker,tag=dke.fdr.rt]
# Ultimate v193: corta tambien el terremoto agudo del taladro / ejecutor: cualquiera / forzar: /function dke:sd/stop
stopsound @a hostile dke:fx.earthquake
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run dpbvfx puff soul ~ ~-3 ~ 1.5 2 1.5 0.05 40 1 3FD0FF
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:block.glass.break hostile @a[distance=..96] ~ ~ ~ 3 0.5
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:block.amethyst_block.break hostile @a[distance=..96] ~ ~ ~ 3 0.5
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:entity.generic.explode hostile @a[distance=..96] ~ ~ ~ 1.5 0.8
execute as @e[type=minecraft:marker,tag=dke.sd.fb,tag=!dke.sd.e] store result score @s dke.sd run random value 120..160
tag @e[type=minecraft:marker,tag=dke.sd.fb] add dke.sd.e
# Ultimate v200: FURIOUS DRILL: queda el volcan de obsidiana donde termino el taladro (fdr/vol_start) / ejecutor: cualquiera / forzar: /function dke:force/furious_drill
execute if score $fur dke.sd matches 1 at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] run function dke:fdr/vol_start
scoreboard players set $fur dke.sd 0
kill @e[type=minecraft:block_display,tag=dke.sd.b]
kill @e[type=minecraft:marker,tag=dke.sd.c]
kill @e[type=minecraft:marker,tag=dke.sd.a]
kill @e[type=minecraft:marker,tag=dke.sd.s]
kill @e[type=minecraft:marker,tag=dke.sd.g]
kill @e[type=minecraft:marker,tag=dke.sd.k]
kill @e[type=minecraft:marker,tag=dke.sd.pt]
execute as @e[type=minecraft:ender_dragon,tag=dke.sd.mark] run tag @s remove trueEnding_inattack
tag @e[type=minecraft:ender_dragon,tag=dke.sd.mark] remove dke.sd.mark
tag @a remove dke.sd.t
scoreboard players set $act dke.sd 0
scoreboard players set $ph dke.sd 0
scoreboard players set $t dke.sd 0
