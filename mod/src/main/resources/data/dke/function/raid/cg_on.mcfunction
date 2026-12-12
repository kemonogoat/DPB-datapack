# Ultimate v175: jaula de obsidiana (3x3x3, solo en aire) sobre cada cristal de torre de Set of Fools; quedan invulnerables hasta liberar al wither / ejecutor: servidor (raid/start) / forzar: function dke:raid/cg_on
scoreboard players set $cv dke.raid 0
execute as @e[type=minecraft:end_crystal,tag=dke.p1c] at @s if loaded ~ ~ ~ run fill ~-1 ~ ~-1 ~1 ~2 ~1 minecraft:obsidian replace #minecraft:air
execute as @e[type=minecraft:end_crystal,tag=dke.p1c] at @s run particle minecraft:block{block_state:"minecraft:obsidian"} ~ ~1 ~ 1 1 1 0 60 force
