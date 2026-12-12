scoreboard players set @s dke.seqshow 1
function dke:compat/seq_dragon_hold
scoreboard players set @s dke.seq 0
scoreboard players set @s dke.seqshow 0
tag @s remove dke.seqd
tag @s remove trueEnding_dragon_noAI
data modify entity @s Silent set value 0b
data modify entity @s Invisible set value 0b
data modify entity @s Invulnerable set value 0b
data modify entity @s DragonPhase set value 0
scoreboard players set @s trueEnding_bosstime 219
scoreboard players set @s trueEnding_bosstime2 0
scoreboard players set @s dke.phase_t 0
function dke:compat/phase_apply
# v44: la musica de TRU.E vuelve a empezar desde el principio en la fase 2
scoreboard players set @a[predicate=dke:dragon_lair] trueEnding_music 0
# v43: nombre de fase 2 al instante ("Ender Dragon Prime") -> textura Better Enderdragon
function dke:compat/phase_name
function dke:compat/phase_intro
execute if predicate dke:chance40 as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:entity.ender_dragon.growl hostile @s ~ ~ ~ 2.5 0.8
# v34: al aparecer el dragon, la vision nocturna que quede se reduce a 1 s
execute as @a[predicate=dke:dragon_lair] unless predicate dke:enchantments/dragonsight if predicate dke:nv_long run function dke:nv_cut
# DPB 1.0: gran sacudida al aparecer el dragon
execute in minecraft:the_end run dpbvfx shake 4 50 fade
