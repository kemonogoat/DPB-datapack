# Ultimate v140: tambien al fallar cualquier parte de la cadena (reinicia qss/qst y quita el brillo). Ultimate v139: QTE fallado (o tiempo agotado): la espada sigue clavada; se puede volver a intentar en 2 s. Ejecutor: jugador (lo llama el mod). Forzar: /function dke:qte/sword_fail
tag @s remove dke.qs.p
scoreboard players set @s dke.qscd 40
playsound minecraft:block.anvil.land player @s ~ ~ ~ 0.4 0.5
execute as @e[type=minecraft:item_display,tag=dke.qs.l,limit=1] at @s run particle minecraft:smoke ~ ~-0.3 ~ 0.3 0.1 0.3 0.02 15 force
execute as @e[type=minecraft:item_display,tag=dke.qs.l,limit=1] run scoreboard players set $w dke.qs 4
scoreboard players set @s dke.qss 0
scoreboard players set @s dke.qst 0
execute as @e[type=minecraft:item_display,tag=dke.qs.l,limit=1] run data merge entity @s {Glowing:0b}
