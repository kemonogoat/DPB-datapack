# DPB mod 1.0.69: parte de OMNI-TRIDENT / CORONA SHOTGUN (Prime)
# lanza 7 tridentes azules, uno cada 3 s; cuando los 7 estan clavados sale el dorado
execute if score $nt dke.omt matches ..6 run scoreboard players add $w dke.omt 1
execute if score $nt dke.omt matches ..6 if score $w dke.omt matches 60.. run function dke:omt/throw_b
execute if score $nt dke.omt matches 7.. unless entity @e[type=minecraft:item_display,tag=dke.omt.b,tag=!dke.omt.st,limit=1] run function dke:omt/to_gold
