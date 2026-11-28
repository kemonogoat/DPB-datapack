# Ultimate v142: tambien corta las esperas/reintentos (qss/qst). Ultimate v139: borra la espada de prueba (espada, interaccion y marcador de suelo) y libera a los jugadores. Ejecutor: cualquiera. Forzar: /function dke:qte/clear
kill @e[type=minecraft:item_display,tag=dke.qs]
kill @e[type=minecraft:interaction,tag=dke.qs]
kill @e[type=minecraft:marker,tag=dke.qs]
scoreboard players set $w dke.qs 0
tag @a remove dke.qs.p
scoreboard players set @a dke.qss 0
scoreboard players set @a dke.qst 0
