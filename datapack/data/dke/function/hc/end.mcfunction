# fin / cancelacion de FURIOUS HYPERCHARGE (tambien desde sq_reset)
execute if score $hcb dke.hc matches 2 run function ender_attacks:grid/stop
scoreboard players set $hca dke.hc 0
scoreboard players set $hcbz dke.hc 0
tag @a remove dke.hct
scoreboard players set $hcb dke.hc 0
scoreboard players set $hcff dke.hc 0
scoreboard players set $hcg dke.hc 0
scoreboard players set $hcdv dke.hc 0
scoreboard players set #hc ender_grid 0
execute if score $hcw dke.hc matches 0.. run scoreboard players operation #waves ender_grid = $hcw dke.hc
scoreboard players set $hcw dke.hc -1
kill @e[tag=dke.hce]
execute as @e[type=minecraft:ghast,tag=dke.hcg] at @s run function dke:gm/die
kill @e[type=minecraft:marker,tag=dke.egf]
kill @e[type=minecraft:marker,tag=dke.gsp.h]
tag @a remove dke.egs
