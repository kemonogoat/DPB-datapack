# Ultimate v135: la piramide se calienta de la punta hacia arriba: cada 50 ticks de taladro otra fila pasa a obsidiana llorosa y brilla. Ejecutor: global (sd/drill). Forzar: /function dke:force/soul_drill
execute if score $t dke.sd matches 50 as @e[type=minecraft:block_display,tag=dke.sd.l6] run data merge entity @s {block_state:{Name:"minecraft:crying_obsidian"},Glowing:1b,glow_color_override:10494192}
execute if score $t dke.sd matches 100 as @e[type=minecraft:block_display,tag=dke.sd.l5] run data merge entity @s {block_state:{Name:"minecraft:crying_obsidian"},Glowing:1b,glow_color_override:10494192}
execute if score $t dke.sd matches 150 as @e[type=minecraft:block_display,tag=dke.sd.l4] run data merge entity @s {block_state:{Name:"minecraft:crying_obsidian"},Glowing:1b,glow_color_override:10494192}
execute if score $t dke.sd matches 200 as @e[type=minecraft:block_display,tag=dke.sd.l3] run data merge entity @s {block_state:{Name:"minecraft:crying_obsidian"},Glowing:1b,glow_color_override:10494192}
execute if score $t dke.sd matches 250 as @e[type=minecraft:block_display,tag=dke.sd.l2] run data merge entity @s {block_state:{Name:"minecraft:crying_obsidian"},Glowing:1b,glow_color_override:10494192}
execute if score $t dke.sd matches 300 as @e[type=minecraft:block_display,tag=dke.sd.l1] run data merge entity @s {block_state:{Name:"minecraft:crying_obsidian"},Glowing:1b,glow_color_override:10494192}
execute if score $t dke.sd matches 350 as @e[type=minecraft:block_display,tag=dke.sd.l0] run data merge entity @s {block_state:{Name:"minecraft:crying_obsidian"},Glowing:1b,glow_color_override:10494192}
execute if score $t dke.sd matches 50 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:block.respawn_anchor.set_spawn hostile @a[distance=..64] ~ ~ ~ 1.5 0.5
execute if score $t dke.sd matches 100 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:block.respawn_anchor.set_spawn hostile @a[distance=..64] ~ ~ ~ 1.5 0.5
execute if score $t dke.sd matches 150 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:block.respawn_anchor.set_spawn hostile @a[distance=..64] ~ ~ ~ 1.5 0.5
execute if score $t dke.sd matches 200 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:block.respawn_anchor.set_spawn hostile @a[distance=..64] ~ ~ ~ 1.5 0.5
execute if score $t dke.sd matches 250 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:block.respawn_anchor.set_spawn hostile @a[distance=..64] ~ ~ ~ 1.5 0.5
execute if score $t dke.sd matches 300 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:block.respawn_anchor.set_spawn hostile @a[distance=..64] ~ ~ ~ 1.5 0.5
execute if score $t dke.sd matches 350 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:block.respawn_anchor.set_spawn hostile @a[distance=..64] ~ ~ ~ 1.5 0.5
