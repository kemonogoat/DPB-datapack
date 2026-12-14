# DPB mod 1.0.69: parte de FURIOUS DISK (Prime)
# Ultimate v207: velocidad al azar del bloque de magma (centesimas por tick: horizontal -45..45, subida 60..110) y posicion en dke.fmx/fmy/fmz / ejecutor: block_display dke.fdk.m / forzar: /function dke:force/furious_disk
tag @s remove dke.fdk.mn
scoreboard players set @s dke.fdk 0
execute store result score @s dke.fmx run data get entity @s Pos[0] 100
execute store result score @s dke.fmy run dpbhook dget y 100
execute store result score @s dke.fmz run data get entity @s Pos[2] 100
execute store result score @s dke.fmvx run random value -45..45
execute store result score @s dke.fmvy run random value 60..110
execute store result score @s dke.fmvz run random value -45..45
