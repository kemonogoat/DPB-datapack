# enderman -> dragon (inmovil en el centro, aun en dialogo, 1024 HP, vulnerable para poder saltar el dialogo)
execute as @e[tag=dke.seqmob] at @s run particle minecraft:poof ~ ~0.5 ~ 0.3 0.8 0.3 0.05 30 force
kill @e[tag=dke.seqmob]
execute as @e[type=minecraft:ender_dragon,tag=dke.seqd] run function dke:compat/seq_dragon_show_do
