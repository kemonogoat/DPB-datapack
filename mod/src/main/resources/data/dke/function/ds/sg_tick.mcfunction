# DPB mod 1.0.69: parte de DEATHSTRIKE (Prime)
# Global. $sg 1.. : 40 ticks marcando los puntos (particulas + linea del dragon, como la fase 1) y en 41 disparan los sonic booms
scoreboard players add $sg dke.ds 1
execute at @e[type=minecraft:marker,tag=dke.ds.sg] run particle minecraft:sculk_soul ~ ~0.4 ~ 0.3 0.5 0.3 0.02 2 force
execute at @e[type=minecraft:marker,tag=dke.ds.sg] run particle minecraft:sculk_charge_pop ~ ~0.4 ~ 0.3 0.5 0.3 0.02 2 force
scoreboard players operation $m2 dke.ds = $sg dke.ds
scoreboard players operation $m2 dke.ds %= $4 dke.ds
execute if score $m2 dke.ds matches 0 as @e[type=minecraft:ender_dragon,tag=dke.ds.mark,limit=1] at @s as @e[type=minecraft:marker,tag=dke.ds.sg] positioned ~ ~2 ~ facing entity @s feet run function dke:f1/line_go
execute if score $sg dke.ds matches 41.. run function dke:ds/sg_fire
