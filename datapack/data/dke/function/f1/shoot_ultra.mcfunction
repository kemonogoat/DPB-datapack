execute facing entity @a[tag=dke.f1t,limit=1] feet positioned ^ ^ ^5 run summon minecraft:marker ~ ~ ~ {Tags:["trueEnding_ultrafireball","dke.f1new"]}
execute as @e[type=minecraft:marker,tag=dke.f1new] at @s facing entity @a[tag=dke.f1t,limit=1] feet run tp @s ~ ~ ~ ~ ~
tag @e[type=minecraft:marker,tag=dke.f1new] remove dke.f1new
