# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# Ultimate v221: destello rojo del mod; ejecutor: blaze LIFE STEAL / forzar: Crystal Raid o Chimera
# el blaze recibe 10 hp: suena la bruja bebiendo pociones
scoreboard players add @s dke.lsh 10
playsound minecraft:entity.witch.drink hostile @a[distance=..80] ~ ~ ~ 2 1
function dke:dv/c {c:"flash ~ ~1 ~ ff1a1a 3 8"}
function dke:dv/c {c:"sparks ~ ~1 ~ ff3030 10 0.25 12"}
