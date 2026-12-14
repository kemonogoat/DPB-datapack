# DPB mod 1.0.69: parte de GOLDEN SPEAR (Prime)
# cada tick mientras $ga>=1 (llamado desde p2/sched)
scoreboard players add $ga dke.sq 1
scoreboard players operation $gm dke.sq = $ga dke.sq
scoreboard players remove $gm dke.sq 2
scoreboard players set $30 dke.sq 30
scoreboard players operation $gm dke.sq %= $30 dke.sq
execute if score $ga dke.sq matches 2..122 if score $gm dke.sq matches 0 as @a[gamemode=!spectator,predicate=dke:dragon_lair] at @s run function dke:gsp/spawn
execute if score $ga dke.sq matches 160.. run scoreboard players set $ga dke.sq 0
