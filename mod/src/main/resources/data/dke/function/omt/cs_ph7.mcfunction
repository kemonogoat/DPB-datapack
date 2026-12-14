# DPB mod 1.0.69: parte de OMNI-TRIDENT / CORONA SHOTGUN (Prime)
# espera (0 tridentes lanzados) -> lanza los 6 a la vez; cuando los 6 estan clavados se crean los cables al instante
execute if score $nt dke.omt matches 0 run scoreboard players add $w dke.omt 1
execute if score $nt dke.omt matches 0 if score $w dke.omt matches 60.. run function dke:omt/cs_throw
execute if score $nt dke.omt matches 6.. unless entity @e[type=minecraft:item_display,tag=dke.omt.cs,tag=!dke.omt.st,limit=1] run function dke:omt/cs_cab
