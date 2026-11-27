execute if entity @s[type=player] run scoreboard players set $$dke.global dke.next_type 7
function dke:dragons/reset_tag
tag @s[type=minecraft:ender_dragon] add dke.type.skeletal
execute if predicate dke:scores/edk_easy run data modify entity @s CustomName set value [{"text":"","color":"#fff8de"},{"text":"Fledgeling "},{"text":"Skeletal Dragon"}]
execute if predicate dke:scores/edk_med run data modify entity @s CustomName set value [{"text":"","color":"#fff8de"},{"text":"Powerful "},{"text":"Skeletal Dragon"}]
execute if predicate dke:scores/edk_hard run data modify entity @s CustomName set value [{"text":"","color":"#fff8de"},{"text":"Cruel "},{"text":"Skeletal Dragon"}]
execute if predicate dke:scores/edk_immortal run data modify entity @s CustomName set value [{"text":"","color":"#fff8de"},{"text":"Immortal "},{"text":"Skeletal Dragon"}]
execute if predicate dke:scores/edk_ferocious run data modify entity @s CustomName set value [{"text":"","color":"#fff8de"},{"text":"Ferocious "},{"text":"Skeletal Dragon"}]
data modify entity @s[type=minecraft:ender_dragon] Silent set value 0b
effect clear @s[type=minecraft:ender_dragon]