# DPB mod 1.0.69: parte de FURIOUS HYPERCHARGE (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FFE14D, blanco -> 4D6BFF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# fase 2: grids + cadena de ataques + ghasts
# un ghast cada vez; al terminar el anterior suelta otro
execute if score $hcg dke.hc matches 1 unless entity @e[type=minecraft:ghast,tag=dke.hcg,limit=1] as @e[type=minecraft:ender_dragon,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:hc/gdrop
execute if score $hcd dke.hc matches 1.. run scoreboard players remove $hcd dke.hc 1
execute if score $hcd dke.hc matches 0 run function dke:hc/chain
# flash en los cuadros marcados (cada 4 ticks)
scoreboard players add $hcq dke.hc 1
scoreboard players operation $hcq4 dke.hc = $hcq dke.hc
scoreboard players operation $hcq4 dke.hc %= $4 dke.hc
execute if score $hcq4 dke.hc matches 0 as @e[type=minecraft:marker,tag=dke.egf] at @s run dpbvfx puff flash ~ ~ ~ 0 0 0 0 1 1 8B9FFF
