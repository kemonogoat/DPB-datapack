# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# Ultimate v221: anillo rojo del mod al armarse; ejecutor: mina / forzar: Crystal Raid o Chimera
data modify entity @s brightness set value {sky:15,block:15}
data modify entity @s Glowing set value 1b
function dke:dv/c {c:"ring ~ ~0.1 ~ ff3020 2.5 12"}
playsound minecraft:block.tripwire.click_on hostile @a[distance=..20] ~ ~ ~ 1 1.2
