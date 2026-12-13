scoreboard players set @s dke.shield 0
data modify entity @s Invulnerable set value 0b
execute as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:block.glass.break hostile @s ~ ~ ~ 3 0.6
execute as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:block.beacon.deactivate hostile @s ~ ~ ~ 3 0.6
title @a[predicate=dke:dragon_lair] actionbar {"text":"¡Escudo roto! El dragón ya es vulnerable","color":"light_purple"}
