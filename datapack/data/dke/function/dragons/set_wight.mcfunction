execute if entity @s[type=player] run scoreboard players set $$dke.global dke.next_type 10
function dke:dragons/reset_tag
tag @s[type=minecraft:ender_dragon] add dke.type.wight
execute if predicate dke:scores/edk_easy run data modify entity @s CustomName set value [{"text":"","color":"#ffe0fe"},{"text":"Fledgeling "},{"text":"Dragon Wight"}]
execute if predicate dke:scores/edk_med run data modify entity @s CustomName set value [{"text":"","color":"#ffe0fe"},{"text":"Powerful "},{"text":"Dragon Wight"}]
execute if predicate dke:scores/edk_hard run data modify entity @s CustomName set value [{"text":"","color":"#ffe0fe"},{"text":"Cruel "},{"text":"Dragon Wight"}]
execute if predicate dke:scores/edk_immortal run data modify entity @s CustomName set value [{"text":"","color":"#ffe0fe"},{"text":"Immortal "},{"text":"Dragon Wight"}]
execute if predicate dke:scores/edk_ferocious run data modify entity @s CustomName set value [{"text":"","color":"#ffe0fe"},{"text":"Ferocious "},{"text":"Dragon Wight"}]
data modify entity @s[type=minecraft:ender_dragon] Silent set value 1b
effect clear @s[type=minecraft:ender_dragon]