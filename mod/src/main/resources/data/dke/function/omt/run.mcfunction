# DPB mod 1.0.69: parte de OMNI-TRIDENT / CORONA SHOTGUN (Prime)
scoreboard players add $t dke.omt 1
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.omt.mark,scores={dke.phase=3..4},limit=1] run return run function dke:omt/end
scoreboard players operation $m2 dke.omt = $t dke.omt
scoreboard players operation $m2 dke.omt %= $2 dke.omt
scoreboard players operation $m8 dke.omt = $t dke.omt
scoreboard players operation $m8 dke.omt %= $8 dke.omt
# Ultimate v121: corona giratoria antes de lanzar. Forzar: /function dke:force/omnitrident (o corona_shotgun)
execute if score $ph dke.omt matches 1 if score $m2 dke.omt matches 0 run function dke:omt/crown
execute as @e[type=minecraft:item_display,tag=dke.omt.h] at @s run function dke:omt/aim
execute as @e[type=minecraft:item_display,tag=dke.omt.f] at @s run function dke:omt/fly
execute if score $m8 dke.omt matches 0 as @e[type=minecraft:item_display,tag=dke.omt.st] at @s run function dke:omt/draw
execute if score $cs dke.omt matches 0 if score $ph dke.omt matches 1 if score $t dke.omt matches 40.. run function dke:omt/to_throw
execute if score $cs dke.omt matches 1 if score $ph dke.omt matches 1 if score $t dke.omt matches 40.. run function dke:omt/cs_init
execute if score $ph dke.omt matches 7 run function dke:omt/cs_ph7
execute if score $cs dke.omt matches 0 if score $ph dke.omt matches 2 run function dke:omt/ph2
execute if score $ph dke.omt matches 4 unless entity @e[type=minecraft:item_display,tag=dke.omt.g,tag=!dke.omt.st,limit=1] run function dke:omt/to_cab
execute if score $ph dke.omt matches 5..6 run function dke:omt/ph5
