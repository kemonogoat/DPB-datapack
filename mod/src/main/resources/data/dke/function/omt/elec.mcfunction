# DPB mod 1.0.69: parte de OMNI-TRIDENT / CORONA SHOTGUN (Prime)
# repite el sonido de electricidad (dura 4,2 s) mientras los cables siguen activos
execute if score $cs dke.omt matches 0 run execute as @e[type=minecraft:item_display,tag=dke.omt.st] at @s run playsound dke:omt.electric1 hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2 1
execute if score $cs dke.omt matches 1 run execute as @e[type=minecraft:item_display,tag=dke.omt.st] at @s run playsound dke:omt.electric2 hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2 1
