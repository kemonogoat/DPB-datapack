# Ultimate v133: usa rayos propios (sd/gw_start, 48 huecos) porque salen muchos. Antes v132: rayo de gateway en la grieta (dvx/gw_start): 20 de dano y quema a quien este en el. Ejecutor: punta de la grieta (en el suelo). Forzar: /function dke:force/soul_drill
function dke:sd/gw_start
# Ultimate v135: onda pequena en el suelo al encenderse. Forzar: /function dke:force/soul_drill
function dke:vfx/gr_2 {c:"[0.62,0.12,1.0]",s:1.4}
function dke:vfx/gr_3 {c:"[0.85,0.5,1.0]",s:1.1}
particle minecraft:flame ~ ~0.5 ~ 0.2 0.2 0.2 0.25 30 force @a[distance=..96]
particle minecraft:end_rod ~ ~1 ~ 0.1 2 0.1 0.05 20 force @a[distance=..96]
playsound minecraft:block.end_portal_frame.fill hostile @a[distance=..48] ~ ~ ~ 2 0.6
playsound minecraft:item.firecharge.use hostile @a[distance=..48] ~ ~ ~ 1.5 0.6
execute as @a[distance=..1.8,gamemode=!spectator] at @s run function dke:sd/gw_hit
