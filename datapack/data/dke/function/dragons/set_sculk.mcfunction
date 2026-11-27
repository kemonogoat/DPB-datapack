execute if entity @s[type=player] run scoreboard players set $$dke.global dke.next_type 4
function dke:dragons/reset_tag
tag @s[type=minecraft:ender_dragon] add dke.type.sculk
execute if predicate dke:scores/edk_easy run data modify entity @s CustomName set value [{"text":"","color":"aqua"},{"text":"Fledgeling "},{"text":"Sculk Dragon"}]
execute if predicate dke:scores/edk_med run data modify entity @s CustomName set value [{"text":"","color":"aqua"},{"text":"Powerful "},{"text":"Sculk Dragon"}]
execute if predicate dke:scores/edk_hard run data modify entity @s CustomName set value [{"text":"","color":"aqua"},{"text":"Cruel "},{"text":"Sculk Dragon"}]
execute if predicate dke:scores/edk_immortal run data modify entity @s CustomName set value [{"text":"","color":"aqua"},{"text":"Immortal "},{"text":"Sculk Dragon"}]
execute if predicate dke:scores/edk_ferocious run data modify entity @s CustomName set value [{"text":"","color":"aqua"},{"text":"Ferocious "},{"text":"Sculk Dragon"}]
data modify entity @s[type=minecraft:ender_dragon] Silent set value 0b
effect clear @s[type=minecraft:ender_dragon]