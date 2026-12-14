# DPB mod 1.0.69: parte de FURIOUS HYPERCHARGE (Prime)
# v34: cada tick mientras $hca>=1 (desde p2/sched). $hcb: 1 = enderman mutante, 2 = secuencia, 3 = final (dive)
execute unless score $hca dke.hc matches 1.. run return 0
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3..4},limit=1] run return run function dke:hc/end
execute unless entity @a[predicate=dke:dragon_lair,gamemode=!spectator,limit=1] run return run function dke:hc/end
execute if score $hcb dke.hc matches 1 run function dke:hc/t1
execute if score $hcb dke.hc matches 2 run function dke:hc/t2
execute if score $hcb dke.hc matches 3 run function dke:hc/t3
