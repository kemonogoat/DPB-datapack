
tp @s ~ ~ ~

execute if entity @s[y=-60,dy=400] if block ~ ~-1 ~ #true_ending:permeable positioned ~ ~-1 ~ run function true_ending:boss/shockwave/find_ground
execute if entity @s[y=-60,dy=400] unless block ~ ~ ~ #true_ending:permeable positioned ~ ~1 ~ run function true_ending:boss/shockwave/find_ground