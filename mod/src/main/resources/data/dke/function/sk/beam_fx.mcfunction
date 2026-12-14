# DPB mod 1.0.69: parte de SHOCKTRAIN (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 2EFF9B, blanco -> FF2E92; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v120: rayo disparado: nucleo blanco, chispas electricas en los bordes y grietas que duran 4 s. Ejecutor: punto del rayo. Forzar: /function dke:force/shocktrain
dpbvfx puff glow ^ ^ ^ 0 0 0 0 1 0.7 [1.0,0.467,0.722]
scoreboard players operation $bq dke.sk = $sn dke.sk
scoreboard players operation $bq dke.sk %= $4 dke.sk
execute if score $bq dke.sk matches 0 run dpbvfx puff spark ^0.9 ^ ^ 0.1 0.3 0.1 0.2 2 1 A0E8FF
execute if score $bq dke.sk matches 2 run dpbvfx puff spark ^-0.9 ^ ^ 0.1 0.3 0.1 0.2 2 1 A0E8FF
execute if score $bq dke.sk matches 0 positioned ~ ~-3 ~ if block ~ ~ ~ #dke:sk_pass unless block ~ ~-1 ~ #dke:sk_pass run summon minecraft:marker ~ ~ ~ {Tags:["dke.lng","dke.lng.ck"]}
execute if score $bq dke.sk matches 0 positioned ~ ~-2 ~ if block ~ ~ ~ #dke:sk_pass unless block ~ ~-1 ~ #dke:sk_pass run summon minecraft:marker ~ ~ ~ {Tags:["dke.lng","dke.lng.ck"]}
execute if score $bq dke.sk matches 0 positioned ~ ~-1 ~ if block ~ ~ ~ #dke:sk_pass unless block ~ ~-1 ~ #dke:sk_pass run summon minecraft:marker ~ ~ ~ {Tags:["dke.lng","dke.lng.ck"]}
