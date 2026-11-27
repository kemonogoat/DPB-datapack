execute if entity @s[type=player] run scoreboard players set $$dke.global dke.next_type 12
function dke:dragons/reset_tag
tag @s[type=minecraft:ender_dragon] add dke.type.desert
execute if predicate dke:scores/edk_easy run data modify entity @s CustomName set value [{"text":"","color":"#ffebb5"},{"text":"Fledgeling "},{"text":"Desert Dragon"}]
execute if predicate dke:scores/edk_med run data modify entity @s CustomName set value [{"text":"","color":"#ffebb5"},{"text":"Powerful "},{"text":"Desert Dragon"}]
execute if predicate dke:scores/edk_hard run data modify entity @s CustomName set value [{"text":"","color":"#ffebb5"},{"text":"Cruel "},{"text":"Desert Dragon"}]
execute if predicate dke:scores/edk_immortal run data modify entity @s CustomName set value [{"text":"","color":"#ffebb5"},{"text":"Immortal "},{"text":"Desert Dragon"}]
execute if predicate dke:scores/edk_ferocious run data modify entity @s CustomName set value [{"text":"","color":"#ffebb5"},{"text":"Ferocious "},{"text":"Desert Dragon"}]
data modify entity @s[type=minecraft:ender_dragon] Silent set value 0b
effect clear @s[type=minecraft:ender_dragon]