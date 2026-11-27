# Ultimate v122: espiral roja doble alrededor del laser (8 posiciones segun $n + $t). Ejecutor: punto del laser. Forzar: /function dke:force/deathstrike
scoreboard players operation $sq8 dke.ds = $n dke.ds
scoreboard players operation $sq8 dke.ds += $t dke.ds
scoreboard players set $8 dke.ds 8
scoreboard players operation $sq8 dke.ds %= $8 dke.ds
execute if score $sq8 dke.ds matches 0 run particle minecraft:dust{color:[1.0,0.05,0.05],scale:1.1} ^0.90 ^0.00 ^ 0 0 0 0 1 force @a[distance=..160]
execute if score $sq8 dke.ds matches 0 run particle minecraft:dust{color:[1.0,0.05,0.05],scale:1.1} ^-0.90 ^-0.00 ^ 0 0 0 0 1 force @a[distance=..160]
execute if score $sq8 dke.ds matches 1 run particle minecraft:dust{color:[1.0,0.05,0.05],scale:1.1} ^0.64 ^0.64 ^ 0 0 0 0 1 force @a[distance=..160]
execute if score $sq8 dke.ds matches 1 run particle minecraft:dust{color:[1.0,0.05,0.05],scale:1.1} ^-0.64 ^-0.64 ^ 0 0 0 0 1 force @a[distance=..160]
execute if score $sq8 dke.ds matches 2 run particle minecraft:dust{color:[1.0,0.05,0.05],scale:1.1} ^0.00 ^0.90 ^ 0 0 0 0 1 force @a[distance=..160]
execute if score $sq8 dke.ds matches 2 run particle minecraft:dust{color:[1.0,0.05,0.05],scale:1.1} ^-0.00 ^-0.90 ^ 0 0 0 0 1 force @a[distance=..160]
execute if score $sq8 dke.ds matches 3 run particle minecraft:dust{color:[1.0,0.05,0.05],scale:1.1} ^-0.64 ^0.64 ^ 0 0 0 0 1 force @a[distance=..160]
execute if score $sq8 dke.ds matches 3 run particle minecraft:dust{color:[1.0,0.05,0.05],scale:1.1} ^0.64 ^-0.64 ^ 0 0 0 0 1 force @a[distance=..160]
execute if score $sq8 dke.ds matches 4 run particle minecraft:dust{color:[1.0,0.05,0.05],scale:1.1} ^-0.90 ^0.00 ^ 0 0 0 0 1 force @a[distance=..160]
execute if score $sq8 dke.ds matches 4 run particle minecraft:dust{color:[1.0,0.05,0.05],scale:1.1} ^0.90 ^-0.00 ^ 0 0 0 0 1 force @a[distance=..160]
execute if score $sq8 dke.ds matches 5 run particle minecraft:dust{color:[1.0,0.05,0.05],scale:1.1} ^-0.64 ^-0.64 ^ 0 0 0 0 1 force @a[distance=..160]
execute if score $sq8 dke.ds matches 5 run particle minecraft:dust{color:[1.0,0.05,0.05],scale:1.1} ^0.64 ^0.64 ^ 0 0 0 0 1 force @a[distance=..160]
execute if score $sq8 dke.ds matches 6 run particle minecraft:dust{color:[1.0,0.05,0.05],scale:1.1} ^-0.00 ^-0.90 ^ 0 0 0 0 1 force @a[distance=..160]
execute if score $sq8 dke.ds matches 6 run particle minecraft:dust{color:[1.0,0.05,0.05],scale:1.1} ^0.00 ^0.90 ^ 0 0 0 0 1 force @a[distance=..160]
execute if score $sq8 dke.ds matches 7 run particle minecraft:dust{color:[1.0,0.05,0.05],scale:1.1} ^0.64 ^-0.64 ^ 0 0 0 0 1 force @a[distance=..160]
execute if score $sq8 dke.ds matches 7 run particle minecraft:dust{color:[1.0,0.05,0.05],scale:1.1} ^-0.64 ^0.64 ^ 0 0 0 0 1 force @a[distance=..160]
