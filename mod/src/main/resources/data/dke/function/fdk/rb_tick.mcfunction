# DPB mod 1.0.69: parte de FURIOUS DISK (Prime)
# Ultimate v207 / DPB mod 1.0.6: cuenta atras del agujero de lava (el bloque lo devuelve el mod, TempBlocks, a los 300 ticks) / ejecutor: marker dke.fdk.rb (compat/phase_tick) / forzar: /function dke:force/furious_disk
scoreboard players remove @s dke.fdk 1
execute if score @s dke.fdk matches 1.. run return 0
particle minecraft:smoke ~ ~0.6 ~ 0.3 0.1 0.3 0.01 6 force @a[distance=..64]
kill @s
