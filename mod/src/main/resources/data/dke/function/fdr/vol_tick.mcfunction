# DPB mod 1.0.69: parte de FURIOUS DRILL (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FF7A1A, blanco -> 00E5FF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.23: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v200: vida del volcan: sube por capas (ticks 1/5/9/13), humo y brasas moradas en el crater, una carga magica cada 3 s (ticks 20..380 = 7) y a los 420 ticks se desmorona (fdr/vol_end) / ejecutor: marcador dke.fdr.v (compat/phase_tick) / forzar: /function dke:force/furious_drill
scoreboard players add @s dke.sdi 1
execute if score @s dke.sdi matches 1 run function dke:fdr/vol_l0
execute if score @s dke.sdi matches 5 run function dke:fdr/vol_l1
execute if score @s dke.sdi matches 9 run function dke:fdr/vol_l2
execute if score @s dke.sdi matches 13 run function dke:fdr/vol_l3
execute if score @s dke.sdi matches 1..13 run dpbvfx puff smoke ~ ~1 ~ 1.5 0.5 1.5 0.02 6 2 505050
execute if score @s dke.sdi matches 14.. run dpbvfx puff smoke ~ ~4.2 ~ 0.3 0.2 0.3 0.04 2 1.2 2A2A2A
execute if score @s dke.sdi matches 14.. run dpbvfx puff glow ~ ~4 ~ 0.4 0.3 0.4 0 2 1.6 [0.902,0.431,0.0902]
execute if score @s dke.sdi matches 14.. if predicate dke:chance40 run dpbvfx puff soul ~ ~4 ~ 0.3 0.1 0.3 0.05 2 1 3FD0FF
scoreboard players operation $m dke.sd = @s dke.sdi
scoreboard players operation $m dke.sd %= $60 dke.sd
execute if score $m dke.sd matches 20 if score @s dke.sdi matches ..400 run function dke:fdr/vol_shot
execute if score $m dke.sd matches 5 if score @s dke.sdi matches 60..400 run playsound minecraft:block.lava.pop hostile @a[distance=..48] ~ ~4 ~ 2 0.5
execute if score @s dke.sdi matches 420.. run function dke:fdr/vol_end
