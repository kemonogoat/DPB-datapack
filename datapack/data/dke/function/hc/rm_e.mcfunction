# ejecutor: el enderman mutante (se retira sin botin)
particle minecraft:portal ~ ~2 ~ 1 2 1 0.5 80 force @a[distance=..128]
particle minecraft:poof ~ ~2 ~ 1 2 1 0.1 30 force @a[distance=..128]
data modify entity @s DeathLootTable set value "minecraft:empty"
kill @s
