execute if entity @s[type=player] run scoreboard players set $$dke.global dke.next_type 3
function dke:dragons/reset_tag
tag @s[type=minecraft:ender_dragon] add dke.type.warped
execute if predicate dke:scores/edk_easy run data modify entity @s CustomName set value [{"text":"","color":"#2dc2ba"},{"text":"Fledgeling "},{"text":"Warped Dragon"}]
execute if predicate dke:scores/edk_med run data modify entity @s CustomName set value [{"text":"","color":"#2dc2ba"},{"text":"Powerful "},{"text":"Warped Dragon"}]
execute if predicate dke:scores/edk_hard run data modify entity @s CustomName set value [{"text":"","color":"#2dc2ba"},{"text":"Cruel "},{"text":"Warped Dragon"}]
execute if predicate dke:scores/edk_immortal run data modify entity @s CustomName set value [{"text":"","color":"#2dc2ba"},{"text":"Immortal "},{"text":"Warped Dragon"}]
execute if predicate dke:scores/edk_ferocious run data modify entity @s CustomName set value [{"text":"","color":"#2dc2ba"},{"text":"Ferocious "},{"text":"Warped Dragon"}]
data modify entity @s[type=minecraft:ender_dragon] Silent set value 0b
effect clear @s[type=minecraft:ender_dragon]