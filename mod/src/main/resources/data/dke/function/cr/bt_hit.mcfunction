# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# Ultimate v221: chispas y destello del mod; ejecutor: jugador / forzar: Crystal Raid o Chimera
# ejecutor: jugador alcanzado por una carga igneo, en su posicion. +20 de carga (5 impactos seguidos = 100 = explosion) y temporizador 40; al llegar a 100 explota (sin el daño del impacto)
function dke:dv/c {c:"sparks ~ ~1 ~ ff6a10 16 0.4 16"}
function dke:dv/c {c:"flash ~ ~1 ~ ff7a1a 2.5 7"}
scoreboard players add @s dke.cbc 20
scoreboard players set @s dke.cbt 40
# v42: sonido de creeper cargando en cada impacto; si hay varios seguidos se corta el anterior y vuelve a empezar
stopsound @s hostile minecraft:entity.creeper.primed
playsound minecraft:entity.creeper.primed hostile @s ~ ~ ~ 1 1
execute if score @s dke.cbc matches 100.. run return run function dke:cr/bt_boom
damage @s 1 dke:blast_hit
