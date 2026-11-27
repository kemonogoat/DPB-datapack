# Ultimate v129: centro del suelo de obsidiana: dibuja las grietas cada 2 ticks y las encoge junto al suelo. Ejecutor: marcador dke.fbl.z (compat/phase_tick). Forzar: /function dke:force/furious_blast
scoreboard players add @s dke.fbl 1
scoreboard players operation $fm dke.fbl = @s dke.fbl
scoreboard players operation $fm dke.fbl %= $2 dke.lzr
execute if score @s dke.fbl matches ..140 if score $fm dke.fbl matches 0 run function dke:fbl/ck_4
execute if score @s dke.fbl matches 141..144 run function dke:fbl/ck_3
execute if score @s dke.fbl matches 145..148 run function dke:fbl/ck_2
execute if score @s dke.fbl matches 149..152 run function dke:fbl/ck_1
execute if score @s dke.fbl matches 141 run playsound minecraft:block.respawn_anchor.deplete hostile @a[distance=..48] ~ ~ ~ 1 1.4
execute if score @s dke.fbl matches 153.. run kill @s
