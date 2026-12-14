# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# inicio de ronda (primera o tras moverse): reinicia contadores y vuelve invulnerable
scoreboard players set @s dke.crs 1
scoreboard players set @s dke.crw 0
scoreboard players set @s dke.lsn 0
scoreboard players set @s dke.lsh 0
data modify entity @s Glowing set value 1b
dpbhook dset invul 1
data modify entity @s Health set value 1000f
playsound minecraft:entity.witch.ambient hostile @a[distance=..80] ~ ~ ~ 2 0.9
playsound minecraft:entity.witch.celebrate hostile @a[distance=..80] ~ ~ ~ 2 1
