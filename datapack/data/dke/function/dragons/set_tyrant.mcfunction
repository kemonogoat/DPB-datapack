execute if entity @s[type=player] run scoreboard players set $$dke.global dke.next_type 6
function dke:dragons/reset_tag
tag @s[type=minecraft:ender_dragon] add dke.type.tyrant
execute if predicate dke:scores/edk_easy run data modify entity @s CustomName set value [{"text":"","color":"dark_gray"},{"text":"Fledgeling "},{"text":"Dragon Tyrant"}]
execute if predicate dke:scores/edk_med run data modify entity @s CustomName set value [{"text":"","color":"dark_gray"},{"text":"Powerful "},{"text":"Dragon Tyrant"}]
execute if predicate dke:scores/edk_hard run data modify entity @s CustomName set value [{"text":"","color":"dark_gray"},{"text":"Cruel "},{"text":"Dragon Tyrant"}]
execute if predicate dke:scores/edk_immortal run data modify entity @s CustomName set value [{"text":"","color":"dark_gray"},{"text":"Immortal "},{"text":"Dragon Tyrant"}]
execute if predicate dke:scores/edk_ferocious run data modify entity @s CustomName set value [{"text":"","color":"dark_gray"},{"text":"Ferocious "},{"text":"Dragon Tyrant"}]
data modify entity @s[type=minecraft:ender_dragon] Silent set value 0b
effect clear @s[type=minecraft:ender_dragon]