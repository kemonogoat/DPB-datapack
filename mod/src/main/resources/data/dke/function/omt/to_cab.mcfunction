# DPB mod 1.0.69: parte de OMNI-TRIDENT / CORONA SHOTGUN (Prime)
# el dorado se clavo: cada tridente azul crea al instante un cable desde su extremo al extremo del dorado
scoreboard players set $ph dke.omt 5
scoreboard players set $et dke.omt 0
execute as @n[type=minecraft:item_display,tag=dke.omt.g] at @s positioned ^ ^ ^-2.4 run summon minecraft:marker ~ ~ ~ {Tags:["dke.omt","dke.omt.gt"]}
execute as @e[type=minecraft:item_display,tag=dke.omt.b,tag=dke.omt.st] at @s run function dke:omt/cab_one
