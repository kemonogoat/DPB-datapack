# Ultimate v175: quita la jaula de obsidiana de los cristales de torre y los hace vulnerables (con glow) / ejecutor: servidor (bs_free del wither, raid/victory) / forzar: function dke:raid/cg_off
scoreboard players set $cv dke.raid 1
execute as @e[type=minecraft:end_crystal,tag=dke.p1c] at @s if loaded ~ ~ ~ run fill ~-1 ~ ~-1 ~1 ~2 ~1 minecraft:air replace minecraft:obsidian
execute as @e[type=minecraft:end_crystal,tag=dke.p1c] run data merge entity @s {Invulnerable:0b,Glowing:1b}
execute as @e[type=minecraft:end_crystal,tag=dke.p1c] at @s run particle minecraft:block{block_state:"minecraft:obsidian"} ~ ~1 ~ 1 1 1 0 80 force
execute as @e[type=minecraft:end_crystal,tag=dke.p1c] at @s run playsound minecraft:block.glass.break block @a ~ ~ ~ 4 0.6
