# paso de 1 bloque de la franja (se llama recursivamente hacia ^ ^ ^1; ejecutor global, en la posicion del eje y con la rotacion hacia el lugar marcado). $mode: 0 aviso / 1 disparo. $past: ya sobrepaso el lugar marcado; $sx: pasos desde entonces; $ext: bloques extra
scoreboard players add $sn dke.sk 1
# bordes blancos (en ambos modos) y relleno rosa (solo disparo); el ancho total es de 2 bloques
particle minecraft:dust{color:[1.0,1.0,1.0],scale:1} ^1 ^ ^ 0 0 0 0 1 force @a[distance=..200]
particle minecraft:dust{color:[1.0,1.0,1.0],scale:1} ^-1 ^ ^ 0 0 0 0 1 force @a[distance=..200]
execute if score $mode dke.sk matches 1 run particle minecraft:dust{color:[1.0,0.075,0.973],scale:1.3} ^ ^ ^ 0.35 0.2 0.2 0 4 force @a[distance=..200]
execute if score $mode dke.sk matches 1 run particle minecraft:dust{color:[1.0,0.075,0.973],scale:1.3} ^0.6 ^ ^ 0.2 0.2 0.2 0 2 force @a[distance=..200]
execute if score $mode dke.sk matches 1 run particle minecraft:dust{color:[1.0,0.075,0.973],scale:1.3} ^-0.6 ^ ^ 0.2 0.2 0.2 0 2 force @a[distance=..200]
# dano: esfera de 1,15 alrededor del centro del cuerpo (franja de 2 de ancho), 40 player_attack una sola vez por disparo
# Ultimate v120: aviso que se llena (rosa hasta $skc*4 bloques), nucleo blanco y bordes electricos del rayo, grietas en el suelo cada 4 bloques. Forzar: /function dke:force/shocktrain
execute if score $mode dke.sk matches 0 run function dke:sk/ray_fx
execute if score $mode dke.sk matches 1 run function dke:sk/beam_fx
execute if score $mode dke.sk matches 1 positioned ~ ~-0.9 ~ as @a[distance=..1.15,gamemode=!spectator,tag=!dke.sk.hit] run function dke:sk/hit
# sobrepaso del lugar marcado
execute if score $past dke.sk matches 0 if entity @e[type=minecraft:marker,tag=dke.sk.rm,distance=..0.75,limit=1] run scoreboard players set $past dke.sk 1
execute if score $past dke.sk matches 1 run scoreboard players add $sx dke.sk 1
execute if score $sx dke.sk >= $ext dke.sk run return run summon minecraft:marker ~ ~ ~ {Tags:["dke.sk.e"]}
execute if score $sn dke.sk matches 800.. run return run summon minecraft:marker ~ ~ ~ {Tags:["dke.sk.e"]}
execute positioned ^ ^ ^1 run function dke:sk/ray
