execute if entity @s[type=player] run scoreboard players set $$dke.global dke.next_type 5
function dke:dragons/reset_tag
tag @s[type=minecraft:ender_dragon] add dke.type.frost
execute if predicate dke:scores/edk_easy run data modify entity @s CustomName set value [{"text":"","color":"blue"},{"text":"Fledgeling "},{"text":"Frost Dragon"}]
execute if predicate dke:scores/edk_med run data modify entity @s CustomName set value [{"text":"","color":"blue"},{"text":"Powerful "},{"text":"Frost Dragon"}]
execute if predicate dke:scores/edk_hard run data modify entity @s CustomName set value [{"text":"","color":"blue"},{"text":"Cruel "},{"text":"Frost Dragon"}]
execute if predicate dke:scores/edk_immortal run data modify entity @s CustomName set value [{"text":"","color":"blue"},{"text":"Immortal "},{"text":"Frost Dragon"}]
execute if predicate dke:scores/edk_ferocious run data modify entity @s CustomName set value [{"text":"","color":"blue"},{"text":"Ferocious "},{"text":"Frost Dragon"}]
data modify entity @s[type=minecraft:ender_dragon] Silent set value 0b
effect clear @s[type=minecraft:ender_dragon]