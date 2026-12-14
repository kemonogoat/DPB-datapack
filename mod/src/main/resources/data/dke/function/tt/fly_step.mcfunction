# DPB mod 1.0.69: parte de TOWERTRIDENT (Prime)
scoreboard players add $k dke.tt 1
execute at @s run tp @s ^ ^ ^0.25
execute at @s unless block ~ ~ ~ #dke:omt_pass run function dke:tt/stick
execute if entity @s[tag=dke.tt.f] at @s unless entity @s[tag=dke.tt.hit] if entity @a[gamemode=!spectator,distance=..1.2,limit=1] run function dke:tt/hurt
execute if entity @s[tag=dke.tt.f] if score $k dke.tt matches ..7 run function dke:tt/fly_step
