summon minecraft:end_crystal ~ ~ ~ {ShowBottom:1b,Tags:[dke.end_crystal,dke.entity,dke.ticking,smithed.entity,smithed.strict]}
execute as @n[type=minecraft:end_crystal,tag=dke.end_crystal,distance=..2] run function dke:crystals/regenerate/set_type
particle minecraft:explosion ~ ~1.5 ~ 1 1 1 0 6 force
particle minecraft:dragon_breath ~ ~1.5 ~ 1 1 1 0.05 15 normal
