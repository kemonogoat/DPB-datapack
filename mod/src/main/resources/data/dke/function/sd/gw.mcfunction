# DPB mod 1.0.69: parte de SOUL DRILL y FURIOUS DRILL (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.23: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v133: usa rayos propios (sd/gw_start, 48 huecos) porque salen muchos. Antes v132: rayo de gateway en la grieta (dvx/gw_start): 20 de dano y quema a quien este en el. Ejecutor: punta de la grieta (en el suelo). Forzar: /function dke:force/soul_drill
function dke:sd/gw_start
# Ultimate v135: onda pequena en el suelo al encenderse. Forzar: /function dke:force/soul_drill
function dke:vfx/gr_2 {c:"[0.0,0.898,1.0]",s:1.4}
function dke:vfx/gr_3 {c:"[0.0,0.898,1.0]",s:1.1}
dpbvfx puff flame ~ ~0.5 ~ 0.2 0.2 0.2 0.25 30 1 FF8A2A
dpbvfx puff spark ~ ~1 ~ 0.1 2 0.1 0.05 20 1 FFA96A
playsound minecraft:block.end_portal_frame.fill hostile @a[distance=..48] ~ ~ ~ 2 0.6
playsound minecraft:item.firecharge.use hostile @a[distance=..48] ~ ~ ~ 1.5 0.6
execute as @a[distance=..1.8,gamemode=!spectator] at @s run function dke:sd/gw_hit
