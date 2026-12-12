# DPB mod 1.0.20: particulas de obsidiana cambiadas por polvo morado (la rueda ya no es de bloques) / ejecutor: igual que abajo / forzar: /function dke:force/eye_dash
# Ultimate v213: al salir se apaga el brillo de la carga / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
# Ultimate v211: EYE DASH: salida: spindash shot (dke:fx.edh.shot) y carrera (estado 4) / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
scoreboard players set @s dke.edh 4
scoreboard players set @s dke.edht 0
scoreboard players operation $i dke.edh = @s dke.edhi
execute as @e[type=minecraft:block_display,tag=dke.edh.d] if score @s dke.edhi = $i dke.edh run data merge entity @s {Glowing:0b}
playsound dke:fx.edh.shot hostile @a[distance=..96] ~ ~ ~ 1.5 1
particle minecraft:explosion ~ ~-1 ~ 0.5 0.3 0.5 0 3 force @a[distance=..96]
particle minecraft:dust{color:[0.6,0.25,1.0],scale:1.4} ~ ~-1.5 ~ 1 0.2 1 0.3 40 force @a[distance=..96]
