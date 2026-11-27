execute if entity @s[type=player] run scoreboard players set $$dke.global dke.next_type 1
function dke:dragons/reset_tag
tag @s[type=minecraft:ender_dragon] add dke.type.zombie
execute if predicate dke:scores/edk_easy run data modify entity @s CustomName set value [{"text":"","color":"#428c47"},{"text":"Fledgeling "},{"text":"Zombified Dragon"}]
execute if predicate dke:scores/edk_med run data modify entity @s CustomName set value [{"text":"","color":"#428c47"},{"text":"Powerful "},{"text":"Zombified Dragon"}]
execute if predicate dke:scores/edk_hard run data modify entity @s CustomName set value [{"text":"","color":"#428c47"},{"text":"Cruel "},{"text":"Zombified Dragon"}]
execute if predicate dke:scores/edk_immortal run data modify entity @s CustomName set value [{"text":"","color":"#428c47"},{"text":"Immortal "},{"text":"Zombified Dragon"}]
execute if predicate dke:scores/edk_ferocious run data modify entity @s CustomName set value [{"text":"","color":"#428c47"},{"text":"Ferocious "},{"text":"Zombified Dragon"}]
data modify entity @s[type=minecraft:ender_dragon] Silent set value 0b
effect clear @s[type=minecraft:ender_dragon]