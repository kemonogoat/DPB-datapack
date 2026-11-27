# impacto: piramide 3x3 de nieve en polvo (centro 5 de alto, resto 2)
scoreboard players set @s dke.cba 2
scoreboard players set @s dke.cbw 0
fill ~-1 ~ ~-1 ~1 ~1 ~1 minecraft:powder_snow keep
fill ~ ~2 ~ ~ ~4 ~ minecraft:powder_snow keep
playsound minecraft:block.powder_snow.place hostile @a[distance=..64] ~ ~ ~ 2 0.7
playsound minecraft:block.glass.break hostile @a[distance=..64] ~ ~ ~ 1 1.6
particle minecraft:snowflake ~ ~1 ~ 1 1 1 0.05 40 force @a[distance=..64]
