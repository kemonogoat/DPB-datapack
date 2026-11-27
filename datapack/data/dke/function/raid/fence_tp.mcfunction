# ejecutor: mob de la raid fuera del area -> al centro de la isla (sobre el suelo)
tag @s remove dke.rout
data modify entity @s Motion set value [0.0,0.0,0.0]
execute at @s run particle minecraft:portal ~ ~1 ~ 0.4 0.8 0.4 0.5 30 force
execute in minecraft:the_end positioned 0.0 60.0 0.0 positioned over motion_blocking_no_leaves run tp @s ~ ~1 ~
execute at @s run particle minecraft:portal ~ ~1 ~ 0.4 0.8 0.4 0.5 30 force
