scoreboard players add @s dke.f1b 1
particle minecraft:dust{color:[1.0,0.1,0.1],scale:1.0} ~ ~0.1 ~ 0.4 0 0.4 0 1 force @a[distance=..64]
execute if score @s dke.f1b matches 20.. run summon minecraft:lightning_bolt ~ ~ ~
# 4.o rayo: creeper CARGADO inmovil, mecha 70 ticks = normal + 2 s [v41], detona si o si; no rompe bloques (el mod protege la isla)
execute if score @s dke.f1b matches 20.. if entity @s[tag=dke.f1boltc] run summon minecraft:creeper ~ ~ ~ {Fuse:70,ignited:1b,powered:1b,NoAI:1b,PersistenceRequired:1b,Tags:["dke.f1cre"]}
execute if score @s dke.f1b matches 20.. run kill @s
