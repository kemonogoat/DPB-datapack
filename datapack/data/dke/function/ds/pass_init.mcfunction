# Inicio de una pasada (aviso). $rd = pasadas hechas; el recorrido se gira 90 grados por pasada (N-S -> E-O -> N-S ...)
scoreboard players operation $rot dke.ds = $rd dke.ds
scoreboard players operation $rot dke.ds %= $4 dke.ds
execute if score $rot dke.ds matches 0 run data modify storage dke:ds a set from storage dke:ds rA0
execute if score $rot dke.ds matches 0 run data modify storage dke:ds b set from storage dke:ds rB0
execute if score $rot dke.ds matches 1 run data modify storage dke:ds a set from storage dke:ds rA1
execute if score $rot dke.ds matches 1 run data modify storage dke:ds b set from storage dke:ds rB1
execute if score $rot dke.ds matches 2 run data modify storage dke:ds a set from storage dke:ds rA2
execute if score $rot dke.ds matches 2 run data modify storage dke:ds b set from storage dke:ds rB2
execute if score $rot dke.ds matches 3 run data modify storage dke:ds a set from storage dke:ds rA3
execute if score $rot dke.ds matches 3 run data modify storage dke:ds b set from storage dke:ds rB3
data modify storage dke:ds wa set from storage dke:ds a
data modify storage dke:ds wb set from storage dke:ds b
kill @e[type=minecraft:marker,tag=dke.ds.sga]
kill @e[type=minecraft:marker,tag=dke.ds.sgb]
tag @e[type=minecraft:marker,tag=dke.ds.cp] remove dke.ds.ca
tag @e[type=minecraft:marker,tag=dke.ds.cp] remove dke.ds.cb
tag @e[type=minecraft:marker,tag=dke.ds.ex] remove dke.ds.cx
scoreboard players set $s dke.ds 0
scoreboard players set $w dke.ds 0
scoreboard players set $pa dke.ds 0
scoreboard players set $pb dke.ds 0
scoreboard players set $ph dke.ds 2
# v202: velocidades (milesimas de bloque/tick) para que cada recorrido de laser dure ~7 s
execute if score $pair dke.ds matches 1 if score $rot dke.ds matches 0 run scoreboard players set $sa dke.ds 2591
execute if score $pair dke.ds matches 1 if score $rot dke.ds matches 0 run scoreboard players set $sb dke.ds 2758
execute if score $pair dke.ds matches 1 if score $rot dke.ds matches 1 run scoreboard players set $sa dke.ds 3346
execute if score $pair dke.ds matches 1 if score $rot dke.ds matches 1 run scoreboard players set $sb dke.ds 3018
execute if score $pair dke.ds matches 1 if score $rot dke.ds matches 2 run scoreboard players set $sa dke.ds 2591
execute if score $pair dke.ds matches 1 if score $rot dke.ds matches 2 run scoreboard players set $sb dke.ds 2758
execute if score $pair dke.ds matches 1 if score $rot dke.ds matches 3 run scoreboard players set $sa dke.ds 3346
execute if score $pair dke.ds matches 1 if score $rot dke.ds matches 3 run scoreboard players set $sb dke.ds 3018
execute if score $pair dke.ds matches 2 if score $rot dke.ds matches 0 run scoreboard players set $sa dke.ds 3346
execute if score $pair dke.ds matches 2 if score $rot dke.ds matches 0 run scoreboard players set $sb dke.ds 3018
execute if score $pair dke.ds matches 2 if score $rot dke.ds matches 1 run scoreboard players set $sa dke.ds 2591
execute if score $pair dke.ds matches 2 if score $rot dke.ds matches 1 run scoreboard players set $sb dke.ds 2758
execute if score $pair dke.ds matches 2 if score $rot dke.ds matches 2 run scoreboard players set $sa dke.ds 3346
execute if score $pair dke.ds matches 2 if score $rot dke.ds matches 2 run scoreboard players set $sb dke.ds 3018
execute if score $pair dke.ds matches 2 if score $rot dke.ds matches 3 run scoreboard players set $sa dke.ds 2591
execute if score $pair dke.ds matches 2 if score $rot dke.ds matches 3 run scoreboard players set $sb dke.ds 2758
execute if score $pair dke.ds matches 3 if score $rot dke.ds matches 0 run scoreboard players set $sa dke.ds 3018
execute if score $pair dke.ds matches 3 if score $rot dke.ds matches 0 run scoreboard players set $sb dke.ds 3346
execute if score $pair dke.ds matches 3 if score $rot dke.ds matches 1 run scoreboard players set $sa dke.ds 2758
execute if score $pair dke.ds matches 3 if score $rot dke.ds matches 1 run scoreboard players set $sb dke.ds 2591
execute if score $pair dke.ds matches 3 if score $rot dke.ds matches 2 run scoreboard players set $sa dke.ds 3018
execute if score $pair dke.ds matches 3 if score $rot dke.ds matches 2 run scoreboard players set $sb dke.ds 3346
execute if score $pair dke.ds matches 3 if score $rot dke.ds matches 3 run scoreboard players set $sa dke.ds 2758
execute if score $pair dke.ds matches 3 if score $rot dke.ds matches 3 run scoreboard players set $sb dke.ds 2591
# v202: el aviso dura lo que el sonido de carga (5,28 s = 106 ticks) en TODAS las pasadas
execute as @n[type=minecraft:marker,tag=dke.ds.top] at @s run playsound dke:deathstrike.charge hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 1 1
