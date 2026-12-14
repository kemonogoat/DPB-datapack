# DPB mod 1.0.69: parte de EVOLVED VORTEX (Prime)
# 2 s despues del circulo: los beacons de este vortice se alejan a 3 b/s (15 centesimas por tick) sin dejar de girar
execute as @e[type=minecraft:marker,tag=dke.ev.arm] if score @s dke.evv = $cv dke.ev run scoreboard players set @s dke.evs 15
playsound minecraft:block.beacon.power_select hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 0.6
