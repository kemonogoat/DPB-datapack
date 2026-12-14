# DPB mod 1.0.69: parte de SOUL DRILL y FURIOUS DRILL (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.23: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v135: bloque despedido: vuela hacia fuera girando en espiral 14 ticks y estalla en particulas. Ejecutor: block_display dke.sd.x (compat/phase_tick). Forzar: /function dke:force/soul_drill
scoreboard players add @s dke.sdi 1
execute at @s run tp @s ^ ^ ^0.7 ~9 ~
dpbvfx puff glow ~ ~ ~ 0.1 0.1 0.1 0 1 1.5 [0.0,0.898,1.0]
execute if score @s dke.sdi matches 14.. run dpbvfx puff shard ~ ~ ~ 0.5 0.5 0.5 0 10 1 00343A
execute if score @s dke.sdi matches 14.. run dpbvfx puff portal ~ ~ ~ 0.3 0.3 0.3 0.2 8 1 00E5FF
execute if score @s dke.sdi matches 14.. if predicate dke:chance40 run playsound minecraft:block.glass.break hostile @a[distance=..64] ~ ~ ~ 0.6 0.6
execute if score @s dke.sdi matches 14.. run kill @s
