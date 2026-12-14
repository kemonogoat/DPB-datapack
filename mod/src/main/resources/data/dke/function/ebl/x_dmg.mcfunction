# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# Ultimate v143: quita 40 HP al dragon (por el dueno del hacha si existe). Ejecutor: dragon. Forzar: /execute as @n[type=ender_dragon] run function dke:ebl/x_dmg
execute store result score $h0 dke.ebx run dpbhook dget health 100
execute if entity @p[tag=dke.ebl.ow] run damage @s 40 minecraft:player_attack by @p[tag=dke.ebl.ow]
execute unless entity @p[tag=dke.ebl.ow] run damage @s 40 minecraft:player_attack
execute if entity @s[nbt={Invulnerable:1b}] run return 0
execute unless score @s dke.phase matches 3 run return 0
execute store result score $h1 dke.ebx run dpbhook dget health 100
scoreboard players operation $tg dke.ebx = $h0 dke.ebx
scoreboard players remove $tg dke.ebx 4000
execute if score $tg dke.ebx matches ..99 run scoreboard players set $tg dke.ebx 100
execute if score $h1 dke.ebx > $tg dke.ebx store result entity @s Health float 0.01 run scoreboard players get $tg dke.ebx
