# Ultimate v210: REGENERACION DEL TERRENO: fin de la copia ($bk 1 = hay copia) o de la limpieza (sin copia, se quita la carga forzada) / ejecutor: servidor / forzar: /function dke:rg/bk_start
execute if score $job dke.rg matches 1 run scoreboard players set $bk dke.rg 1
execute if score $job dke.rg matches 2 run scoreboard players set $bk dke.rg 0
execute if score $job dke.rg matches 2 in minecraft:the_end run forceload remove 416 -96 607 95
scoreboard players set $job dke.rg 0
