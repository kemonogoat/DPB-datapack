attribute @s minecraft:generic.max_health base set 750.0
data modify entity @s Health set value 750.0f
execute unless score $$dke.global dke.next_type matches 0.. store result score @s dke.type run random value 8..10
execute if score $$dke.total dke.edk matches 20 run scoreboard players set @s dke.type 100
execute if score $$dke.total dke.edk matches 30 run scoreboard players set @s dke.type 101
execute if score $$dke.global dke.next_type matches 0.. run scoreboard players operation @s dke.type = $$dke.global dke.next_type
function dke:dragons/dragon_buff_easy/assign_tag
execute if entity @s[tag=dke.type.vanilla] run data modify entity @s CustomName set value [{"text":"Immortal "},{"translate":"entity.minecraft.ender_dragon"}]
execute if entity @s[tag=dke.type.zombie] run data modify entity @s CustomName set value [{"text":"","color":"#428c47"},{"text":"Immortal "},{"text":"Zombified Dragon"}]
execute if entity @s[tag=dke.type.moss] run data modify entity @s CustomName set value [{"text":"","color":"green"},{"text":"Immortal "},{"text":"Mossy Dragon"}]
execute if entity @s[tag=dke.type.warped] run data modify entity @s CustomName set value [{"text":"","color":"#2dc2ba"},{"text":"Immortal "},{"text":"Warped Dragon"}]
execute if entity @s[tag=dke.type.sculk] run data modify entity @s CustomName set value [{"text":"","color":"aqua"},{"text":"Immortal "},{"text":"Sculk Dragon"}]
execute if entity @s[tag=dke.type.frost] run data modify entity @s CustomName set value [{"text":"","color":"blue"},{"text":"Immortal "},{"text":"Frost Dragon"}]
execute if entity @s[tag=dke.type.tyrant] run data modify entity @s CustomName set value [{"text":"","color":"dark_gray"},{"text":"Immortal "},{"text":"Dragon Tyrant"}]
execute if entity @s[tag=dke.type.skeletal] run data modify entity @s CustomName set value [{"text":"","color":"#fff8de"},{"text":"Immortal "},{"text":"Skeletal Dragon"}]
execute if entity @s[tag=dke.type.nether] run data modify entity @s CustomName set value [{"text":"","color":"gold"},{"text":"Immortal "},{"text":"Blazing Dragon"}]
execute if entity @s[tag=dke.type.elder] run data modify entity @s CustomName set value [{"text":"","color":"dark_purple"},{"text":"Immortal "},{"text":"Elder Dragon"}]
execute if entity @s[tag=dke.type.wight] run data modify entity @s CustomName set value [{"text":"","color":"#ffe0fe"},{"text":"Immortal "},{"text":"Dragon Wight"}]
execute if entity @s[tag=dke.type.beacon] run data modify entity @s CustomName set value [{"text":"","color":"#b8feff"},{"text":"Immortal "},{"text":"Beacon Dragon"}]
execute if entity @s[tag=dke.type.desert] run data modify entity @s CustomName set value [{"text":"","color":"#ffebb5"},{"text":"Immortal "},{"text":"Desert Dragon"}]
execute if entity @s[tag=dke.type.thunder] run data modify entity @s CustomName set value [{"text":"","color":"#9ebdff"},{"text":"Immortal "},{"text":"Thunder Dragon"}]
execute if entity @s[tag=dke.type.artillery] run data modify entity @s CustomName set value [{"text":"","color":"gray"},{"text":"Immortal "},{"text":"Artillery Dragon"}]
execute if entity @s[tag=dke.type.last] run data modify entity @s CustomName set value [{"text":"","color":"light_purple"},{"text":"The Last Dragon"}]
execute if entity @s[tag=dke.type.10k] run data modify entity @s CustomName set value [{"text":"","color":"#f7da63"},{"text":"10,000 Dragon"}]