# Fase 4: 1 HP, invulnerable (NBT Invulnerable) 100 s, quieto en el centro. TRU.E queda en calma (sin ataques) hasta el golpe de gracia.
data modify entity @s Invulnerable set value 1b
tag @s add trueEnding_halfhealth
tag @s add trueEnding_quarterhealth
# v316: ya no queda en calma: ataca (planificador de Prime, p2/sched con $fr=1) durante 100 s
tag @s remove trueEnding_inattack
execute in minecraft:the_end positioned 0 0 0 if loaded 0 64 0 positioned over motion_blocking_no_leaves positioned ~ ~12 ~ run tp @s ~ ~ ~
scoreboard players set @s dke.phase_t 0
