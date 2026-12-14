# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# Ultimate v233: arreglo: al tocar al jugador ray_end se ejecuta a la altura del rayo (antes 0,9 mas abajo: el rayo acababa en los pies y hit_ray no encontraba al jugador) / ejecutor: vara del blaze / forzar: /function dke:force/crystal_raid_mob_v {v:0}
# Ultimate v227: el rayo ya no atraviesa al jugador: se calcula primero y se dibuja al final (cr/ray_end) desde el marcador de salida dke.cr.rs hasta el impacto o hasta 100 bloques; ejecutor: vara del blaze / forzar: /function dke:force/crystal_raid_mob_v {v:0}
# rayo de 0,5 bloques por paso (100 bloques), atraviesa bloques; hitbox = esfera de 0,5 de radio en el pecho ($cv: 0 fuego, 1 hielo)
scoreboard players add $n dke.cr 1
execute if score $n dke.cr matches 1 run summon minecraft:marker ~ ~ ~ {Tags:["dke.cr.rs"]}
execute positioned ~ ~-0.9 ~ if entity @a[gamemode=!spectator,distance=..0.5,limit=1] positioned ~ ~0.9 ~ run return run function dke:cr/ray_end
execute if score $n dke.cr matches 200.. run return run function dke:cr/ray_end
execute positioned ^ ^ ^0.5 run function dke:cr/ray
