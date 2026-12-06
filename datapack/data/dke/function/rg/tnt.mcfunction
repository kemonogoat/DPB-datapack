# Ultimate v210: REGENERACION DEL TERRENO: TNT a punto de explotar (fuse <= 1): zona de radio 6 a regenerar en 20 s / ejecutor: TNT / forzar: /function dke:force/regen_tnt
execute store result score $f dke.rg run data get entity @s fuse
execute if score $f dke.rg matches ..1 run scoreboard players set $r dke.rg 6
execute if score $f dke.rg matches ..1 run function dke:rg/mark
