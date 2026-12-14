# DPB mod 1.0.69: parte de SOUL DRILL y FURIOUS DRILL (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.23: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v135: vida del trozo que tiembla: sube 4 ticks, baja 4 y desaparece. Ejecutor: block_display dke.sd.q (compat/phase_tick). Forzar: /function dke:force/soul_drill
scoreboard players add @s dke.sdi 1
execute if score @s dke.sdi matches 1 run tp @s ~ ~0.25 ~
execute if score @s dke.sdi matches 2 run tp @s ~ ~0.2 ~
execute if score @s dke.sdi matches 3 run tp @s ~ ~0.12 ~
execute if score @s dke.sdi matches 4 run tp @s ~ ~0.05 ~
execute if score @s dke.sdi matches 5 run tp @s ~ ~-0.05 ~
execute if score @s dke.sdi matches 6 run tp @s ~ ~-0.12 ~
execute if score @s dke.sdi matches 7 run tp @s ~ ~-0.2 ~
execute if score @s dke.sdi matches 8 run tp @s ~ ~-0.25 ~
execute if score @s dke.sdi matches 8 run dpbvfx puff shard ~ ~0.2 ~ 0.3 0 0.3 0 4 1 FFA96A
execute if score @s dke.sdi matches 9.. run kill @s
