# Ultimate v210: REGENERACION DEL TERRENO: empieza la copia de la arena (x/z -96..95, y 40..127) a x+512 (zona vacia del End, forzada a cargar) / ejecutor: servidor / forzar: /function dke:rg/bk_start
scoreboard players set $job dke.rg 1
scoreboard players set $cell dke.rg 0
execute in minecraft:the_end run forceload add 416 -96 607 95
