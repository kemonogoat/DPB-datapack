# ANILLO DE FUEGO MORADO de Set of Fools ($p1s 1..3): pasa por las torres (radio = distancia de la torre este, dke.sof1), 3 bloques de grosor, permanente mientras dure Set of Fools. Los mobs de la raid que estaban dentro no pueden salir.
execute in minecraft:the_end unless entity @e[type=minecraft:marker,tag=dke.ring,limit=1] positioned 0 64 0 run summon minecraft:marker ~ ~ ~ {Tags:["dke.ring"]}
# v65: el anillo esta en el limite donde los mobs de la raid se hacen tp (raid/fence, radio 70) / DPB mod 1.0.2: anillo y muro de llamas 2 bloques mas lejos (radio 72)
scoreboard players set $rR dke.compat 72
scoreboard players operation $rI dke.compat = $rR dke.compat
scoreboard players remove $rI dke.compat 2
scoreboard players operation $rO dke.compat = $rR dke.compat
scoreboard players add $rO dke.compat 2
execute store result storage dke:ring R int 1 run scoreboard players get $rR dke.compat
execute store result storage dke:ring Ri int 1 run scoreboard players get $rI dke.compat
execute store result storage dke:ring Ro int 1 run scoreboard players get $rO dke.compat
execute store result entity @e[type=minecraft:marker,tag=dke.ring,limit=1] Rotation[0] float 1 run random value 0..359
execute in minecraft:the_end as @e[type=minecraft:marker,tag=dke.ring,limit=1] at @s run function dke:ring/pts with storage dke:ring
# Ultimate v172: VIENTO: 2 rafagas nuevas cada 2 ticks y avance de las que hay (ring/wind, wg) / ejecutor: servidor / forzar: Set of Fools ($p1s 1..3)
scoreboard players operation #wp dke.compat = $now dke.compat
scoreboard players operation #wp dke.compat %= #2 dke.compat
execute if score #wp dke.compat matches 0 in minecraft:the_end as @e[type=minecraft:marker,tag=dke.ring,limit=1] at @s run function dke:ring/wind with storage dke:ring
execute in minecraft:the_end as @e[type=minecraft:marker,tag=dke.rwg] at @s run function dke:ring/wg
function dke:ring/guard with storage dke:ring
# Ultimate v25: relleno vertical (y=55..135, 3 alturas por tick, ciclo de 27 ticks)
scoreboard players operation #rdy dke.compat = $now dke.compat
scoreboard players operation #rdy dke.compat %= #27 dke.compat
scoreboard players operation #rdy dke.compat *= #3 dke.compat
scoreboard players remove #rdy dke.compat 9
execute store result storage dke:ring dy int 1 run scoreboard players get #rdy dke.compat
execute in minecraft:the_end as @e[type=minecraft:marker,tag=dke.ring,limit=1] at @s run function dke:ring/slice with storage dke:ring
scoreboard players add #rdy dke.compat 1
execute store result storage dke:ring dy int 1 run scoreboard players get #rdy dke.compat
execute in minecraft:the_end as @e[type=minecraft:marker,tag=dke.ring,limit=1] at @s run function dke:ring/slice with storage dke:ring
scoreboard players add #rdy dke.compat 1
execute store result storage dke:ring dy int 1 run scoreboard players get #rdy dke.compat
execute in minecraft:the_end as @e[type=minecraft:marker,tag=dke.ring,limit=1] at @s run function dke:ring/slice with storage dke:ring
# DPB mod 1.0: muro de llamas moradas altas (VFX del mod, cada segundo; se apaga solo 1,5 s despues de la ultima vez) / ejecutor: servidor / forzar: automatico (compat/phase_tick)
scoreboard players operation #rfv dke.compat = $now dke.compat
scoreboard players operation #rfv dke.compat %= #20 dke.compat
execute if score #rfv dke.compat matches 0 in minecraft:the_end run dpbvfx firering 0 64 0 72 14 b04cff 30
