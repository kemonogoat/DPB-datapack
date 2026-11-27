execute if entity @s[type=player] run scoreboard players set $$dke.global dke.next_type 11
function dke:dragons/reset_tag
tag @s[type=minecraft:ender_dragon] add dke.type.beacon
execute if predicate dke:scores/edk_easy run data modify entity @s CustomName set value [{"text":"","color":"#b8feff"},{"text":"Fledgeling "},{"text":"Beacon Dragon"}]
execute if predicate dke:scores/edk_med run data modify entity @s CustomName set value [{"text":"","color":"#b8feff"},{"text":"Powerful "},{"text":"Beacon Dragon"}]
execute if predicate dke:scores/edk_hard run data modify entity @s CustomName set value [{"text":"","color":"#b8feff"},{"text":"Cruel "},{"text":"Beacon Dragon"}]
execute if predicate dke:scores/edk_immortal run data modify entity @s CustomName set value [{"text":"","color":"#b8feff"},{"text":"Immortal "},{"text":"Beacon Dragon"}]
execute if predicate dke:scores/edk_ferocious run data modify entity @s CustomName set value [{"text":"","color":"#b8feff"},{"text":"Ferocious "},{"text":"Beacon Dragon"}]
data modify entity @s[type=minecraft:ender_dragon] Silent set value 0b