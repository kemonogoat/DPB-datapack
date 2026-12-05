# Ultimate v207: cuenta atras del agujero de lava: a los 400 ticks devuelve el bloque guardado en y=2 y limpia la copia / ejecutor: marker dke.fdk.rb (compat/phase_tick) / forzar: /function dke:force/furious_disk
scoreboard players remove @s dke.fdk 1
execute if score @s dke.fdk matches 1.. run return 0
clone ~ 2 ~ ~ 2 ~ ~ ~ ~
setblock ~ 2 ~ minecraft:air
particle minecraft:smoke ~ ~0.6 ~ 0.3 0.1 0.3 0.01 6 force @a[distance=..64]
playsound minecraft:block.stone.place block @a[distance=..32] ~ ~ ~ 1 0.8
kill @s
