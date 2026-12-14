# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# DPB mod 1.0.34: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.33: colores complementarios (morado -> 2EFF9B, blanco -> FF2E92; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.20: particulas de obsidiana cambiadas por polvo morado (la rueda ya no es de bloques) / ejecutor: igual que abajo / forzar: /function dke:force/eye_dash
# Ultimate v211: EYE DASH: rotura de una rueda: trozos de obsidiana y sonido / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
execute at @s run dpbvfx puff glow ~ ~ ~ 1.2 1.2 1.2 0.3 60 1.4 [0.18,1.0,0.608]
execute at @s run dpbvfx puff glow ~ ~ ~ 1.2 1.2 1.2 0.3 40 1.2 [0.18,1.0,0.608]
execute at @s run dpbvfx puff boom ~ ~ ~ 0.5 0.5 0.5 0 2 1 FFD0A0
execute at @s run playsound minecraft:item.mace.smash_ground_heavy hostile @a[distance=..64] ~ ~ ~ 1.5 0.7
execute at @s run playsound minecraft:item.shield.break hostile @a[distance=..64] ~ ~ ~ 2 0.6
