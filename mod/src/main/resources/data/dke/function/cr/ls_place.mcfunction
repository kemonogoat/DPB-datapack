# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# ejecutor: en un marcador de torre (y=64). Coloca al blaze DETRAS de la torre (7 bloques mas lejos del centro de la isla) a ras de suelo, en su base. Si ahi no hay suelo (vacio), lo deja sobre la cima de la torre
execute facing 0 64 0 positioned ^ ^ ^-7 positioned over motion_blocking positioned ~ ~2 ~ run tp @e[type=minecraft:blaze,tag=dke.ls.b,limit=1] ~ ~ ~
execute store result score $y dke.cr run data get entity @e[type=minecraft:blaze,tag=dke.ls.b,limit=1] Pos[1] 1
execute if score $y dke.cr matches ..30 positioned over motion_blocking positioned ~ ~2 ~ run tp @e[type=minecraft:blaze,tag=dke.ls.b,limit=1] ~ ~ ~
