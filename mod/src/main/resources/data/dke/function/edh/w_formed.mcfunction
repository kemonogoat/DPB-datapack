# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# DPB mod 1.0.34: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.33: colores complementarios (morado -> 2EFF9B, blanco -> FF2E92; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.20: particulas de obsidiana cambiadas por polvo morado (la rueda ya no es de bloques) / ejecutor: igual que abajo / forzar: /function dke:force/eye_dash
# Ultimate v214: solo desaparece el ojo de esta rueda / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
# Ultimate v211: EYE DASH: rueda formada: el ojo desaparece en un destello, los cuadrados siguen a la rueda sin retraso y empieza la carga (estado 2) / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
scoreboard players operation $i dke.edh = @s dke.edhi
execute as @e[type=minecraft:block_display,tag=dke.edh.d] if score @s dke.edhi = $i dke.edh run data merge entity @s {teleport_duration:1}
execute as @e[type=minecraft:item_display,tag=dke.edh.e,tag=dke.edh.ef] if score @s dke.edhi = $i dke.edh run kill @s
dpbvfx puff glow ~ ~ ~ 1.5 1.5 1.5 0.2 60 1.2 [0.18,1.0,0.608]
dpbvfx puff flash ~ ~ ~ 0 0 0 0 1 1 FFFFFF
playsound minecraft:entity.ender_eye.death hostile @a[distance=..64] ~ ~ ~ 2 0.6
scoreboard players set @s dke.edh 2
scoreboard players set @s dke.edht 0
function dke:edh/w_chg0
