execute if entity @s[type=player] run scoreboard players set $$dke.global dke.next_type 14
function dke:dragons/reset_tag
tag @s[type=minecraft:ender_dragon] add dke.type.artillery
execute if predicate dke:scores/edk_easy run data modify entity @s CustomName set value [{"text":"","color":"gray"},{"text":"Fledgeling "},{"text":"Artillery Dragon"}]
execute if predicate dke:scores/edk_med run data modify entity @s CustomName set value [{"text":"","color":"gray"},{"text":"Powerful "},{"text":"Artillery Dragon"}]
execute if predicate dke:scores/edk_hard run data modify entity @s CustomName set value [{"text":"","color":"gray"},{"text":"Cruel "},{"text":"Artillery Dragon"}]
execute if predicate dke:scores/edk_immortal run data modify entity @s CustomName set value [{"text":"","color":"gray"},{"text":"Immortal "},{"text":"Artillery Dragon"}]
execute if predicate dke:scores/edk_ferocious run data modify entity @s CustomName set value [{"text":"","color":"gray"},{"text":"Ferocious "},{"text":"Artillery Dragon"}]
data modify entity @s[type=minecraft:ender_dragon] Silent set value 0b
effect clear @s[type=minecraft:ender_dragon]