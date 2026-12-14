# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# no lo mataron: manda lo acumulado al dragon y suena la xp (nivel)
scoreboard players operation $lsh dke.cr = @s dke.lsh
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:cr/ls_heal_d
execute as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 1 1
scoreboard players add @s dke.crn 1
execute if score @s dke.crn matches 2.. run return run function dke:cr/ls_end
function dke:cr/ls_move
scoreboard players set @s dke.crs 0
