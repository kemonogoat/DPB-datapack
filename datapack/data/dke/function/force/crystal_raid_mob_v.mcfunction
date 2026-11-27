# /function dke:force/crystal_raid_mob_v {v:N}  N: 0 fuego, 1 hielo, 3 blast, 4 sonic, 5 breeze guardian, 6 blaze fang, 7 life steal, 8 necrobreeze, 9 spark breeze, 10 mines blaze
$scoreboard players set $cvf dke.cr $(v)
execute as @s at @s run function dke:cr/hit_raid
