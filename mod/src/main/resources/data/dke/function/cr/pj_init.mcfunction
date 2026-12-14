# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# Ultimate v234: SONIC: proyectil del mod (bola cian pixelada + linea blanca + ondas sculk) / ejecutor: el que dispara / forzar: /function dke:force/crystal_raid_mob_v {v:4}
# Ultimate v228: BLAST: cometa del mod (bola por capas, cola, humo negro, rayitas) en vez de la estela naranja / ejecutor: el que dispara / forzar: /function dke:force/crystal_raid_mob_v {v:3}
# Ultimate v221: estela del mod: naranja en las cargas de BLAST, cian en los fragmentos de SONIC; ejecutor: el que dispara / forzar: Crystal Raid o Chimera
# ejecutor: el que dispara, en su posicion. Inicia el proyectil marcado dke.cr.pjn y lo orienta al centro del cuerpo (+0.9) del jugador mas cercano
scoreboard players set @e[type=minecraft:item_display,tag=dke.cr.pjn] dke.cpa 0
scoreboard players set @e[type=minecraft:item_display,tag=dke.cr.pjn] dke.cpv 0
scoreboard players set @e[type=minecraft:item_display,tag=dke.cr.pjn] dke.cpd 0
scoreboard players operation @e[type=minecraft:item_display,tag=dke.cr.pjn] dke.cpu = $cu dke.cr
scoreboard players operation @e[type=minecraft:item_display,tag=dke.cr.pjn] dke.cpk = $hk dke.cr
execute as @e[type=minecraft:item_display,tag=dke.cr.pjn] at @s positioned ~ ~-0.9 ~ facing entity @p[gamemode=!spectator,distance=..49] feet run tp @s ~ ~0.9 ~ ~ ~
execute if score $sp dke.cr matches 1 as @e[type=minecraft:item_display,tag=dke.cr.pjn] at @s run function dke:cr/sn_dev
# DPB mod 1.0.19: BLAST vuelve a su cometa VFX (bola de fuego, cola, humo negro y rayitas; v228), sin el proyectil pixelado de 1.0.5 / ejecutor: el que dispara / forzar: /function dke:force/crystal_raid_mob_v {v:3}
# DPB mod 1.0.22: cometa del BLAST el doble de grande (0.45 -> 0.9) / ejecutor: el que dispara / forzar: /function dke:force/crystal_raid_mob_v {v:3}
execute as @e[type=minecraft:item_display,tag=dke.cr.pjn,scores={dke.cpt=3}] run function dke:dv/c {c:"comet @s 0.9"}
execute as @e[type=minecraft:item_display,tag=dke.cr.pjn,scores={dke.cpt=4}] run function dke:dv/c {c:"sonic @s 0.3"}
tag @e[type=minecraft:item_display,tag=dke.cr.pjn] remove dke.cr.pjn
