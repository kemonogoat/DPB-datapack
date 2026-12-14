# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# Ultimate v228: explosion de BLAST sin creeper: efecto del mod (/dpbvfx blastwave: destello, 3 ondas, bolitas, humo negro, chispas, llamitas solo visuales) + dano por franjas parecido al creeper normal (radio 6, 40 en el centro) / ejecutor: jugador con 100 de carga / forzar: /function dke:force/crystal_raid_mob_v {v:3} y recibir 5 impactos
# 1,5 bloques justo delante del jugador (horizontal)
scoreboard players set @s dke.cbc 0
scoreboard players set @s dke.cbt 0
execute rotated ~ 0 positioned ^ ^ ^1.5 run function dke:cr/bt_wave
