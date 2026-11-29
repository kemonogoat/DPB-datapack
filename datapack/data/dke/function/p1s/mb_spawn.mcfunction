# Ultimate v160: aparecen un warden (torre este, dke.ptw1) y un wither (torre oeste, dke.ptw3), 6 bloques hacia el centro y sin IA ni dano; suena warden.listening / ejecutor: servidor (s3 tick 1) / forzar: function dke:p1s/eye_go
kill @e[type=minecraft:warden,tag=dke.p1wd]
kill @e[type=minecraft:wither,tag=dke.p1wt]
execute at @e[type=minecraft:marker,tag=dke.ptw1,limit=1] facing entity @e[type=minecraft:item_display,tag=dke.p1star,limit=1] feet rotated ~ 0 positioned ^ ^ ^6 run summon minecraft:warden ~ ~ ~ {Tags:["dke.p1s","dke.p1mb","dke.p1wd"],NoAI:1b,Silent:1b,Invulnerable:1b,NoGravity:1b,PersistenceRequired:1b,DeathLootTable:"minecraft:empty"}
execute at @e[type=minecraft:marker,tag=dke.ptw3,limit=1] facing entity @e[type=minecraft:item_display,tag=dke.p1star,limit=1] feet rotated ~ 0 positioned ^ ^ ^6 run summon minecraft:wither ~ ~ ~ {Tags:["dke.p1s","dke.p1mb","dke.p1wt"],NoAI:1b,Silent:1b,Invulnerable:1b,NoGravity:1b,PersistenceRequired:1b,Invul:0,DeathLootTable:"minecraft:empty",CustomName:'{"text":"Wither","color":"dark_gray"}'}
execute as @e[tag=dke.p1mb] at @s run tp @s ~ ~ ~ facing entity @e[type=minecraft:item_display,tag=dke.p1star,limit=1] feet
execute as @e[type=minecraft:warden,tag=dke.p1wd,limit=1] at @s run particle minecraft:sculk_soul ~ ~1.5 ~ 1 1.5 1 0.05 60 force @a[distance=..200]
execute as @e[type=minecraft:warden,tag=dke.p1wd,limit=1] at @s run particle minecraft:sculk_charge_pop ~ ~1 ~ 1.2 1 1.2 0.05 40 force @a[distance=..200]
execute as @e[type=minecraft:wither,tag=dke.p1wt,limit=1] at @s run particle minecraft:large_smoke ~ ~2 ~ 1 1.5 1 0.05 60 force @a[distance=..200]
execute as @e[type=minecraft:wither,tag=dke.p1wt,limit=1] at @s run particle minecraft:soul_fire_flame ~ ~2 ~ 1 1.5 1 0.05 40 force @a[distance=..200]
execute as @e[type=minecraft:warden,tag=dke.p1wd,limit=1] at @s run function dke:p1s/listen
execute as @e[type=minecraft:warden,tag=dke.p1wd,limit=1] at @s run playsound minecraft:entity.warden.emerge hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.8 0.3
execute as @e[type=minecraft:wither,tag=dke.p1wt,limit=1] at @s run playsound minecraft:block.soul_sand.break hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.5 0.3
