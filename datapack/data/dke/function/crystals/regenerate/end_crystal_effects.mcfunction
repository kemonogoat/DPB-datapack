playsound block.enchantment_table.use hostile @s ~ ~ ~ 0.7 0.7
playsound entity.generic.explode hostile @s ~ ~ ~ 0.455 1.2
tellraw @s ["",{"text":"An End Crystal has regenerated!","color":"light_purple"}]
execute if entity @e[predicate=dke:dragon_lair,predicate=dke:end_crystal/10k,tag=!dke.informed,limit=1] run tellraw @a ["",{"text":"A 10,000 Crystal has been created!","color":"#f7da63"}]
tag @n[predicate=dke:dragon_lair,predicate=dke:end_crystal/10k,tag=!dke.informed] add dke.informed