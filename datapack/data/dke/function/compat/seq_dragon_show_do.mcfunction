scoreboard players set @s dke.seqshow 1
data modify entity @s Invisible set value 0b
data modify entity @s Invulnerable set value 0b
data modify entity @s Health set value 1024.0f
function dke:compat/seq_dragon_hold
particle minecraft:explosion_emitter ~ ~1 ~ 0 0 0 0 1 force
