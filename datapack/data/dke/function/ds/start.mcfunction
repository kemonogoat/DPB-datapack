# DEATHSTRIKE. Ejecutor: dragon real de fase 2. Forzar: /execute as @e[type=ender_dragon,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:ds/start
execute if score $act dke.ds matches 1 run return 0
kill @e[type=minecraft:marker,tag=dke.ds]
function dke:gsp/clear
# altura del suelo de la isla = la mayor de 4 muestras
execute in minecraft:the_end positioned 20 0 0 positioned over motion_blocking run summon minecraft:marker ~ ~ ~ {Tags:["dke.ds","dke.ds.s"]}
execute in minecraft:the_end positioned -20 0 0 positioned over motion_blocking run summon minecraft:marker ~ ~ ~ {Tags:["dke.ds","dke.ds.s"]}
execute in minecraft:the_end positioned 0 0 20 positioned over motion_blocking run summon minecraft:marker ~ ~ ~ {Tags:["dke.ds","dke.ds.s"]}
execute in minecraft:the_end positioned 0 0 -20 positioned over motion_blocking run summon minecraft:marker ~ ~ ~ {Tags:["dke.ds","dke.ds.s"]}
scoreboard players set $y0 dke.ds -64
execute as @e[type=minecraft:marker,tag=dke.ds.s] store result score @s dke.ds run data get entity @s Pos[1]
execute as @e[type=minecraft:marker,tag=dke.ds.s] run scoreboard players operation $y0 dke.ds > @s dke.ds
execute as @e[type=minecraft:marker,tag=dke.ds.s] if score @s dke.ds = $y0 dke.ds run tag @s add dke.ds.hi
execute unless entity @e[type=minecraft:marker,tag=dke.ds.hi,limit=1] run return run kill @e[type=minecraft:marker,tag=dke.ds]
function dke:gsp/clear
# 8 torres: la mas cercana a cada punto del compas (1=N 2=NE 3=E 4=SE 5=S 6=SO 7=O 8=NO). gp = suelo, cp = cima (cristal)
execute store result storage dke:ds g.y int 1 run scoreboard players get $y0 dke.ds
scoreboard players set $i dke.ds 1
execute in minecraft:the_end positioned 0 64 -1000 as @n[type=minecraft:marker,tag=dke.crystal] at @s run function dke:ds/mkp with storage dke:ds g
scoreboard players set $i dke.ds 2
execute in minecraft:the_end positioned 1000 64 -1000 as @n[type=minecraft:marker,tag=dke.crystal] at @s run function dke:ds/mkp with storage dke:ds g
scoreboard players set $i dke.ds 3
execute in minecraft:the_end positioned 1000 64 0 as @n[type=minecraft:marker,tag=dke.crystal] at @s run function dke:ds/mkp with storage dke:ds g
scoreboard players set $i dke.ds 4
execute in minecraft:the_end positioned 1000 64 1000 as @n[type=minecraft:marker,tag=dke.crystal] at @s run function dke:ds/mkp with storage dke:ds g
scoreboard players set $i dke.ds 5
execute in minecraft:the_end positioned 0 64 1000 as @n[type=minecraft:marker,tag=dke.crystal] at @s run function dke:ds/mkp with storage dke:ds g
scoreboard players set $i dke.ds 6
execute in minecraft:the_end positioned -1000 64 1000 as @n[type=minecraft:marker,tag=dke.crystal] at @s run function dke:ds/mkp with storage dke:ds g
scoreboard players set $i dke.ds 7
execute in minecraft:the_end positioned -1000 64 0 as @n[type=minecraft:marker,tag=dke.crystal] at @s run function dke:ds/mkp with storage dke:ds g
scoreboard players set $i dke.ds 8
execute in minecraft:the_end positioned -1000 64 -1000 as @n[type=minecraft:marker,tag=dke.crystal] at @s run function dke:ds/mkp with storage dke:ds g
execute store result score $cnt dke.ds if entity @e[type=minecraft:marker,tag=dke.ds.gp]
execute unless score $cnt dke.ds matches 8 run return run kill @e[type=minecraft:marker,tag=dke.ds]
function dke:gsp/clear
# marcador fijo del dragon (centro, 12 sobre el suelo)
execute at @n[type=minecraft:marker,tag=dke.ds.hi] run summon minecraft:marker 0 ~22 0 {Tags:["dke.ds","dke.ds.top"]}
# torres extra (las 2 que no tocan los 8 puntos del compas): marcador ex en la cima, solo se marcan (aviso)
execute as @e[type=minecraft:marker,tag=dke.crystal] at @s unless entity @e[type=minecraft:marker,tag=dke.ds.cp,distance=..2,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["dke.ds","dke.ds.ex"]}
kill @e[type=minecraft:marker,tag=dke.ds.s]
# recorridos (1=N ... 8=NO). Par 1 (este-oeste): imagen 1 y imagen 2 al reves. Par 2 (norte-sur): imagen 3 e imagen 4 al reves
execute store result score $pair dke.ds run random value 1..3
# pasada n: la pareja elegida girada 90 grados * n (rA0..3 / rB0..3, los 8 puntos del compas suben +2 por giro)
execute if score $pair dke.ds matches 1 run data modify storage dke:ds rA0 set value [7,8,6,1,5,2,4,3]
execute if score $pair dke.ds matches 1 run data modify storage dke:ds rB0 set value [3,2,4,1,5,8,6,7]
execute if score $pair dke.ds matches 1 run data modify storage dke:ds rA1 set value [1,2,8,3,7,4,6,5]
execute if score $pair dke.ds matches 1 run data modify storage dke:ds rB1 set value [5,4,6,3,7,2,8,1]
execute if score $pair dke.ds matches 1 run data modify storage dke:ds rA2 set value [3,4,2,5,1,6,8,7]
execute if score $pair dke.ds matches 1 run data modify storage dke:ds rB2 set value [7,6,8,5,1,4,2,3]
execute if score $pair dke.ds matches 1 run data modify storage dke:ds rA3 set value [5,6,4,7,3,8,2,1]
execute if score $pair dke.ds matches 1 run data modify storage dke:ds rB3 set value [1,8,2,7,3,6,4,5]
execute if score $pair dke.ds matches 2 run data modify storage dke:ds rA0 set value [1,2,8,3,7,4,6,5]
execute if score $pair dke.ds matches 2 run data modify storage dke:ds rB0 set value [5,4,6,3,7,2,8,1]
execute if score $pair dke.ds matches 2 run data modify storage dke:ds rA1 set value [3,4,2,5,1,6,8,7]
execute if score $pair dke.ds matches 2 run data modify storage dke:ds rB1 set value [7,6,8,5,1,4,2,3]
execute if score $pair dke.ds matches 2 run data modify storage dke:ds rA2 set value [5,6,4,7,3,8,2,1]
execute if score $pair dke.ds matches 2 run data modify storage dke:ds rB2 set value [1,8,2,7,3,6,4,5]
execute if score $pair dke.ds matches 2 run data modify storage dke:ds rA3 set value [7,8,6,1,5,2,4,3]
execute if score $pair dke.ds matches 2 run data modify storage dke:ds rB3 set value [3,2,4,1,5,8,6,7]
execute if score $pair dke.ds matches 3 run data modify storage dke:ds rA0 set value [1,8,2,7,3,6,4,5]
execute if score $pair dke.ds matches 3 run data modify storage dke:ds rB0 set value [5,6,4,7,3,8,2,1]
execute if score $pair dke.ds matches 3 run data modify storage dke:ds rA1 set value [3,2,4,1,5,8,6,7]
execute if score $pair dke.ds matches 3 run data modify storage dke:ds rB1 set value [7,8,6,1,5,2,4,3]
execute if score $pair dke.ds matches 3 run data modify storage dke:ds rA2 set value [5,4,6,3,7,2,8,1]
execute if score $pair dke.ds matches 3 run data modify storage dke:ds rB2 set value [1,2,8,3,7,4,6,5]
execute if score $pair dke.ds matches 3 run data modify storage dke:ds rA3 set value [7,6,8,5,1,4,2,3]
execute if score $pair dke.ds matches 3 run data modify storage dke:ds rB3 set value [3,4,2,5,1,6,8,7]
tag @s add dke.ds.mark
tag @s add trueEnding_inattack
scoreboard players set $act dke.ds 1
scoreboard players set $t dke.ds 0
scoreboard players set $ph dke.ds 1
scoreboard players set $rd dke.ds 0
scoreboard players set $kind dke.ds 0
scoreboard players set $450 dke.ds 450
scoreboard players set $3600 dke.ds 3600
scoreboard players set $sp dke.ds 0
scoreboard players set $vn dke.ds 0
scoreboard players set $sg dke.ds 0
scoreboard players set $mt dke.ds 0
execute if predicate dke:chance40 run playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.1 0.6
