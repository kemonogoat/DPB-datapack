# DPB mod 1.0.69: parte de OMNI-TRIDENT / CORONA SHOTGUN (Prime)
scoreboard players set $ph dke.omt 6
scoreboard players set $lethal dke.omt 1
execute if score $cs dke.omt matches 0 run execute as @e[type=minecraft:item_display,tag=dke.omt.st] at @s run playsound dke:omt.electric1 hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2 1
execute if score $cs dke.omt matches 1 run execute as @e[type=minecraft:item_display,tag=dke.omt.st] at @s run playsound dke:omt.electric2 hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2 1
