scoreboard players set $tpt dke.cb 0
execute as @r[predicate=dke:dragon_lair,gamemode=!spectator,tag=!dke.cb.tgt] if score @s dke.pid matches 0.. run scoreboard players operation $tp dke.cb = @s dke.pid
