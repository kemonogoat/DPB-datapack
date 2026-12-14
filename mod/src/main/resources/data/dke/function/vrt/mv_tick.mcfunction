# DPB mod 1.0.69: parte de VIRTUE V/H y FURIOUS VIRTUE (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 3DFF6E, blanco -> FF3DCF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.14: beacon lanzado de VIRTUE-V (y los 3 de FURIOUS VIRTUE-V) sin amagos: sale recto hacia el jugador en cuanto
# aparece (0,45 b/tick; furioso 0,9), como antes de la 1.0.6, con el pilar de luz del mod, rastro de fuego y explosion al
# tocar. Ejecutor: el display, en su posicion. Forzar: /function dke:force/virtue_v o furious_virtue_v
execute if entity @s[tag=!dke.vrv.fu] run tp @s ^ ^ ^0.45
execute if entity @s[tag=dke.vrv.fu] run tp @s ^ ^ ^0.9
scoreboard players add @s dke.hzang 1
dpbvfx pillar @s 3dff6e
execute positioned 0 ~ 0 unless entity @s[distance=..170] run return run kill @s
execute if entity @s[tag=!dke.vrv.fu] if score @s dke.hzang matches 520.. run return run kill @s
execute if entity @s[tag=dke.vrv.fu] if score @s dke.hzang matches 260.. run return run kill @s
function dke:f1/bm_fire
tag @a remove dke.f1bhit
execute positioned ~-1.5 -64 ~-1.5 as @a[dx=3,dy=400,dz=3,gamemode=!spectator,limit=1] at @s run function dke:vrt/mv_hit
execute if entity @a[tag=dke.f1bhit,limit=1] run kill @s
tag @a remove dke.f1bhit
