# Se ejecuta como cada dragon: los endermen enfadados con ESTE dragon pierden la ira (AngerTime 1 -> vanilla les quita el objetivo).
data modify storage dke:compat dragon_uuid set from entity @s UUID
execute as @e[type=minecraft:enderman,predicate=dke:dragon_lair] if data entity @s AngryAt run function dke:compat/ender_peace_check
