# Ultimate v177: INVOCACION DE CRISTALES: la perla llega al cristal: estallido de end rod / ejecutor: marcador dke.smp / forzar: automatico
execute at @s run particle minecraft:end_rod ~ ~ ~ 0.2 0.2 0.2 0.3 40 force
execute at @s run particle minecraft:reverse_portal ~ ~ ~ 0.5 0.5 0.5 0.5 40 force
execute at @s run playsound minecraft:entity.player.teleport neutral @a ~ ~ ~ 4 1.3
kill @e[type=minecraft:item_display,tag=dke.smpd]
kill @s
