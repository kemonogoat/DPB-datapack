# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# ejecutor: en un marcador de torre (y=64). Igual que ls_place pero para el mob con tag dke.cr.fpn
execute facing 0 64 0 positioned ^ ^ ^-7 positioned over motion_blocking positioned ~ ~2 ~ run tp @e[tag=dke.cr.fpn,limit=1] ~ ~ ~
execute store result score $y dke.cr run data get entity @e[tag=dke.cr.fpn,limit=1] Pos[1] 1
execute if score $y dke.cr matches ..30 positioned over motion_blocking positioned ~ ~2 ~ run tp @e[tag=dke.cr.fpn,limit=1] ~ ~ ~
