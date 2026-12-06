# Ultimate v213: carga estilo spin dash de Sonic Adventure: cada 3 ticks la obsidiana brilla con el color siguiente del arcoiris (8 colores); particulas que vuelan hacia la rueda (enchant, portal, mas seguidas al final); polvo y chispas detras de la rueda / ejecutor: rueda dke.edh.w (en su posicion) / forzar: /function dke:force/eye_dash
scoreboard players operation $m dke.edh = @s dke.edht
scoreboard players operation $m dke.edh %= #3 dke.edh
scoreboard players operation $c dke.edh = @s dke.edht
scoreboard players operation $c dke.edh /= #3 dke.edh
scoreboard players operation $c dke.edh %= #8 dke.edh
execute if score $m dke.edh matches 0 store result storage dke:edh g.c int 1 run scoreboard players get $c dke.edh
execute if score $m dke.edh matches 0 run function dke:edh/c_glow with storage dke:edh g
particle minecraft:enchant ~ ~ ~ 0 0 0 3 6 force @a[distance=..96]
execute if score @s dke.edht matches 41.. run particle minecraft:portal ~ ~ ~ 0 0 0 3 8 force @a[distance=..96]
execute if score @s dke.edht matches 81.. run particle minecraft:enchant ~ ~ ~ 0 0 0 4 12 force @a[distance=..96]
execute if score @s dke.edht matches 81.. run particle minecraft:portal ~ ~ ~ 0 0 0 4 12 force @a[distance=..96]
execute if score @s dke.edhl matches 1 rotated as @s positioned ^ ^-2.8 ^-2.6 run function dke:edh/c_dust
execute if score @s dke.edhl matches 2 rotated as @s positioned ^ ^-2.1 ^-2 run function dke:edh/c_dust
execute if score @s dke.edhl matches 3 rotated as @s positioned ^ ^-0.6 ^-0.8 run function dke:edh/c_dust
