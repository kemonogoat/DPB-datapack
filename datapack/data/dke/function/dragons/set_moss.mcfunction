execute if entity @s[type=player] run scoreboard players set $$dke.global dke.next_type 2
function dke:dragons/reset_tag
tag @s[type=minecraft:ender_dragon] add dke.type.moss
execute if predicate dke:scores/edk_easy run data modify entity @s CustomName set value [{"text":"","color":"green"},{"text":"Fledgeling "},{"text":"Mossy Dragon"}]
execute if predicate dke:scores/edk_med run data modify entity @s CustomName set value [{"text":"","color":"green"},{"text":"Powerful "},{"text":"Mossy Dragon"}]
execute if predicate dke:scores/edk_hard run data modify entity @s CustomName set value [{"text":"","color":"green"},{"text":"Cruel "},{"text":"Mossy Dragon"}]
execute if predicate dke:scores/edk_immortal run data modify entity @s CustomName set value [{"text":"","color":"green"},{"text":"Immortal "},{"text":"Mossy Dragon"}]
execute if predicate dke:scores/edk_ferocious run data modify entity @s CustomName set value [{"text":"","color":"green"},{"text":"Ferocious "},{"text":"Mossy Dragon"}]
data modify entity @s[type=minecraft:ender_dragon] Silent set value 0b
effect clear @s[type=minecraft:ender_dragon]