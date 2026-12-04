# Ultimate v140: ahora al superar la parte B. Ultimate v139: QTE superado: la espada sale del suelo y el jugador recibe una espada de diamante. Ejecutor: jugador (lo llama el mod). Forzar: /function dke:qte/sword_ok
tag @s remove dke.qs.p
scoreboard players set @s dke.qscd 0
scoreboard players set @s dke.qss 0
scoreboard players set @s dke.qst 0
execute as @e[type=minecraft:item_display,tag=dke.qs.l,limit=1] at @s run function dke:qte/sword_pull
give @s minecraft:diamond_sword
