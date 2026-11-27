execute if entity @s[type=player] run scoreboard players set $$dke.global dke.next_type 0
function dke:dragons/reset_tag
tag @s[type=minecraft:ender_dragon] add dke.type.vanilla
execute if predicate dke:scores/edk_easy run data modify entity @s CustomName set value [{"text":"","color":"white"},{"text":"Fledgeling "},{"translate":"entity.minecraft.ender_dragon"}]
execute if predicate dke:scores/edk_med run data modify entity @s CustomName set value [{"text":"","color":"white"},{"text":"Powerful "},{"translate":"entity.minecraft.ender_dragon"}]
execute if predicate dke:scores/edk_hard run data modify entity @s CustomName set value [{"text":"","color":"white"},{"text":"Cruel "},{"translate":"entity.minecraft.ender_dragon"}]
execute if predicate dke:scores/edk_immortal run data modify entity @s CustomName set value [{"text":"","color":"white"},{"text":"Immortal "},{"translate":"entity.minecraft.ender_dragon"}]
execute if predicate dke:scores/edk_ferocious run data modify entity @s CustomName set value [{"text":"","color":"white"},{"text":"Ferocious "},{"translate":"entity.minecraft.ender_dragon"}]
data modify entity @s[type=minecraft:ender_dragon] Silent set value 0b
effect clear @s[type=minecraft:ender_dragon]