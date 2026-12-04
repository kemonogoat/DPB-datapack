# Ultimate v168: ISLA JARDIN: REINICIO DE LA ISLA (une /end_island reset y el de la isla jardin): el mod BEI DPB vuelve a poner pilares, pincho y portal (y reinicia la pelea: quita el dragon), luego se quitan animales, arboles, plantas, pasto, tierra, glowstone y lana viejos y se crea la isla jardin completa (pasto, flores de 1 bloque, glowstone, 2 estanques, arboles, animales); unos 11 s / ejecutor: cualquiera / forzar: function dke:isl/reset
function dke:isl/bei_reset {c:"reset"}
execute in minecraft:the_end as @e[type=#dke:isl_animals,x=0,y=60,z=0,distance=..170] at @s run tp @s ~ -400 ~
scoreboard players set $rs dke.isl 1
scoreboard players set $first dke.isl 1
scoreboard players set $init dke.isl 4
function dke:isl/green
tellraw @a {"text":"Isla: reiniciando (unos 11 s)","color":"light_purple"}
