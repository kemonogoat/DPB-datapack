scoreboard players set @s dke.cbi 6
kill @e[type=minecraft:marker,tag=dke.cb.pb]
execute as @a[gamemode=!spectator] if score @s dke.pid = $tp dke.cb at @s positioned ~ ~0.9 ~ run summon minecraft:marker ~ ~ ~ {Tags:["dke.cb.pb"]}
execute at @s run playsound minecraft:block.amethyst_block.hit hostile @a[distance=..60] ~ ~ ~ 2 1.3
