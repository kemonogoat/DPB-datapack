# Ultimate v120: rayo disparado: nucleo blanco, chispas electricas en los bordes y grietas que duran 4 s. Ejecutor: punto del rayo. Forzar: /function dke:force/shocktrain
particle minecraft:dust{color:[1.0,1.0,1.0],scale:0.7} ^ ^ ^ 0 0 0 0 1 force @a[distance=..160]
scoreboard players operation $bq dke.sk = $sn dke.sk
scoreboard players operation $bq dke.sk %= $4 dke.sk
execute if score $bq dke.sk matches 0 run particle minecraft:electric_spark ^0.9 ^ ^ 0.1 0.3 0.1 0.2 2 force @a[distance=..160]
execute if score $bq dke.sk matches 2 run particle minecraft:electric_spark ^-0.9 ^ ^ 0.1 0.3 0.1 0.2 2 force @a[distance=..160]
execute if score $bq dke.sk matches 0 positioned ~ ~-3 ~ if block ~ ~ ~ #dke:sk_pass unless block ~ ~-1 ~ #dke:sk_pass run summon minecraft:marker ~ ~ ~ {Tags:["dke.lng","dke.lng.ck"]}
execute if score $bq dke.sk matches 0 positioned ~ ~-2 ~ if block ~ ~ ~ #dke:sk_pass unless block ~ ~-1 ~ #dke:sk_pass run summon minecraft:marker ~ ~ ~ {Tags:["dke.lng","dke.lng.ck"]}
execute if score $bq dke.sk matches 0 positioned ~ ~-1 ~ if block ~ ~ ~ #dke:sk_pass unless block ~ ~-1 ~ #dke:sk_pass run summon minecraft:marker ~ ~ ~ {Tags:["dke.lng","dke.lng.ck"]}
