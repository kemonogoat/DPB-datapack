# DPB mod 1.0.69: parte de DIVE COMBO (Prime)
# Ultimate v110: el bloque toco el suelo: el structure_void que dejo el falling_block se cambia por magic fire de 1 bloque (si no lo dejo, se pone donde esta el bloque) + sonido fx.dive.ignite. Ejecutor: el item_display dke.dvid. Forzar: /function dke:force/dive_combo
scoreboard players set $lf dke.dva 0
execute store success score $lf dke.dva run fill ~-1 ~-1 ~-1 ~1 ~1 ~1 illagerinvasion:magic_fire replace minecraft:structure_void
execute if score $lf dke.dva matches 0 if block ~ ~ ~ #minecraft:replaceable run setblock ~ ~ ~ illagerinvasion:magic_fire
particle minecraft:witch ~ ~0.3 ~ 0.2 0.1 0.2 0 4 force @a[distance=..64]
particle minecraft:block{block_state:"minecraft:end_stone"} ~ ~0.3 ~ 0.4 0.2 0.4 0 12 force @a[distance=..64]
playsound dke:fx.dive.ignite hostile @a[distance=..24] ~ ~ ~ 1 1
kill @s
