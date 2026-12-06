# Ultimate v211: EYE DASH: salida: spindash shot (dke:fx.edh.shot) y carrera (estado 4) / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
scoreboard players set @s dke.edh 4
scoreboard players set @s dke.edht 0
playsound dke:fx.edh.shot hostile @a[distance=..96] ~ ~ ~ 1.5 1
particle minecraft:explosion ~ ~-1 ~ 0.5 0.3 0.5 0 3 force @a[distance=..96]
particle minecraft:block{block_state:"minecraft:obsidian"} ~ ~-1.5 ~ 1 0.2 1 0.3 40 force @a[distance=..96]
