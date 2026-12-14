# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# Ejecutor: dragon, en su posicion. Una amatista hacia un jugador al azar; siguiente en 2 s
scoreboard players set $crhit dke.cr 0
scoreboard players set $crcd dke.cr 40
execute as @a[predicate=dke:dragon_lair,gamemode=!spectator] unless score @s dke.pid matches 0.. run function dke:cr/idnew
tag @a remove dke.cr.tg
tag @r[predicate=dke:dragon_lair,gamemode=!spectator] add dke.cr.tg
function dke:cr/shoot
tag @a remove dke.cr.tg
