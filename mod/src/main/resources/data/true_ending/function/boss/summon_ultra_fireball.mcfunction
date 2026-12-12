
#if crystals are destroyed
execute as @s[tag=!trueEnding_inattack] if score @s trueEnding_health_percent matches ..999 run scoreboard players set @s trueEnding_bosstime 4000

summon minecraft:marker ~ ~ ~ {Tags:["trueEnding_ultrafireball"]}


execute unless entity @a[gamemode=!spectator,distance=..300,limit=1] run kill @n[type=marker,tag=trueEnding_ultrafireball,distance=..1]
execute as @n[type=marker,tag=trueEnding_ultrafireball,distance=..1] at @s run tp @s ~ ~ ~ facing entity @r[gamemode=!spectator,distance=..300] feet

kill @n[distance=..20,type=dragon_fireball]
