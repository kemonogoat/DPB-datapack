execute if entity @s[type=player] run scoreboard players set $$dke.global dke.next_type 9
function dke:dragons/reset_tag
tag @s[type=minecraft:ender_dragon] add dke.type.elder
execute if predicate dke:scores/edk_easy run data modify entity @s CustomName set value [{"text":"","color":"dark_purple"},{"text":"Fledgeling "},{"text":"Elder Dragon"}]
execute if predicate dke:scores/edk_med run data modify entity @s CustomName set value [{"text":"","color":"dark_purple"},{"text":"Powerful "},{"text":"Elder Dragon"}]
execute if predicate dke:scores/edk_hard run data modify entity @s CustomName set value [{"text":"","color":"dark_purple"},{"text":"Cruel "},{"text":"Elder Dragon"}]
execute if predicate dke:scores/edk_immortal run data modify entity @s CustomName set value [{"text":"","color":"dark_purple"},{"text":"Immortal "},{"text":"Elder Dragon"}]
execute if predicate dke:scores/edk_ferocious run data modify entity @s CustomName set value [{"text":"","color":"dark_purple"},{"text":"Ferocious "},{"text":"Elder Dragon"}]
data modify entity @s[type=minecraft:ender_dragon] Silent set value 0b