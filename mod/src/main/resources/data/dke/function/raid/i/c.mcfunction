tag @s add dke.raider
data merge entity @s {PersistenceRequired:1b,DeathLootTable:"minecraft:empty",ArmorDropChances:[0f,0f,0f,0f],HandDropChances:[0f,0f]}
# v306: los endermen mutantes brillan para distinguirlos de los demas
# v353: (quitado) el brillo permanente del enderman mutante: el unico brillo es el efecto Glowing de rules
# v311: alcance de deteccion/persecucion de los mobs de la raid: 128 bloques (v332; antes 64)
attribute @s minecraft:generic.follow_range base set 128
# v335: zombies y piglins siempre en version ADULTA (zombie, husk, drowned, zombified_piglin, zoglin, piglin, piglin_brute y zombie_villager)
execute if entity @s[type=#dke:raid_adult] run data modify entity @s IsBaby set value 0b
