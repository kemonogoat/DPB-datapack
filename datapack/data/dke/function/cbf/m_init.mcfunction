# Ultimate v220: velocidad al azar del magma (centesimas/tick: horizontal -55..55, subida 70..110) y estela del mod / ejecutor: block_display dke.cbf.m / forzar: /function dke:force/chimera_fire
tag @s remove dke.cbf.mn
scoreboard players set @s dke.cbf 0
execute store result score @s dke.fmx run data get entity @s Pos[0] 100
execute store result score @s dke.fmy run data get entity @s Pos[1] 100
execute store result score @s dke.fmz run data get entity @s Pos[2] 100
execute store result score @s dke.fmvx run random value -55..55
execute store result score @s dke.fmvy run random value 70..110
execute store result score @s dke.fmvz run random value -55..55
function dke:cbf/vfx {c:"trail @s ff5a10 0.45 8 0.9"}
