# DPB mod 1.0.69: ATAQUE RAIN AMETHYST | Prime (fase 3) | id 29
# DPB mod 1.0.69: ATAQUE que hace: 3 racimos de amatista (1 al jugador mas cercano, 2 al azar); el que acierta crea un shulker / ejecutor: dragon / forzar: /dpb attack rain_amethyst
# Ultimate v94: 1 amatista va al jugador mas cercano al dragon y las otras 2 al azar. Ejecutor: dragon. Forzar: /function dke:force/rain_amethyst
# Ultimate v93 RAIN AMETHYST (Prime, id 29): el dragon dispara 3 amethyst clusters: 1 al jugador mas cercano y 2 a partes al azar de la isla (separados unos 120 grados, a 10-30 bloques del centro, dentro del anillo de pilares). Cada uno hace 3 olas: circulo r5 (2 s de aviso), anillo 5-20 (3 s) y anillo 20-35 (3 s); al acabar cada aviso brotan amatistas en el area y quien este dentro recibe una amatista debajo (40 de dano tipo mob_attack del dragon). Ejecutor: dragon (p2/sq_pick, id 29). Forzar: /function dke:force/rain_amethyst
execute if score $raa dke.ra matches 1.. run return 0
execute unless entity @a[predicate=dke:dragon_lair,gamemode=!spectator,limit=1] run return 0
function dke:ra/clean
tag @s add trueEnding_inattack
tag @s add dke.ra.mark
scoreboard players set $raa dke.ra 1
scoreboard players set $rat dke.ra 0
# Ultimate v93b: punto 1 = jugador mas cercano al dragon (en el suelo bajo el); puntos 2 y 3 al azar a 120/240 grados (+-20) de el, radio 10-30
tag @a[gamemode=!spectator,predicate=dke:dragon_lair,sort=nearest,limit=1] add dke.ra.tg
scoreboard players set $rak dke.ra 1
execute at @a[tag=dke.ra.tg,limit=1] run function dke:ra/place_pl
execute in minecraft:the_end run summon minecraft:marker 0 80 0 {Tags:["dke.ra.ang"]}
execute as @e[type=minecraft:marker,tag=dke.ra.ang,limit=1] at @s facing entity @a[tag=dke.ra.tg,limit=1] feet run tp @s ~ ~ ~ ~ 0
execute store result score $rag dke.ra run data get entity @e[type=minecraft:marker,tag=dke.ra.ang,limit=1] Rotation[0]
kill @e[type=minecraft:marker,tag=dke.ra.ang]
tag @a remove dke.ra.tg
scoreboard players add $rag dke.ra 120
scoreboard players set $rak dke.ra 2
function dke:ra/place
scoreboard players add $rag dke.ra 120
scoreboard players set $rak dke.ra 3
function dke:ra/place
execute in minecraft:the_end run summon minecraft:marker 0 64 0 {Tags:["dke.ra.h"]}
# un proyectil por punto, sale del dragon
execute as @e[type=minecraft:marker,tag=dke.ra.c] run function dke:ra/shoot
execute as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:entity.ender_dragon.shoot hostile @s ~ ~ ~ 1 1.4
execute as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:block.amethyst_block.resonate hostile @s ~ ~ ~ 1 0.6
