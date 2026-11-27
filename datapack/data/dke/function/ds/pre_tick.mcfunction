scoreboard players remove $dsp dke.sq 1
scoreboard players operation $dm dke.sq = $dsp dke.sq
scoreboard players set $4k dke.sq 4
scoreboard players operation $dm dke.sq %= $4k dke.sq
execute if score $dm dke.sq matches 0 as @e[type=minecraft:marker,tag=dke.ds.kj] at @s run function dke:ds/kanji
execute if score $dsp dke.sq matches 0 run function dke:ds/pre_end
