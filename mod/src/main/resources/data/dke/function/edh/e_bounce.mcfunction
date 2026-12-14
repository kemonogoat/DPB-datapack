# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# DPB mod 1.0.34: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.33: colores complementarios (morado -> 2EFF9B, blanco -> FF2E92; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.20: particulas de obsidiana cambiadas por polvo morado (la rueda ya no es de bloques) / ejecutor: igual que abajo / forzar: /function dke:force/eye_dash
# Ultimate v213: al tocar el suelo el ojo deja de avanzar (velocidad horizontal 0): los rebotes son solo hacia arriba, donde esta el jugador / ejecutor: ojo dke.edh.e / forzar: /function dke:force/eye_dash
# Ultimate v212: tras cada rebote conserva solo el 35 % de la velocidad horizontal (se queda cerca del jugador) / ejecutor: ojo dke.edh.e / forzar: /function dke:force/eye_dash
# Ultimate v211: EYE DASH: rebote del ojo: deshace el paso vertical, vuelve hacia arriba con el 55 % y frena en horizontal (60 %); al tercer toque se detiene (2 rebotes) / ejecutor: ojo dke.edh.e / forzar: /function dke:force/eye_dash
scoreboard players operation @s dke.fmy -= @s dke.fmvy
execute store result entity @s Pos[1] double 0.01 run scoreboard players get @s dke.fmy
scoreboard players operation @s dke.fmvy *= #m55 dke.edh
scoreboard players operation @s dke.fmvy /= #100 dke.edh
scoreboard players set @s dke.fmvx 0
scoreboard players set @s dke.fmvz 0
scoreboard players add @s dke.edh 1
execute at @s run playsound minecraft:block.amethyst_block.hit hostile @a[distance=..64] ~ ~ ~ 2 0.6
execute at @s run playsound minecraft:entity.ender_eye.death hostile @a[distance=..64] ~ ~ ~ 1 1.4
execute at @s run dpbvfx puff glow ~ ~ ~ 0.3 0.1 0.3 0.1 12 1.4 [0.18,1.0,0.608]
execute if score @s dke.edh matches 3.. at @s run function dke:edh/e_stop
