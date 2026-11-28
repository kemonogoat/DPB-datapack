# Ultimate v145: animacion de la espada bloqueada: tick 1 entra (3 ticks); tick 4 choque (chispas, sonido); tick 5 rebota hacia fuera; ticks 8..11 tiembla; luego dtick la borra. Ejecutor: item_display dke.ebl.sb, en su posicion. Forzar: /function dke:force/ender_blade y acertar el QTE
scoreboard players add @s dke.ebx 1
execute if score @s dke.ebx matches 1 run tp @s ~ ~ ~ 0 0
execute if score @s dke.ebx matches 4 run particle minecraft:electric_spark ~ ~0.3 ~ 0.6 0.3 0.6 0.9 40 force @a[distance=..64]
execute if score @s dke.ebx matches 4 run particle minecraft:crit ~ ~0.3 ~ 0.5 0.3 0.5 0.6 25 force @a[distance=..64]
execute if score @s dke.ebx matches 4 run particle minecraft:flash ~ ~0.3 ~ 0 0 0 0 1 force @a[distance=..64]
execute if score @s dke.ebx matches 4 run playsound minecraft:block.anvil.land hostile @a[distance=..32] ~ ~ ~ 0.8 1.8
execute if score @s dke.ebx matches 4 run data merge entity @s {teleport_duration:3}
execute if score @s dke.ebx matches 5 if entity @s[tag=dke.ebl.sbl] run tp @s ~0.6 ~0.2 ~-0.6 -12 0
execute if score @s dke.ebx matches 5 if entity @s[tag=dke.ebl.sbr] run tp @s ~-0.6 ~0.2 ~-0.6 12 0
execute if score @s dke.ebx matches 8 run data merge entity @s {teleport_duration:1}
execute if score @s dke.ebx matches 8 run tp @s ~ ~ ~ ~4 ~
execute if score @s dke.ebx matches 9 run tp @s ~ ~ ~ ~-8 ~
execute if score @s dke.ebx matches 10 run tp @s ~ ~ ~ ~6 ~
execute if score @s dke.ebx matches 11 run tp @s ~ ~ ~ ~-2 ~
execute if score @s dke.ebx matches 12.. run particle minecraft:reverse_portal ~ ~ ~ 0.8 0.2 0.8 0.02 4 force @a[distance=..64]
