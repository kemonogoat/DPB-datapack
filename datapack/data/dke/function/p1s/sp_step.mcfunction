# Ultimate v189: un paso de la orbita horizontal (ticks 40-199, 160 pasos): radio de 30 a 3 bloques, giro de 3 a 15 grados/tick (unas 4 vueltas), altura que ondula / ejecutor: servidor (s3) / forzar: automatico
scoreboard players operation #s dke.p1s = $p1i dke.p1s
scoreboard players remove #s dke.p1s 40
scoreboard players set #k dke.p1s 160
# giro: w = 3 + 12*s/160
scoreboard players operation #w dke.p1s = #s dke.p1s
scoreboard players set #c dke.p1s 12
scoreboard players operation #w dke.p1s *= #c dke.p1s
scoreboard players operation #w dke.p1s /= #k dke.p1s
scoreboard players add #w dke.p1s 3
scoreboard players operation $sang dke.p1s += #w dke.p1s
# radio (centesimas): r = 3000 - 2700*s/160
scoreboard players operation #r dke.p1s = #s dke.p1s
scoreboard players set #c dke.p1s 2700
scoreboard players operation #r dke.p1s *= #c dke.p1s
scoreboard players operation #r dke.p1s /= #k dke.p1s
scoreboard players set #c dke.p1s 3000
scoreboard players operation #c dke.p1s -= #r dke.p1s
scoreboard players operation #r dke.p1s = #c dke.p1s
execute as @e[type=minecraft:item_display,tag=dke.p1orb] run function dke:p1s/sp_move
