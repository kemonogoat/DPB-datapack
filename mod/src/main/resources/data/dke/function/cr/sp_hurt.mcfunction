# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# ejecutor: jugador alcanzado por el tridente. 10 hp, sonido de tridente golpeando una entidad, +1 impacto; a los 3 se genera la jaula
damage @s 10 minecraft:trident
playsound minecraft:item.trident.hit hostile @a[distance=..40] ~ ~ ~ 2 1
scoreboard players add @s dke.spc 1
execute if score @s dke.spc matches 3.. if entity @e[type=minecraft:marker,tag=dke.cr.cg,limit=1] run scoreboard players set @s dke.spc 2
execute if score @s dke.spc matches 3.. run function dke:cr/sp_cage
