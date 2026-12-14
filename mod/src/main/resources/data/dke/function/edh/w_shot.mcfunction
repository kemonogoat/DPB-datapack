# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# DPB mod 1.0.34: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.33: colores complementarios (morado -> 2EFF9B, blanco -> FF2E92; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.20: particulas de obsidiana cambiadas por polvo morado (la rueda ya no es de bloques) / ejecutor: igual que abajo / forzar: /function dke:force/eye_dash
# Ultimate v213: al salir se apaga el brillo de la carga / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
# Ultimate v211: EYE DASH: salida: spindash shot (dke:fx.edh.shot) y carrera (estado 4) / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
scoreboard players set @s dke.edh 4
scoreboard players set @s dke.edht 0
scoreboard players operation $i dke.edh = @s dke.edhi
execute as @e[type=minecraft:block_display,tag=dke.edh.d] if score @s dke.edhi = $i dke.edh run data merge entity @s {Glowing:0b}
playsound dke:fx.edh.shot hostile @a[distance=..96] ~ ~ ~ 1.5 1
dpbvfx puff boom ~ ~-1 ~ 0.5 0.3 0.5 0 3 1 FFD0A0
dpbvfx puff glow ~ ~-1.5 ~ 1 0.2 1 0.3 40 1.4 [0.18,1.0,0.608]
