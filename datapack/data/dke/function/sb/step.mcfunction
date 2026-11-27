# ejecutor: bala dke.sb. dke.sbd = ticks que faltan para salir (-1 = ya en vuelo), dke.sbl = ticks de vida (15 s maximo)
scoreboard players add @s dke.sbl 1
execute if score @s dke.sbl matches 300.. run return run kill @s
execute if score @s dke.sbd matches 1.. run return run scoreboard players remove @s dke.sbd 1
execute if score @s dke.sbd matches 0 run function dke:sb/launch
