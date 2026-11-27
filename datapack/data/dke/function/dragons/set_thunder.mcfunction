execute if entity @s[type=player] run scoreboard players set $$dke.global dke.next_type 13
function dke:dragons/reset_tag
tag @s[type=minecraft:ender_dragon] add dke.type.thunder
execute if predicate dke:scores/edk_easy run data modify entity @s CustomName set value [{"text":"","color":"#9ebdff"},{"text":"Fledgeling "},{"text":"Thunder Dragon"}]
execute if predicate dke:scores/edk_med run data modify entity @s CustomName set value [{"text":"","color":"#9ebdff"},{"text":"Powerful "},{"text":"Thunder Dragon"}]
execute if predicate dke:scores/edk_hard run data modify entity @s CustomName set value [{"text":"","color":"#9ebdff"},{"text":"Cruel "},{"text":"Thunder Dragon"}]
execute if predicate dke:scores/edk_immortal run data modify entity @s CustomName set value [{"text":"","color":"#9ebdff"},{"text":"Immortal "},{"text":"Thunder Dragon"}]
execute if predicate dke:scores/edk_ferocious run data modify entity @s CustomName set value [{"text":"","color":"#9ebdff"},{"text":"Ferocious "},{"text":"Thunder Dragon"}]
data modify entity @s[type=minecraft:ender_dragon] Silent set value 0b
effect clear @s[type=minecraft:ender_dragon]