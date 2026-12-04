execute store result score @s dke.temp run random value 1..2
execute if entity @a[predicate=dke:flying,predicate=dke:dragon_lair,limit=1] as @a[predicate=dke:dragon_lair,gamemode=!creative,gamemode=!spectator] at @s run function dke:dragons/shared_behavior/attack_generic/ground_flying_players
execute if score @s dke.temp matches 1 run function dke:dragons/10k_dragon/10k_dragon_power/laser_start
execute if score @s dke.temp matches 2 run function dke:dragons/10k_dragon/10k_dragon_power/shockwave_start
scoreboard players reset @s dke.time