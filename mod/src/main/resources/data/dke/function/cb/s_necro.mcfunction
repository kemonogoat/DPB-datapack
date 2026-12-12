# ejecutor: Chimera/clon. Esqueleto wither alrededor (tope 6 vivos), alterna netherite / oro
execute store result score $nw dke.cb if entity @e[type=minecraft:wither_skeleton,tag=dke.cr.nw]
execute if score $nw dke.cb matches 6.. run return 0
execute if score $sk dke.cb matches 0 run function dke:cb/skel_n
execute if score $sk dke.cb matches 1 run function dke:cb/skel_g
execute if score $sk dke.cb matches 0 run return run scoreboard players set $sk dke.cb 1
scoreboard players set $sk dke.cb 0
