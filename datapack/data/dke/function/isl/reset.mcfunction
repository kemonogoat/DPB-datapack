# Ultimate v167: ISLA JARDIN: REINICIO DE LA ISLA: la deja como se planteo: quita los animales, arboles, plantas, pasto, tierra, glowstone y lana viejos y vuelve a crear la isla jardin completa (pasto, flores de 1 bloque, glowstone, 2 estanques, arboles, animales); unos 9 s / ejecutor: cualquiera / forzar: function dke:isl/reset
execute in minecraft:the_end as @e[type=#dke:isl_animals,x=0,y=60,z=0,distance=..170] at @s run tp @s ~ -400 ~
scoreboard players set $rs dke.isl 1
scoreboard players set $first dke.isl 1
scoreboard players set $init dke.isl 3
function dke:isl/green
tellraw @s {"text":"Isla: reiniciando (unos 9 s)","color":"light_purple"}
