# DPB mod 1.0.69: ATAQUE SHOCKTRAIN | Prime (fase 3) | id 23
# DPB mod 1.0.69: ATAQUE que hace: marca a un jugador y 1 s despues una franja de laser de 2 bloques que pasa 10 bloques del punto y se ramifica / ejecutor: dragon / forzar: /dpb attack shocktrain
# SHOCKTRAIN (v294). Ejecutor: dragon, en su posicion. Marca a un jugador y 1 s despues dispara una franja de laser de 2 bloques de ancho desde el dragon (alcance infinito) hacia el lugar marcado; la franja sobrepasa ese punto 10 bloques y se detiene; desde ahi se marca de nuevo al jugador, 1 s despues se dispara hacia el nuevo lugar marcado (alcance infinito, +20 bloques), etc. 5 disparos (+10, +20, +30, +40, +50)
execute if score $ska dke.sk matches 1.. run return 0
execute unless entity @a[predicate=dke:dragon_lair,gamemode=!spectator,limit=1] run return 0
tag @s add trueEnding_inattack
tag @s add dke.sk.mark
kill @e[type=minecraft:marker,tag=dke.sk.o]
kill @e[type=minecraft:marker,tag=dke.sk.m]
kill @e[type=minecraft:marker,tag=dke.sk.e]
kill @e[type=minecraft:marker,tag=dke.sk.po]
kill @e[type=minecraft:marker,tag=dke.sk.pm]
tag @a remove dke.sk.t
tag @a remove dke.sk.hit
tag @r[predicate=dke:dragon_lair,gamemode=!spectator] add dke.sk.t
summon minecraft:marker ~ ~ ~ {Tags:["dke.sk.o"]}
scoreboard players set $ska dke.sk 1
scoreboard players set $skr dke.sk 1
scoreboard players set $skc dke.sk 0
scoreboard players set $skm dke.sk 20
scoreboard players set $skf dke.sk 40
function dke:sk/mark
# Ultimate v120: constante 4 para el aviso. Forzar: /function dke:force/shocktrain
scoreboard players set $4 dke.sk 4
