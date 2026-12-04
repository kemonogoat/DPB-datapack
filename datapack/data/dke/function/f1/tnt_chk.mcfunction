# Ultimate v196: la TNT de Chaos Prison/Prime (dke.fxt, ataques x5) ya no rompe bloques: a 2 ticks de explotar se quita y explota de mentira (f1/tnt_boom) / ejecutor: TNT / forzar: /function dke:force/cp/all_a
execute store result score #fz dke.f1 run data get entity @s fuse
execute if score #fz dke.f1 matches ..2 run function dke:f1/tnt_boom
