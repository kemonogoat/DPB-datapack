# Ultimate v146: la espada expulsada se clava en el suelo con la punta hacia abajo (hundida ~1 bloque), polvo y sonido. Queda 2 s (ebl/sb_stuck). Ejecutor: item_display dke.ebl.sbf. Forzar: /function dke:force/ender_blade y acertar el QTE
tag @s remove dke.ebl.sbf
tag @s add dke.ebl.sbs
scoreboard players set @s dke.ebx 0
scoreboard players set @s dke.eblL 45
execute at @s positioned over motion_blocking run tp @s ~ ~1.4 ~
data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{left_rotation:[0f,0f,-0.9239f,0.3827f],right_rotation:[0f,0f,0f,1f],scale:[3.5f,3.5f,3.5f],translation:[0f,0f,0f]}}
execute at @s run playsound minecraft:item.trident.hit_ground hostile @a[distance=..32] ~ ~ ~ 1.5 0.7
execute at @s run playsound minecraft:block.stone.break hostile @a[distance=..32] ~ ~ ~ 1 0.6
execute at @s run particle minecraft:block{block_state:"minecraft:end_stone"} ~ ~-1.4 ~ 0.5 0.1 0.5 0.1 25 force @a[distance=..64]
