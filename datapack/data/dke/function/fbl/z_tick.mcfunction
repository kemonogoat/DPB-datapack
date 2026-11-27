# Ultimate v130: grietas segun la forma (dke.fbl.v1..4). Antes v129: centro del suelo de obsidiana: dibuja las grietas cada 2 ticks y las encoge junto al suelo. Ejecutor: marcador dke.fbl.z (compat/phase_tick). Forzar: /function dke:force/furious_blast
scoreboard players add @s dke.fbl 1
scoreboard players operation $fm dke.fbl = @s dke.fbl
scoreboard players operation $fm dke.fbl %= $2 dke.lzr
execute if score @s dke.fbl matches ..140 if score $fm dke.fbl matches 0 if entity @s[tag=dke.fbl.v1] run function dke:fbl/ck_1_4
execute if score @s dke.fbl matches ..140 if score $fm dke.fbl matches 0 if entity @s[tag=dke.fbl.v2] run function dke:fbl/ck_2_4
execute if score @s dke.fbl matches ..140 if score $fm dke.fbl matches 0 if entity @s[tag=dke.fbl.v3] run function dke:fbl/ck_3_4
execute if score @s dke.fbl matches ..140 if score $fm dke.fbl matches 0 if entity @s[tag=dke.fbl.v4] run function dke:fbl/ck_4_4
execute if score @s dke.fbl matches 141..144 if entity @s[tag=dke.fbl.v1] run function dke:fbl/ck_1_3
execute if score @s dke.fbl matches 141..144 if entity @s[tag=dke.fbl.v2] run function dke:fbl/ck_2_3
execute if score @s dke.fbl matches 141..144 if entity @s[tag=dke.fbl.v3] run function dke:fbl/ck_3_3
execute if score @s dke.fbl matches 141..144 if entity @s[tag=dke.fbl.v4] run function dke:fbl/ck_4_3
execute if score @s dke.fbl matches 145..148 if entity @s[tag=dke.fbl.v1] run function dke:fbl/ck_1_2
execute if score @s dke.fbl matches 145..148 if entity @s[tag=dke.fbl.v2] run function dke:fbl/ck_2_2
execute if score @s dke.fbl matches 145..148 if entity @s[tag=dke.fbl.v3] run function dke:fbl/ck_3_2
execute if score @s dke.fbl matches 145..148 if entity @s[tag=dke.fbl.v4] run function dke:fbl/ck_4_2
execute if score @s dke.fbl matches 149..152 if entity @s[tag=dke.fbl.v1] run function dke:fbl/ck_1_1
execute if score @s dke.fbl matches 149..152 if entity @s[tag=dke.fbl.v2] run function dke:fbl/ck_2_1
execute if score @s dke.fbl matches 149..152 if entity @s[tag=dke.fbl.v3] run function dke:fbl/ck_3_1
execute if score @s dke.fbl matches 149..152 if entity @s[tag=dke.fbl.v4] run function dke:fbl/ck_4_1
execute if score @s dke.fbl matches 141 run playsound minecraft:block.respawn_anchor.deplete hostile @a[distance=..48] ~ ~ ~ 1 1.4
execute if score @s dke.fbl matches 153.. run kill @s
