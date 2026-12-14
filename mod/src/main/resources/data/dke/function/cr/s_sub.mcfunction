# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# un subpaso de 0,65 bloques de la amatista del dragon. v263: 'at @s' en cada tp (tras un tp la posicion del contexto no se actualiza; antes todos los subpasos partian del inicio del tick y solo avanzaba 0,65 por tick)
execute if score $hit dke.cr matches 1 run return 0
execute at @s run tp @s ^ ^ ^0.65
execute at @s positioned ~-1.125 ~-1.125 ~-1.125 as @a[dx=1.25,dy=1.25,dz=1.25,gamemode=!spectator,limit=1] at @s run function dke:cr/hit_raid
