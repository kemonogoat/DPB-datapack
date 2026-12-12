# v308: Chaos Prison a 60 HP o menos (antes 40): se TELETRANSPORTA al instante al centro de la isla (mismo punto elevado de la fase 1) y empieza la secuencia; invulnerable
tag @s add dke.ret
scoreboard players set @s dke.ret 0
kill @e[type=minecraft:marker,tag=dke.retm]
execute in minecraft:the_end positioned 0 0 0 if loaded 0 64 0 positioned over motion_blocking_no_leaves positioned ~ ~12 ~ run summon minecraft:marker ~ ~ ~ {Tags:["dke.retm"]}
data modify entity @s Invulnerable set value 1b
data modify entity @s DragonPhase set value 10
# tp instantaneo al marcador y empieza la secuencia (phase_return_done hace el tp, quita el tag y llama a seq_start)
function dke:compat/phase_return_done
execute if predicate dke:chance40 as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:entity.ender_dragon.growl hostile @s ~ ~ ~ 2.5 0.5
