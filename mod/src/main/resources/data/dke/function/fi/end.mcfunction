# DPB mod 1.0.69: parte de ENDER FISSION y FURIOUS FISSION (Prime)
execute as @e[type=minecraft:ender_dragon,tag=dke.fi.mark] run dpbhook dset noai 0
execute as @e[type=minecraft:ender_dragon,tag=dke.fi.mark] run tag @s remove trueEnding_inattack
tag @e[type=minecraft:ender_dragon,tag=dke.fi.mark] remove dke.fi.mark
stopsound @a hostile dke:ender_fission.charge
stopsound @a hostile dke:ender_fission.charge_rev
kill @e[type=minecraft:marker,tag=dke.ffw]
scoreboard players set $fa dke.fi 0
kill @e[type=minecraft:marker,tag=dke.fi.c]
kill @e[type=minecraft:marker,tag=dke.fi.o]
