# Ultimate v210: REGENERACION DEL TERRENO: copia (clone) o borra (fill aire) un trozo; si los chunks aun no estan cargados espera al tick siguiente / ejecutor: servidor / forzar: /function dke:rg/bk_start
$execute in minecraft:the_end unless loaded $(sx) 0 $(z) run return fail
$execute if score $job dke.rg matches 1 in minecraft:the_end unless loaded $(x) 0 $(z) run return fail
$execute if score $job dke.rg matches 1 in minecraft:the_end run clone $(x) 40 $(z) $(x2) 127 $(z2) $(sx) 40 $(z)
$execute if score $job dke.rg matches 2 in minecraft:the_end run fill $(sx) 40 $(z) $(sx2) 127 $(z2) minecraft:air
scoreboard players add $cell dke.rg 1
