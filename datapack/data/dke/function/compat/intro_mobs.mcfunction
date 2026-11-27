# Un warden (+8 en X) y un wither (-8 en X, +2 de altura) cerca del centro, mirando al centro. Sin IA (no atacan), invulnerables y en silencio; sus rugidos los pone intro_roar.
kill @e[type=minecraft:warden,tag=dke.intromob]
kill @e[type=minecraft:wither,tag=dke.intromob]
execute in minecraft:the_end positioned 8.5 0 0.5 positioned over motion_blocking run summon minecraft:warden ~ ~ ~ {NoAI:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,Tags:["dke.intromob"]}
execute in minecraft:the_end positioned -7.5 0 0.5 positioned over motion_blocking run summon minecraft:wither ~ ~2 ~ {NoAI:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,Tags:["dke.intromob"]}
execute as @e[type=minecraft:warden,tag=dke.intromob] at @s facing 0.0 ~ 0.0 run tp @s ~ ~ ~ ~ ~
execute as @e[type=minecraft:wither,tag=dke.intromob] at @s facing 0.0 ~ 0.0 run tp @s ~ ~ ~ ~ ~
