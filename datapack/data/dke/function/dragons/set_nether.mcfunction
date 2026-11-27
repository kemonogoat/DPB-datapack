execute if entity @s[type=player] run scoreboard players set $$dke.global dke.next_type 8
function dke:dragons/reset_tag
tag @s[type=minecraft:ender_dragon] add dke.type.nether
execute if predicate dke:scores/edk_easy run data modify entity @s CustomName set value [{"text":"","color":"gold"},{"text":"Fledgeling "},{"text":"Blazing Dragon"}]
execute if predicate dke:scores/edk_med run data modify entity @s CustomName set value [{"text":"","color":"gold"},{"text":"Powerful "},{"text":"Blazing Dragon"}]
execute if predicate dke:scores/edk_hard run data modify entity @s CustomName set value [{"text":"","color":"gold"},{"text":"Cruel "},{"text":"Blazing Dragon"}]
execute if predicate dke:scores/edk_immortal run data modify entity @s CustomName set value [{"text":"","color":"gold"},{"text":"Immortal "},{"text":"Blazing Dragon"}]
execute if predicate dke:scores/edk_ferocious run data modify entity @s CustomName set value [{"text":"","color":"gold"},{"text":"Ferocious "},{"text":"Blazing Dragon"}]
data modify entity @s[type=minecraft:ender_dragon] Silent set value 0b
effect clear @s[type=minecraft:ender_dragon]