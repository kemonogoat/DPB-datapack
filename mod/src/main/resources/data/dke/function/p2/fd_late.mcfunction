# DPB mod 1.0.69: parte de FURIOUS DIVE (Prime)
# cada tick mientras $fdl>=1 (desde p2/sched, independiente de FURIOUS DIVE): 3 s (60 ticks) tras la explosion central salen los 4 beacons diagonales
scoreboard players add $fdl dke.sq 1
execute if score $fdl dke.sq matches 63 in minecraft:the_end positioned 0 0 0 positioned over motion_blocking run function dke:p2/fd_b4d
execute if score $fdl dke.sq matches 63.. run scoreboard players set $fdl dke.sq 0
