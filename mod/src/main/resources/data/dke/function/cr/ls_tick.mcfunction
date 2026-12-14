# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# v47 LIFE STEAL (blaze, crv 7, glow rojo). 2 rondas. crs 0 inicio | 1 acumulando (invulnerable; cada 20 ticks sale una particula de redstone del jugador al blaze, +10 hp al llegar; 10 = 100 hp) | 2 vulnerable 200 ticks (1 golpe lo mata) y al acabar cura 100 hp al dragon (acumulado en dke.lsh). dke.crn = rondas hechas
tag @s add dke.ls.b
# v58: sube lentamente
tp @s ~ ~0.015 ~
execute unless entity @a[predicate=dke:dragon_lair,gamemode=!spectator,limit=1] run return run function dke:cr/ls_end
execute if score @s dke.crs matches 0 run function dke:cr/ls_init
execute if score @s dke.crs matches 1 run function dke:cr/ls_acc
execute if score @s dke.crs matches 2 run function dke:cr/ls_vul
