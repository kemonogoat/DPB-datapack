# Jugador tocado por un beacon rosado: explosion de creeper CARGADO (cooldown 1 s por jugador; el beacon desaparece)
execute if score @s dke.hzx matches 1.. run return 0
scoreboard players set @s dke.hzx 20
tag @s add dke.f1bhit
summon minecraft:creeper ~ ~ ~ {Fuse:0,ignited:1b,powered:1b,NoAI:1b,Invulnerable:1b,PersistenceRequired:1b,Tags:["dke.f1cre"]}
