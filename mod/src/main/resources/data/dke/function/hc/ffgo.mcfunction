# DPB mod 1.0.69: parte de FURIOUS HYPERCHARGE (Prime)
scoreboard players set $hcff dke.hc 0
scoreboard players set $hci dke.hc 0
scoreboard players set $hcd dke.hc 5
execute as @e[type=minecraft:ender_dragon,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:fs/start
