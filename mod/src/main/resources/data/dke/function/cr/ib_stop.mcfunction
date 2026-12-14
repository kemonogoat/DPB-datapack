# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# Ultimate v233: nieve (snowto) en el rayo del rebote / ejecutor: proyectil de hielo / forzar: /function dke:force/crystal_raid_mob_v {v:1}
# Ultimate v222: si no impacta, el 1.er tramo se detiene en una esfera: destello grande + anillo azul + chispas del mod; ejecutor: proyectil de hielo / forzar: Crystal Raid o Chimera
# fin del tramo: el 1.o se detiene 1 s en una esfera; el 2.o desaparece
execute at @s run function dke:dv/c {c:"sparks ~ ~ ~ dff4ff 14 0.3 14"}
# Ultimate v227: 2.o tramo (rebote): dibuja el rayo antes de borrarse (antes cr/ib_go lo intentaba con el proyectil ya muerto) / ejecutor: proyectil de hielo / forzar: /function dke:force/crystal_raid_mob_v {v:1}
execute if score @s dke.cpa matches 1.. at @e[type=minecraft:marker,tag=dke.cr.ibs,limit=1] run function dke:dv/c {c:"beamto ~ ~ ~ @e[type=minecraft:marker,tag=dke.cr.ibc,limit=1] 8fd8ff 0.45 6"}
execute if score @s dke.cpa matches 1.. at @e[type=minecraft:marker,tag=dke.cr.ibs,limit=1] run function dke:dv/c {c:"snowto ~ ~ ~ @e[type=minecraft:marker,tag=dke.cr.ibc,limit=1] 24 30"}
execute if score @s dke.cpa matches 1.. run return run kill @s
execute at @s run function dke:dv/c {c:"flash ~ ~ ~ 8fd8ff 4 8"}
execute at @s run function dke:dv/c {c:"ring ~ ~ ~ 8fd8ff 3 10"}
tag @s add dke.cr.ibb
scoreboard players set @s dke.lst 0
