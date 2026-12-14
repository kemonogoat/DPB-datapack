# DPB mod 1.0.69: parte de OMNI-TRIDENT / CORONA SHOTGUN (Prime)
scoreboard players set $w dke.omt 0
scoreboard players add $nt dke.omt 1
execute at @n[type=minecraft:ender_dragon,tag=dke.omt.mark] positioned ~ ~7 ~ run function dke:omt/spawn_b
