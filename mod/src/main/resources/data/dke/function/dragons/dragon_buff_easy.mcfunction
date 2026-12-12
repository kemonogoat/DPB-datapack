attribute @s minecraft:generic.max_health base set 250.0
data modify entity @s Health set value 250.0f
execute unless score $$dke.global dke.next_type matches 0.. unless score $$dke.total dke.edk matches 1 store result score @s dke.type run random value 1..5
execute unless score $$dke.global dke.next_type matches 0.. if score $$dke.total dke.edk matches 1 run scoreboard players set @s dke.type 0
execute if score $$dke.total dke.edk matches 20 run scoreboard players set @s dke.type 100
execute if score $$dke.total dke.edk matches 30 run scoreboard players set @s dke.type 101
execute if score $$dke.global dke.next_type matches 0.. run scoreboard players operation @s dke.type = $$dke.global dke.next_type
function dke:dragons/dragon_buff_easy/assign_tag
execute if entity @s[tag=dke.type.vanilla] if predicate dke:scores/edk_fledgeling run data modify entity @s CustomName set value [{"text":"Fledgeling "},{"translate":"entity.minecraft.ender_dragon"}]
execute if entity @s[tag=dke.type.zombie] run data modify entity @s CustomName set value [{"text":"","color":"#428c47"},{"text":"Fledgeling "},{"text":"Zombified Dragon"}]
execute if entity @s[tag=dke.type.moss] run data modify entity @s CustomName set value [{"text":"","color":"green"},{"text":"Fledgeling "},{"text":"Mossy Dragon"}]
execute if entity @s[tag=dke.type.warped] run data modify entity @s CustomName set value [{"text":"","color":"#2dc2ba"},{"text":"Fledgeling "},{"text":"Warped Dragon"}]
execute if entity @s[tag=dke.type.sculk] run data modify entity @s CustomName set value [{"text":"","color":"aqua"},{"text":"Fledgeling "},{"text":"Sculk Dragon"}]
execute if entity @s[tag=dke.type.frost] run data modify entity @s CustomName set value [{"text":"","color":"blue"},{"text":"Fledgeling "},{"text":"Frost Dragon"}]
execute if entity @s[tag=dke.type.tyrant] run data modify entity @s CustomName set value [{"text":"","color":"dark_gray"},{"text":"Fledgeling "},{"text":"Dragon Tyrant"}]
execute if entity @s[tag=dke.type.skeletal] run data modify entity @s CustomName set value [{"text":"","color":"#fff8de"},{"text":"Fledgeling "},{"text":"Skeletal Dragon"}]
execute if entity @s[tag=dke.type.nether] run data modify entity @s CustomName set value [{"text":"","color":"gold"},{"text":"Fledgeling "},{"text":"Blazing Dragon"}]
execute if entity @s[tag=dke.type.elder] run data modify entity @s CustomName set value [{"text":"","color":"dark_purple"},{"text":"Fledgeling "},{"text":"Elder Dragon"}]
execute if entity @s[tag=dke.type.wight] run data modify entity @s CustomName set value [{"text":"","color":"#ffe0fe"},{"text":"Fledgeling "},{"text":"Dragon Wight"}]
execute if entity @s[tag=dke.type.beacon] run data modify entity @s CustomName set value [{"text":"","color":"#b8feff"},{"text":"Fledgeling "},{"text":"Beacon Dragon"}]
execute if entity @s[tag=dke.type.desert] run data modify entity @s CustomName set value [{"text":"","color":"#ffebb5"},{"text":"Fledgeling "},{"text":"Desert Dragon"}]
execute if entity @s[tag=dke.type.thunder] run data modify entity @s CustomName set value [{"text":"","color":"#9ebdff"},{"text":"Fledgeling "},{"text":"Thunder Dragon"}]
execute if entity @s[tag=dke.type.artillery] run data modify entity @s CustomName set value [{"text":"","color":"gray"},{"text":"Fledgeling "},{"text":"Artillery Dragon"}]
execute if entity @s[tag=dke.type.last] run data modify entity @s CustomName set value [{"text":"","color":"light_purple"},{"text":"The Last Dragon"}]
execute if entity @s[tag=dke.type.10k] run data modify entity @s CustomName set value [{"text":"","color":"#f7da63"},{"text":"10,000 Dragon"}]